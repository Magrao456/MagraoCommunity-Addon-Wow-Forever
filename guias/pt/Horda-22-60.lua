-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- ============================================================================
-- Guias convertidas do Polestar (https://github.com/fitzforge/polestar), de fitzforge e colaboradores.
-- Licença deste arquivo: GNU GPL v3.0 (arquivo LICENSE).
-- Mudanças: convertidas para o leitor deste addon e textos em pt, en e es.
if UnitFactionGroup("player") ~= "Horde" then return end

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/skyborne/01-zephras-isle
#levels 1-15
#name 1-15 {zone:2521=Zephras Isle}
#group Magrão Community
#defaultfor Skyborne
#next 12-17 Sertões

step
    >>|cffffd100{area:16635=Thendal Village}|r
    >>Você acorda em {area:16635=Thendal Village}, no norte da ilha. Ailee Coralonge fica junto ao caminho, e Rorian, o Caça-alva no centro da aldeia.
    .goto 2521,42.76,23.46
    .accept 92460 >>Aceite A maturidade - |cMC_FRIENDLY_Ailee Coralonge|r
    .req nivel=1
    .goto 2521,42.01,23.44
    .turnin -92460 >>Entregue A maturidade - |cMC_FRIENDLY_Rorian, o Caça-alva|r
    .goto 2521,42.01,23.44
    .accept 92461 >>Aceite Harmonia em equilíbrio - |cMC_FRIENDLY_Rorian, o Caça-alva|r
    .req nivel=1;pre=92460
    .goto 2521,43.36,24.78
    .accept 92462 >>Aceite Investigação da infestação - |cMC_FRIENDLY_Elatrell Penaleve|r
    .req nivel=1;pre=92460
step
    >>|cffffd100{area:16622=Thendal Grove}: vá matando estes pelo caminho|r
    >>Cirromoscas Irritantes e Vuldren Juvenil vagam pelo bosque logo a sudeste da aldeia.
    .goto 2521,43.2,23.7,40,0
    .goto 2521,44.2,26.7,40,0
    .goto 2521,42.4,27.9,40,0
    .goto 2521,44.8,22.2,40,0
    .goto 2521,46,24.2,40,0
    .goto 2521,45.6,28.1,40,0
    .complete -92461,1 >>Mate |cMC_ENEMY_Vuldren Juvenil|r
    .goto 2521,44.3,27.6,40,0
    .goto 2521,45.7,25.2,40,0
    .goto 2521,45.5,23.7,29,0
    .goto 2521,46.5,27.8,40,0
    .goto 2521,46.3,29.6,38,0
    .goto 2521,47,26,40,0
    .goto 2521,47.6,27.9,40,0
    .complete -92462,1 >>Mate |cMC_ENEMY_Cirromosca Irritante|r
step
    >>|cffffd100De volta a {area:16635=Thendal Village}|r
    >>Halaan Olho-de-Falcão e Myriaal Brumanhã ficam no alto da torre de vigia, a poucos passos a nordeste de Elatrell Penaleve.
    .goto 2521,43.36,24.78
    .turnin -92462 >>Entregue Investigação da infestação - |cMC_FRIENDLY_Elatrell Penaleve|r
    .goto 2521,43.36,24.78
    .accept 92463 >>Aceite A rainha cirromosca - |cMC_FRIENDLY_Elatrell Penaleve|r
    .req nivel=2;pre=92462
    .goto 2521,43.71,24.11
    .accept 94414 >>Aceite As âncoras de Zefras - |cMC_FRIENDLY_Halaan Olho-de-Falcão|r
    .req nivel=2
    .goto 2521,43.77,24.08
    .complete -94414 >>Complete As âncoras de Zefras |cff9a9a9a(fale com Halaan Olho-de-Falcão)|r
    .goto 2521,43.71,24.11
    .turnin -94414 >>Entregue As âncoras de Zefras - |cMC_FRIENDLY_Halaan Olho-de-Falcão|r
    .goto 2521,43.65,24.06
    .accept 92474 >>Aceite Caindo com estilo - |cMC_FRIENDLY_Myriaal Brumanhã|r
    .req nivel=2
step
    >>|cffffd100As tarefas de Rorian, o Caça-alva|r
    >>Pule do alto da torre de vigia e use {spell:1259416=Walk on Air} para descer flutuando até Rorian, o Caça-alva, a oeste da torre.
    .goto 2521,43.7,24.1
    .complete -92474 >>Complete Caindo com estilo
    .goto 2521,42.53,24.42
    .accept 92598 >>Aceite O dom da visão do céu - |cMC_FRIENDLY_Ventaari Desebrilho|r
    .req nivel=2
    .goto 2521,42.01,23.44
    .turnin -92461 >>Entregue Harmonia em equilíbrio - |cMC_FRIENDLY_Rorian, o Caça-alva|r
    .goto 2521,42.01,23.44
    .turnin -92474 >>Entregue Caindo com estilo - |cMC_FRIENDLY_Rorian, o Caça-alva|r
    .goto 2521,42.01,23.44
    .accept 92464 >>Aceite Agitação elemental - |cMC_FRIENDLY_Rorian, o Caça-alva|r
    .req nivel=2
    .goto 2521,42.01,23.44 << Warrior
    .accept 92532 >>Aceite The Warrior's Path - |cMC_FRIENDLY_Rorian, o Caça-alva|r |cff9a9a9a(Rorian, o Caça-alva: Bilhete Amarrotado)|r << Warrior
    .req nivel=2;pre=92461 << Warrior
    .goto 2521,42.01,23.44 << Hunter
    .accept 92482 >>Aceite The Way of the Hunter - |cMC_FRIENDLY_Rorian, o Caça-alva|r |cff9a9a9a(Rorian, o Caça-alva: um bilhete do seu instrutor)|r << Hunter
    .req nivel=2;pre=92461 << Hunter
    .goto 2521,42.01,23.44 << Shaman
    .accept 92484 >>Aceite Embracing the Elements - |cMC_FRIENDLY_Rorian, o Caça-alva|r |cff9a9a9a(Rorian, o Caça-alva: examine Cristal de Recordação Murmurante)|r << Shaman
    .req nivel=2;pre=92461 << Shaman
    .goto 2521,42.01,23.44 << Druid
    .accept 92485 >>Aceite Estudante da natureza - |cMC_FRIENDLY_Rorian, o Caça-alva|r << Druid
    .req nivel=2;pre=92461 << Druid
    .goto 2521,42.01,23.44 << Rogue
    .accept 92483 >>Aceite Um lar nas sombras - |cMC_FRIENDLY_Rorian, o Caça-alva|r |cff9a9a9a(Rorian, o Caça-alva: leia Bilhete)|r << Rogue
    .req nivel=2;pre=92461 << Rogue
    .goto 2521,42.71,23.56 << Shaman
    .turnin -92484 >>Entregue Embracing the Elements - |cMC_FRIENDLY_Moldavento|r << Shaman
    .goto 2521,41.65,23.34 << Druid
    .turnin -92485 >>Entregue Estudante da natureza - |cMC_FRIENDLY_Xyton Brisaprata|r << Druid
    .goto 2521,41.65,23.34 << Shaman/Druid
    .goto 2521,42.71,23.56 << Shaman/Druid
    .trainer >>Treine suas magias de classe |cff9a9a9a(Boro e Xyton Brisaprata, já que você está ali do lado)|r << Shaman/Druid
    .goto 2521,43.29,24.03
    .accept 93552 >>Aceite Coleta de pedras eólicas - |cMC_FRIENDLY_Dalia, a Colecionadora|r
    .req nivel=2;pre=92461
step
    >>|cffffd100Pedras Eólicas Brutas|r
    >>As Pedras Eólicas Brutas são cristais azuis nas encostas em volta da aldeia.
    .goto 2521,35.8,30.77,8,0
    .goto 2521,38.28,29.99,8,0
    .goto 2521,38.55,34.39,8,0
    .goto 2521,39.31,27.71,8,0
    .goto 2521,40.38,30.47,8,0
    .goto 2521,41.45,27.01,8,0
    .goto 2521,41.92,23.71,8,0
    .goto 2521,42.82,22.27,8,0
    .complete -93552,1 >>Colete |cMC_LOOT_Drusa de Pedra Eólica|r (Pedra Eólica Bruta)
step
    >>|cffffd100Dalia, a Colecionadora|r
    .goto 2521,43.29,24.03
    .turnin -93552 >>Entregue Coleta de pedras eólicas - |cMC_FRIENDLY_Dalia, a Colecionadora|r
step
    >>|cffffd100Os monólitos|r
    >>Yala Vigivento fica em {area:17678=Thendal Standing Stones}, a leste da aldeia. Ventos Turbulentos e Convertidos Al'Aketh se reúnem logo ao norte dela. Elemental Convergence fica logo a nordeste dela: lance sua habilidade racial {spell:1259686=Skysight} ao lado.
    .goto 2521,47.21,21.91
    .turnin -92464 >>Entregue Agitação elemental - |cMC_FRIENDLY_Yala Vigivento|r
    .goto 2521,47.21,21.91
    .accept 92465 >>Aceite Agitadores - |cMC_FRIENDLY_Yala Vigivento|r
    .req nivel=2
    .goto 2521,47.1,21.1,40,0
    .goto 2521,48.5,20.2,40,0
    .goto 2521,46.6,18.9,40,0
    .goto 2521,46.6,17.8,16,0
    .complete -92465,1 >>Mate |cMC_ENEMY_Convertido Al'Aketh|r
    .goto 2521,47.3,20.6,40,0
    .goto 2521,46.6,22.2,31,0
    .goto 2521,48.7,20.4,40,0
    .goto 2521,46.8,18.8,33,0
    .goto 2521,45.1,20.4,40,0
    .complete -92465,2 >>Mate |cMC_ENEMY_Ventos Turbulentos|r
    .goto 2521,48.28,20.62
    .complete -92598,1 >>Interaja com |cMC_PICK_Elemental Convergence|r
    .goto 2521,47.21,21.91
    .turnin -92465 >>Entregue Agitadores - |cMC_FRIENDLY_Yala Vigivento|r
    .goto 2521,47.21,21.91
    .accept 92469 >>Aceite Fale novamente com Rorian - |cMC_FRIENDLY_Yala Vigivento|r
    .req nivel=3;pre=92465
step
    >>|cffffd100A rainha cirromosca|r
    >>A rainha paira no extremo sudeste do bosque, no caminho de volta dos monólitos.
    .goto 2521,47,28.9,24,0
    .goto 2521,48.4,28.5,15,0
    .complete -92463,1 >>Mate |cMC_ENEMY_Rainha Cirromosca|r
step
    >>|cffffd100Entregas em {area:16635=Thendal Village}|r
    .goto 2521,43.36,24.78
    .turnin -92463 >>Entregue A rainha cirromosca - |cMC_FRIENDLY_Elatrell Penaleve|r
    .goto 2521,42.53,24.42
    .turnin -92598 >>Entregue O dom da visão do céu - |cMC_FRIENDLY_Ventaari Desebrilho|r
    .goto 2521,42.01,23.44
    .turnin -92469 >>Entregue Fale novamente com Rorian - |cMC_FRIENDLY_Rorian, o Caça-alva|r
    .goto 2521,42.01,23.44
    .accept 92471 >>Aceite Aetheen das Ventanias - |cMC_FRIENDLY_Rorian, o Caça-alva|r
    .req nivel=4
    .goto 2521,42.4,23.78 << Hunter
    .turnin -92482 >>Entregue The Way of the Hunter - |cMC_FRIENDLY_Tai'ree Fitalonge|r << Hunter
    .goto 2521,43.68,24.31 << Rogue
    .turnin -92483 >>Entregue Um lar nas sombras - |cMC_FRIENDLY_Akeri Gumúmbrio|r << Rogue
    .goto 2521,43.6,24.2 << Warrior
    .turnin -92532 >>Entregue The Warrior's Path - |cMC_FRIENDLY_Mestre de Espadas Ren|r << Warrior
    .goto 2521,42.69,23.61
    .turnin -92471 >>Entregue Aetheen das Ventanias - |cMC_FRIENDLY_Aetheen das Ventanias|r
    .goto 2521,42.69,23.61
    .accept 92470 >>Aceite Má-triarca - |cMC_FRIENDLY_Aetheen das Ventanias|r
    .req nivel=2;pre=92471
    .goto 2521,42.71,23.56 << Shaman
    .goto 2521,42.4,23.78 << Hunter
    .goto 2521,43.6,24.2 << Warrior
    .goto 2521,41.65,23.34 << Druid
    .goto 2521,43.68,24.31 << Rogue
    .goto 2521,45.03,45.79 << Mage
    .trainer >>Treine suas magias de classe
    .goto 2521,42.71,23.56 << Shaman
    .accept 92466 >>Aceite O chamado da terra - |cMC_FRIENDLY_Moldavento|r << Shaman
    .req nivel=3;fechada=1516+1519 << Shaman
    .goto 2521,42.32,25.15
    .accept 92473 >>Aceite Ocupação agressiva - |cMC_FRIENDLY_Valreaa Ventoval|r
    .req nivel=3;pre=92471
step
    >>|cffffd100{area:16622=Thendal Grove}: vá matando estes pelo caminho|r
    >>Ursera Delgada rondam as encostas a sudoeste da aldeia, no caminho até Hanaa Noctéolas. A toca dos Ursera fica a oeste da aldeia. Urs'anah, a matriarca, espera lá no fundo.
    .goto 2521,41.4,26.4,40,0
    .goto 2521,39.2,28,40,0
    .complete -92473,1 >>Colete |cMC_LOOT_Garra de Ursera Delgada|r (Ursera Delgada)
    .goto 2521,40.7,26.7,34,0
    .goto 2521,39.6,28,40,0
    .goto 2521,38.3,28.4,40,0
    .goto 2521,37.8,26.6,22,0
    .goto 2521,37.4,24.6,37,0
    .goto 2521,36.2,23.2,31,0
    .goto 2521,35.7,25.1,37,0
    .complete -92470,1 >>Mate |cMC_ENEMY_Catador Ursera|r |cff9a9a9a(No subterrâneo)|r
    .goto 2521,35.65,26.07
    .complete -92470,2 >>Colete |cMC_LOOT_Cabeça de Urs'anah|r (Urs'anah) |cff9a9a9a(No subterrâneo)|r
step
    >>|cffffd100De volta a {area:16635=Thendal Village}|r
    >>Suba de volta do covil até Valreaa Ventoval e Aetheen das Ventanias, na aldeia, antes de seguir para o sudoeste, rumo a Hanaa Noctéolas: a estrada que sai do acampamento dela segue para o sul, até Shen'dar.
    .goto 2521,42.32,25.15
    .turnin -92473 >>Entregue Ocupação agressiva - |cMC_FRIENDLY_Valreaa Ventoval|r
    .goto 2521,42.69,23.61
    .turnin -92470 >>Entregue Má-triarca - |cMC_FRIENDLY_Aetheen das Ventanias|r
    .goto 2521,42.69,23.61
    .accept 92472 >>Aceite O próximo passo - |cMC_FRIENDLY_Aetheen das Ventanias|r
    .req nivel=3;pre=92470
    .goto 2521,42.69,23.61
    .accept 96638 >>Aceite O aventureiro - |cMC_FRIENDLY_Aetheen das Ventanias|r
    .req nivel=4;pre=92470;fechada=96627+96628+96630+96652+96656+96659
    .goto 2521,42.71,23.56 << Shaman
    .goto 2521,42.4,23.78 << Hunter
    .goto 2521,43.6,24.2 << Warrior
    .goto 2521,41.65,23.34 << Druid
    .goto 2521,43.68,24.31 << Rogue
    .goto 2521,45.03,45.79 << Mage
    .trainer >>Treine suas magias de classe
step
    >>|cffffd100Hanaa Noctéolas|r
    >>Hanaa Noctéolas espera em {area:16622=Thendal Grove}, a sudoeste da aldeia. O acampamento Al'Aketh fica logo depois dela; quem manda lá é Malduko Nubismaga. Cuidado: Malduko Nubismaga solta choques; puxe-o para longe dos outros sectários antes de lutar, senão eles entram na briga.
    .goto 2521,38.25,30.26
    .accept 92544 >>Aceite Bandido Al'Aketh - |cMC_FRIENDLY_Hanaa Noctéolas|r
    .req nivel=2
    .goto 2521,38.1,30.8
    .complete -92544,1 >>Mate |cMC_ENEMY_Brutamontes Al'Aketh|r
    .goto 2521,38.7,30.5,40,0 << Shaman
    .goto 2521,37.4,31.2,40,0 << Shaman
    .goto 2521,38.1,32.7,40,0 << Shaman
    .goto 2521,39,34.2,40,0 << Shaman
    .goto 2521,37.2,34.4,40,0 << Shaman
    .goto 2521,36,33,40,0 << Shaman
    .goto 2521,43.8,24.1,40,0 << Shaman
    .goto 2521,47.1,21.1,40,0 << Shaman
    .complete -92466,1 >>Colete |cMC_LOOT_Sinete de Akir|r (Brutamontes Al'Aketh, Convertido Al'Aketh, Neófito Al'Aketh) |cff9a9a9a(Sinete de Akir: os Al'Aketh no acampamento perto de Hanaa Noctéolas carregam um)|r << Shaman
    .goto 2521,38.1,30.7,40,0
    .goto 2521,38,32.4,39,0
    .complete -92544,2 >>Mate |cMC_ENEMY_Neófito Al'Aketh|r
    .goto 2521,36,33.5
    .complete -92544,3 >>Mate |cMC_ENEMY_Malduko Nubismaga|r
    .goto 2521,38.25,30.26
    .turnin -92544 >>Entregue Bandido Al'Aketh - |cMC_FRIENDLY_Hanaa Noctéolas|r
step << Shaman
    >>|cffffd100Moldavento|r
    >>De volta a Boro em {area:16635=Thendal Village} com o Sinete.
    .goto 2521,42.71,23.56 << Shaman
    .turnin -92466 >>Entregue O chamado da terra - |cMC_FRIENDLY_Moldavento|r << Shaman
    .goto 2521,42.71,23.56 << Shaman
    .accept 92467 >>Aceite Call of Earth - |cMC_FRIENDLY_Moldavento|r << Shaman
    .req nivel=3;pre=1516+1519+92466 << Shaman
    .goto 2521,49.69,23.93 << Shaman
    .turnin -92467 >>Entregue Call of Earth - |cMC_FRIENDLY_Minor Manifestation of Earth|r << Shaman
    .goto 2521,49.69,23.93 << Shaman
    .accept 92468 >>Aceite Call of Earth - |cMC_FRIENDLY_Minor Manifestation of Earth|r << Shaman
    .req nivel=3;pre=92467 << Shaman
    .goto 2521,42.71,23.56 << Shaman
    .turnin -92468 >>Entregue Call of Earth - |cMC_FRIENDLY_Moldavento|r << Shaman
step
    >>|cffffd100{area:16624=Shen'dar Village}|r
    >>Siga a estrada para o sul até {area:16624=Shen'dar Village}, no meio da ilha. Oficial Aonda fica no lado leste, Illaya Ventâmbar no meio, Coriella Ventocalmo logo a noroeste dela, Raan Ventoferoz junto à fogueira no lado oeste. Com uma profissão aprendida, Raan Ventoferoz também oferece a Introdução ao acampamento dela: o instrutor fica na aldeia. The Strange Hermit tem a sua para engenheiros.
    .goto 2521,45.58,45.45
    .turnin -92472 >>Entregue O próximo passo - |cMC_FRIENDLY_Oficial Aonda|r
    .goto 2521,45.58,45.45
    .accept 92514 >>Aceite Boas-vindas à Aldeia de Shen'dar - |cMC_FRIENDLY_Oficial Aonda|r
    .req nivel=4
    .goto 2521,43.47,44.67
    .accept 92595 >>Aceite Os Moldavento - |cMC_FRIENDLY_Illaya Ventâmbar|r
    .req nivel=4
    .goto 2521,43.53,44.78
    .complete -92595,1 >>Fale com |cMC_FRIENDLY_Illaya Ventâmbar|r |cff9a9a9a(fale com Illaya Ventâmbar)|r
    .goto 2521,43.47,44.67
    .turnin -92595 >>Entregue Os Moldavento - |cMC_FRIENDLY_Illaya Ventâmbar|r
    .goto 2521,43.47,44.67
    .accept 94411 >>Aceite Magos metidos - |cMC_FRIENDLY_Illaya Ventâmbar|r
    .req nivel=4;pre=92595
    .goto 2521,43.5,44.8
    .complete -92514,1 >>Fale com |cMC_FRIENDLY_Illaya Ventâmbar|r
    .goto 2521,43.05,43.3
    .complete -92514,2 >>Fale com |cMC_FRIENDLY_Coriella Ventocalmo|r
    .goto 2521,41.65,44.71
    .turnin -96638 >>Entregue O aventureiro - |cMC_FRIENDLY_Raan Ventoferoz|r
    .goto 2521,41.65,44.71
    .accept 96101 >>Aceite Vida ao ar livre - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=96638;fechada=95998+96604+96605+96606+96607+96608
    .goto 2521,41.73,44.78
    .complete -96101 >>Complete Vida ao ar livre |cff9a9a9a(Use /sentar junto à fogueira de Raan Ventoferoz até receber {spell:1229451=Boosted Rest})|r
    .goto 2521,41.65,44.71
    .turnin -96101 >>Entregue Vida ao ar livre - |cMC_FRIENDLY_Raan Ventoferoz|r
    .goto 2521,41.65,44.71
    .accept 96646 >>Aceite Introdução ao Acampamento: Cozinha - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96626+96629+96634+96655+96658+96661
step
    .se skill,393,1,Skinning
    .se !knows,1229517
    >>|cffffd100Camping 101: Skinning|r
    >>Mendalass Emendarrapo a recebe quando sua perícia em Skinning chegar a 20: colete ou fabrique até lá; enquanto isso, o guia segue em frente.
    .goto 2521,41.65,44.71
    .accept 97971 >>Aceite Camping 101: Skinning - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96056+97908+97924+97936+97949+97960;prof=393:1:Skinning
step
    .se skill,129,1,First Aid
    .se !knows,1230117
    >>|cffffd100Introdução ao acampamento: Primeiros Socorros|r
    >>Naleeia Emendarrapo a recebe quando sua perícia em First Aid chegar a 20: colete ou fabrique até lá; enquanto isso, o guia segue em frente.
    .goto 2521,41.65,44.71
    .accept 97965 >>Aceite Introdução ao acampamento: Primeiros Socorros - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;todas=92472;fechada=96047+97903+97919+97931+97942+97955;prof=129:1:First Aid
step
    .se skill,165,1,Leatherworking
    .se !knows,1229432
    >>|cffffd100Introdução ao acampamento: Couraria|r
    >>Indari Tramassol a recebe quando sua perícia em Leatherworking chegar a 20: colete ou fabrique até lá; enquanto isso, o guia segue em frente.
    .goto 2521,41.65,44.71
    .accept 97969 >>Aceite Introdução ao acampamento: Couraria - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;todas=92472;fechada=96031+97906+97922+97934+97946+97958;prof=165:1:Leatherworking
step
    .se skill,186,1,Mining
    .se !knows,1230161
    >>|cffffd100Camping 101: Mining|r
    >>Messana Ventauge a recebe quando sua perícia em Mining chegar a 20: colete ou fabrique até lá; enquanto isso, o guia segue em frente.
    .goto 2521,41.65,44.71
    .accept 97970 >>Aceite Camping 101: Mining - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96046+97907+97923+97935+97948+97959;prof=186:1:Mining
step
    .se skill,171,1,Alchemy
    .se !knows,1230564
    >>|cffffd100Introdução ao acampamento: Alquimia|r
    >>Nyassa Estiágil a recebe quando sua perícia em Alchemy chegar a 20: colete ou fabrique até lá; enquanto isso, o guia segue em frente.
    .goto 2521,41.65,44.71
    .accept 97963 >>Aceite Introdução ao acampamento: Alquimia - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96045+97899+97915+97927+97938+97951;prof=171:1:Alchemy
step
    .se skill,164,1,Blacksmithing
    .se !knows,1230171
    >>|cffffd100Camping 101: Blacksmithing|r
    >>Aedi Triforjado a recebe quando sua perícia em Blacksmithing chegar a 20: colete ou fabrique até lá; enquanto isso, o guia segue em frente.
    .goto 2521,41.65,44.71
    .accept 97964 >>Aceite Camping 101: Blacksmithing - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96044+97900+97916+97928+97939+97952;prof=164:1:Blacksmithing
step
    .se skill,356,1,Fishing
    .se !knows,1229745
    >>|cffffd100Introdução ao acampamento: Pesca|r
    >>Fenn Bontempo a recebe quando sua perícia em Fishing chegar a 20: colete ou fabrique até lá; enquanto isso, o guia segue em frente.
    .goto 2521,41.65,44.71
    .accept 97967 >>Aceite Introdução ao acampamento: Pesca - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96050+97904+97920+97932+97943+97956;prof=356:1:Fishing
step
    .se skill,182,1,Herbalism
    .se !knows,1229705
    >>|cffffd100Introdução ao acampamento: Herborismo|r
    >>Halassa Relvento recebe a missão quando sua habilidade em Herbalism chegar a 20: colete ou produza até lá; o guia continua enquanto isso.
    .goto 2521,41.65,44.71
    .accept 97968 >>Aceite Introdução ao acampamento: Herborismo - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96055+97905+97921+97933+97944+97957;prof=182:1:Herbalism
step
    .se skill,197,1,Tailoring
    .se !knows,1229504
    >>|cffffd100Camping 101: Tailoring|r
    >>Taleen Cintilinha a recebe quando sua perícia em Tailoring chegar a 20: colete ou fabrique até lá; enquanto isso, o guia segue em frente.
    .goto 2521,41.65,44.71
    .accept 97972 >>Aceite Camping 101: Tailoring - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96057+96102+97925+97937+97950+97961+97973;prof=197:1:Tailoring
step
    .se skill,333,1,Enchanting
    .se !knows,1230643
    >>|cffffd100Camping 101: Enchanting|r
    >>Nasalanna Cantavento a recebe quando sua perícia em Enchanting chegar a 20: colete ou fabrique até lá; enquanto isso, o guia segue em frente.
    .goto 2521,41.65,44.71
    .accept 98284 >>Aceite Camping 101: Enchanting - |cMC_FRIENDLY_Raan Ventoferoz|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96059+97901+97917+97929+97940+97953+98286;prof=333:1:Enchanting
step
    >>|cffffd100{area:16624=Shen'dar Village}|r
    .goto 2521,45.58,45.45
    .turnin -92514 >>Entregue Boas-vindas à Aldeia de Shen'dar - |cMC_FRIENDLY_Oficial Aonda|r
    .goto 2521,45.58,45.45
    .accept 92517 >>Aceite O elemento criminoso - |cMC_FRIENDLY_Oficial Aonda|r
    .req nivel=4;pre=92514+93461
    .goto 2521,44.39,44.94
    .accept 92516 >>Aceite Hipogrifos hostis - |cMC_FRIENDLY_Teeri Benvento|r
    .req nivel=4;pre=92514+93461
    .goto 2521,44.39,44.94
    .accept 93319 >>Aceite Pedras eólicas roubadas - |cMC_FRIENDLY_Teeri Benvento|r
    .req nivel=4;pre=92514+93461
    .goto 2521,44.59,44.46
    .accept 92515 >>Aceite O gargalo das garraltivas - |cMC_FRIENDLY_Indari Tramassol|r
    .req nivel=4;pre=92514+93461;todas=92472
    .goto 2521,44.8,44.25
    .accept 93951 >>Aceite Leve beleza - |cMC_FRIENDLY_Taleen Cintilinha|r
    .req nivel=4;pre=92514+93461
    .goto 2521,43.85,43.9
    .complete -96646 >>Complete Introdução ao Acampamento: Cozinha
    .goto 2521,43.78,43.85
    .turnin -96646 >>Entregue Introdução ao Acampamento: Cozinha - |cMC_FRIENDLY_Zerril Brisabranda|r
    .goto 2521,43.78,43.85
    .accept 92553 >>Aceite Reabastecendo a despensa - |cMC_FRIENDLY_Zerril Brisabranda|r
    .req nivel=4;pre=92514+93461;todas=92472
step
    .se onquest,97971
    .se complete,97971
    >>|cffffd100Mendalass Emendarrapo|r
    .goto 2521,43.29,43.37
    .complete -97971 >>Complete Camping 101: Skinning
    .req prof=393:1:Skinning
    .goto 2521,43.21,43.45
    .turnin -97971 >>Entregue Camping 101: Skinning - |cMC_FRIENDLY_Mendalass Emendarrapo|r
    .req prof=393:1:Skinning
step
    .se onquest,97965
    .se complete,97965
    >>|cffffd100Naleeia Emendarrapo|r
    .goto 2521,43.08,46.31
    .complete -97965 >>Complete Introdução ao acampamento: Primeiros Socorros
    .req prof=129:1:First Aid
    .goto 2521,43.09,46.29
    .turnin -97965 >>Entregue Introdução ao acampamento: Primeiros Socorros - |cMC_FRIENDLY_Naleeia Emendarrapo|r
    .req prof=129:1:First Aid
step
    .se onquest,97969
    .se complete,97969
    >>|cffffd100Indari Tramassol|r
    .goto 2521,44.68,44.52
    .complete -97969 >>Complete Introdução ao acampamento: Couraria
    .req prof=165:1:Leatherworking
    .goto 2521,44.59,44.46
    .turnin -97969 >>Entregue Introdução ao acampamento: Couraria - |cMC_FRIENDLY_Indari Tramassol|r
    .req prof=165:1:Leatherworking
step
    .se onquest,97970
    .se complete,97970
    >>|cffffd100Messana Ventauge|r
    .goto 2521,44.77,44.56
    .complete -97970 >>Complete Camping 101: Mining
    .req prof=186:1:Mining
    .goto 2521,44.68,44.53
    .turnin -97970 >>Entregue Camping 101: Mining - |cMC_FRIENDLY_Messana Ventauge|r
    .req prof=186:1:Mining
step
    .se onquest,97963
    .se complete,97963
    >>|cffffd100Nyassa Estiágil|r
    .goto 2521,43.69,43.42
    .complete -97963 >>Complete Introdução ao acampamento: Alquimia
    .req prof=171:1:Alchemy
    .goto 2521,43.69,43.4
    .turnin -97963 >>Entregue Introdução ao acampamento: Alquimia - |cMC_FRIENDLY_Nyassa Estiágil|r
    .req prof=171:1:Alchemy
step
    .se onquest,97964
    .se complete,97964
    >>|cffffd100Aedi Triforjado|r
    .goto 2521,44.88,44.37
    .complete -97964 >>Complete Camping 101: Blacksmithing
    .req prof=164:1:Blacksmithing
    .goto 2521,44.81,44.36
    .turnin -97964 >>Entregue Camping 101: Blacksmithing - |cMC_FRIENDLY_Aedi Triforjado|r
    .req prof=164:1:Blacksmithing
step
    .se onquest,97967
    .se complete,97967
    >>|cffffd100Fenn Bontempo|r
    .goto 2521,45.02,48.44
    .complete -97967 >>Complete Introdução ao acampamento: Pesca
    .req prof=356:1:Fishing
    .goto 2521,44.94,48.43
    .turnin -97967 >>Entregue Introdução ao acampamento: Pesca - |cMC_FRIENDLY_Fenn Bontempo|r
    .req prof=356:1:Fishing
step
    .se onquest,97968
    .se complete,97968
    >>|cffffd100Halassa Relvento|r
    .goto 2521,42.97,43.54
    .complete -97968 >>Complete Introdução ao acampamento: Herborismo
    .req prof=182:1:Herbalism
    .goto 2521,42.97,43.54
    .turnin -97968 >>Entregue Introdução ao acampamento: Herborismo - |cMC_FRIENDLY_Halassa Relvento|r
    .req prof=182:1:Herbalism
step
    .se onquest,97972
    .se complete,97972
    >>|cffffd100Taleen Cintilinha|r
    .goto 2521,44.8,44.25
    .complete -97972 >>Complete Camping 101: Tailoring
    .req prof=197:1:Tailoring
    .goto 2521,44.8,44.25
    .turnin -97972 >>Entregue Camping 101: Tailoring - |cMC_FRIENDLY_Taleen Cintilinha|r
    .req prof=197:1:Tailoring
step
    .se onquest,98284
    .se complete,98284
    >>|cffffd100Nasalanna Cantavento|r
    .goto 2521,43.2,43.24
    .complete -98284 >>Complete Camping 101: Enchanting
    .req prof=333:1:Enchanting
    .goto 2521,43.2,43.24
    .turnin -98284 >>Entregue Camping 101: Enchanting - |cMC_FRIENDLY_Nasalanna Cantavento|r
    .req prof=333:1:Enchanting
step
    >>|cffffd100{area:16624=Shen'dar Village}: vá matando estes pelo caminho|r
    >>As Garraltivas e os Vagaventos dividem as campinas em volta de {area:16624=Shen'dar Village}; os Vagaventos são mais numerosos logo a oeste dela. Eles deixam cair tanto os Ovos Pequenos quanto Carne de Moa para Zerril Brisabranda.
    .goto 2521,42.32,39.19,40,0
    .goto 2521,45.67,41.41,40,0
    .goto 2521,47.66,38.93,29,0
    .goto 2521,37,46.86,28,0
    .goto 2521,36.3,52.76,40,0
    .complete -92553,1 >>Colete |cMC_LOOT_Ovo Pequeno|r (Protetor Hipogrifo, Matriarca Hipogrifo)
    .goto 2521,38.6,43.6,40,0
    .goto 2521,39.6,42.3,40,0
    .goto 2521,40.1,44.7,40,0
    .goto 2521,40.4,40,40,0
    .goto 2521,41.6,42,40,0
    .goto 2521,42.1,44.4,40,0
    .goto 2521,41.4,38.3,40,0
    .goto 2521,42.8,40.3,40,0
    .complete -92553,2 >>Colete |cMC_LOOT_Carne de Moa|r (Vagaventos)
step
    >>|cffffd100Entregas em {area:16624=Shen'dar Village}|r
    >>Zerril Brisabranda, Teeri Benvento, Taleen Cintilinha, Danarii Bramivéu e Oficial Aonda estão todos em {area:16624=Shen'dar Village}. Se ainda faltar Carne de Moa, os Vagaventos pastam logo a oeste da aldeia; os acampamentos Al'Aketh ao sul e sudeste dela são um ou dois níveis mais altos.
    .goto 2521,43.78,43.85
    .turnin -92553 >>Entregue Reabastecendo a despensa - |cMC_FRIENDLY_Zerril Brisabranda|r
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: vá matando estes pelo caminho|r
    >>Os aprendizes treinam a nordeste da aldeia. Os acampamentos de bandidos ficam a nordeste da aldeia; Bennic "Malevento" manda no acampamento lá de cima. São os bandidos que estão com as pedras eólicas roubadas.
    .goto 2521,41.8,42.6,40,0
    .goto 2521,42.4,45.4,40,0
    .goto 2521,43.9,43.3,40,0
    .goto 2521,44.7,45.4,40,0
    .goto 2521,46.3,42.9,40,0
    .goto 2521,45.5,41,40,0
    .goto 2521,45.1,38.7,40,0
    .goto 2521,46.1,36.6,40,0
    .complete -92515,1 >>Colete |cMC_LOOT_Pelagem de Garraltiva|r (Garraltiva)
    .goto 2521,45.8,41.6,40,0
    .goto 2521,45.9,40.3,22,0
    .goto 2521,46.2,39.1,36,0
    .goto 2521,47.2,40.4,28,0
    .goto 2521,45.9,37.3,40,0
    .goto 2521,47.6,38.8,40,0
    .complete -94411,1 >>Mate |cMC_ENEMY_Aprendiz da Alta Ordem|r
    .goto 2521,47.1,40.2,25,0
    .goto 2521,48.3,38,40,0
    .goto 2521,47.4,36.4,40,0
    .goto 2521,49.6,39.4,40,0
    .goto 2521,49.7,35.3,33,0
    .goto 2521,50.5,33.9,31,0
    .complete -93319,1 >>Colete |cMC_LOOT_Pedra Eólica Roubada|r (Bandido do Planalto, Bennic "Malevento")
    .goto 2521,47.1,40.2,25,0
    .goto 2521,48.3,38,40,0
    .goto 2521,47.4,36.4,40,0
    .goto 2521,49.6,39.4,40,0
    .goto 2521,49.7,35.3,33,0
    .goto 2521,50.4,33.8,24,0
    .complete -92517,1 >>Mate |cMC_ENEMY_Bandido do Planalto|r
    .goto 2521,50.62,34.27
    .complete -92517,2 >>Mate |cMC_ENEMY_Bennic "Malevento"|r |cff9a9a9a(No subterrâneo)|r
step
    .se group
    >>|cffffd100Quadro de recompensas de Shen'dar|r
    .goto 2521,43.33,45.87
    .accept 93318 >>Aceite PROCURA-SE: Vulgara, a Insaciável - |cMC_FRIENDLY_Recompensa: Vulgara, Insaciável!|r |cff9a9a9a(o quadro de recompensas)|r
    .req nivel=4;pre=92514+93461
step
    >>|cffffd100Entregas em {area:16624=Shen'dar Village}|r
    .goto 2521,45.58,45.45
    .turnin -92517 >>Entregue O elemento criminoso - |cMC_FRIENDLY_Oficial Aonda|r
    .goto 2521,45.58,45.45
    .accept 93036 >>Aceite Infiltrando-se na seita - |cMC_FRIENDLY_Oficial Aonda|r
    .req nivel=5;pre=92517
    .goto 2521,44.79,45.43
    .turnin -93036 >>Entregue Infiltrando-se na seita - |cMC_FRIENDLY_Sania Fluviprata|r
    .goto 2521,44.79,45.43
    .accept 92529 >>Aceite Aldeia de Falaath - |cMC_FRIENDLY_Sania Fluviprata|r
    .req nivel=5;pre=93036
    .goto 2521,44.59,44.46
    .turnin -92515 >>Entregue O gargalo das garraltivas - |cMC_FRIENDLY_Indari Tramassol|r
    .goto 2521,44.39,44.94
    .turnin -93319 >>Entregue Pedras eólicas roubadas - |cMC_FRIENDLY_Teeri Benvento|r
    .goto 2521,44.86,45.13 << Warrior
    .goto 2521,45.13,44.31 << Druid
    .goto 2521,45.03,45.79 << Mage
    .goto 2521,45.2,44.28 << Hunter
    .goto 2521,43.45,44.81 << Shaman
    .goto 2521,43.1,43.32 << Rogue
    .trainer >>Treine suas magias de classe
    .goto 2521,43.47,44.67
    .turnin -94411 >>Entregue Magos metidos - |cMC_FRIENDLY_Illaya Ventâmbar|r
step
    .se group
    >>|cffffd100Vulgara, Insaciável|r
    >>Vulgara, Insaciável espreita ao sul da aldeia, entre as Garraltivas. Vulgara, Insaciável é elite: recomenda-se formar grupo.
    .goto 2521,42.66,52.8
    .complete -93318,1 >>Colete |cMC_LOOT_Cabeça de Vulgara|r (Vulgara, Insaciável)
step
    >>|cffffd100Aldeia de Falaath|r
    >>Aldeia de Falaath fica ao sul de Shen'dar. Missionário Jasaan encontra você na entrada; reviste o guarda-roupa na casa atrás dele.
    .goto 2521,46.8,56.18
    .turnin -92529 >>Entregue Aldeia de Falaath - |cMC_FRIENDLY_Missionário Jasaan|r
    .goto 2521,46.8,56.18
    .accept 92528 >>Aceite Entre os fiéis - |cMC_FRIENDLY_Missionário Jasaan|r
    .req nivel=5;pre=92529
    .goto 2521,48.84,53.93
    .complete -92528 >>Complete Entre os fiéis |cff9a9a9a(revistar o guarda-roupa)|r
step
    >>|cffffd100Oficial Aonda|r
    >>Oficial Aonda espera em {area:16624=Shen'dar Village} pelo que você achou no guarda-roupa.
    .goto 2521,45.58,45.45
    .turnin -92528 >>Entregue Entre os fiéis - |cMC_FRIENDLY_Oficial Aonda|r
    .goto 2521,45.58,45.45
    .accept 92550 >>Aceite Pânico no planalto - |cMC_FRIENDLY_Oficial Aonda|r
    .req nivel=5;pre=92528
    .goto 2521,45.58,45.45
    .accept 93926 >>Aceite O Posto do Oeste - |cMC_FRIENDLY_Oficial Aonda|r
    .req nivel=5;pre=92528
    .goto 2521,45.15,45.19
    .accept 92551 >>Aceite Suprimentos roubados - |cMC_FRIENDLY_Danarii Bramivéu|r
    .req nivel=5;pre=92528
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: vá matando estes pelo caminho|r
    >>De volta a Aldeia de Falaath: Tempestários e Raio Vivo enchem a aldeia, os Baús de Suprimentos ficam entre as casas e Comandante Ciclas espera no extremo sudeste.
    .goto 2521,48.3,55,40,0
    .goto 2521,49.7,55.1,30,0
    .goto 2521,48.8,57.7,34,0
    .complete -92550,2 >>Mate |cMC_ENEMY_Raio Vivo|r
    .goto 2521,48.08,54.52,8,0
    .goto 2521,48.5,55.8,8,0
    .goto 2521,48.83,54.26,8,0
    .goto 2521,49,53.6,8,0
    .goto 2521,49.06,53.99,8,0
    .goto 2521,49.4,57.08,8,0
    .goto 2521,49.46,56.3,8,0
    .goto 2521,49.49,54.65,8,0
    .complete -92551,1 >>Colete |cMC_LOOT_Suprimentos de Shen'dar Roubados|r (Baú de Suprimentos)
    .goto 2521,47.7,54.7,39,0
    .goto 2521,48.4,53.2,40,0
    .goto 2521,49.6,56.1,40,0
    .goto 2521,48.2,57.4,40,0
    .goto 2521,50.3,54.3,16,0
    .goto 2521,49.8,58.3,40,0
    .complete -92550,1 >>Mate |cMC_ENEMY_Tempestário Al'Aketh|r
    .goto 2521,50.39,56.96
    .complete -92550,3 >>Colete |cMC_LOOT_Cabeça do Comandante Cyclas|r (Comandante Ciclas)
step
    .se group
    >>|cffffd100Danarii Bramivéu|r
    .goto 2521,45.15,45.19
    .turnin -93318 >>Entregue PROCURA-SE: Vulgara, a Insaciável - |cMC_FRIENDLY_Danarii Bramivéu|r
step
    >>|cffffd100{area:17674=West Pylon Watchtower}|r
    >>Siga para sudoeste até {area:17674=West Pylon Watchtower}. Pacificador Vaaniel está no topo; Bilhete Sangrento está ao lado dele.
    .goto 2521,42.34,62.1
    .complete -93926,1 >>Fale com |cMC_FRIENDLY_Pacificador Vaaniel|r |cff9a9a9a(fale com Pacificador Vaaniel)|r
    .goto 2521,42.29,62.1
    .turnin -93926 >>Entregue O Posto do Oeste - |cMC_FRIENDLY_Pacificador Vaaniel|r
    .goto 2521,42.29,62.1
    .accept 93927 >>Aceite Último pedido - |cMC_FRIENDLY_Pacificador Vaaniel|r
    .req nivel=5;pre=93926
    .goto 2521,42.37,62.07
    .complete -93927,1 >>Colete |cMC_LOOT_Bilhete Sangrento|r (Nota sangrenta)
step
    >>|cffffd100Sacerdote do Céu Aanders|r
    >>Aanders e os guardas caídos estão logo a sudoeste da torre. Pegue a pena de Raani e o sinete Cantonegro dos corpos.
    .goto 2521,41.55,62.99
    .complete -93927,2 >>Mate |cMC_ENEMY_Sacerdote do Céu Aanders|r
    .goto 2521,41.06,64.06
    .complete -93927,3 >>Colete |cMC_LOOT_Pena da Sorte de Raani|r (Raani Fitaventos)
    .goto 2521,40.98,64.09
    .complete -93927,4 >>Colete |cMC_LOOT_Sinete da Família Cantonegro|r (Arvensus Cantonegro)
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: vá matando estes pelo caminho|r
    >>Os ninhos de hipogrifo ficam a noroeste de {area:17674=West Pylon Watchtower}, a oeste de Aldeia de Falaath. A Matriarca fica na ponta oeste; Pluma de Hipogrifo está no chão em volta dos ninhos.
    .goto 2521,40.3,59.4,30,0
    .goto 2521,39.8,57.1,40,0
    .goto 2521,40.7,54.8,40,0
    .goto 2521,37.7,57.2,40,0
    .goto 2521,38.7,54.7,40,0
    .goto 2521,36.7,59.7,36,0
    .goto 2521,40.2,52.5,40,0
    .goto 2521,35.82,56.96,40,0
    .complete -92516,1 >>Mate |cMC_ENEMY_Jovem Hipogrifo|r
    .goto 2521,37.8,56.4,40,0
    .goto 2521,36.7,56.4,40,0
    .goto 2521,38.2,54.4,40,0
    .goto 2521,36.3,54,40,0
    .goto 2521,34.7,58.6,40,0
    .goto 2521,34.5,56.2,40,0
    .goto 2521,38,52.5,40,0
    .goto 2521,34.4,54,40,0
    .complete -92516,2 >>Mate |cMC_ENEMY_Protetor Hipogrifo|r
    .goto 2521,33.19,54.37,8,0
    .goto 2521,33.92,55.21,8,0
    .goto 2521,34.23,58.03,8,0
    .goto 2521,34.28,51.31,8,0
    .goto 2521,34.47,52.82,8,0
    .goto 2521,34.95,56.97,8,0
    .goto 2521,35.04,53.99,8,0
    .goto 2521,35.15,51.03,8,0
    .complete -93951,1 >>Colete |cMC_LOOT_Pluma de Hipogrifo|r (Pluma de Hipogrifo)
    .goto 2521,35.2,54.1,15,0
    .goto 2521,34.6,51.9,24,0
    .goto 2521,33,54.6,15,0
    .complete -92516,3 >>Mate |cMC_ENEMY_Matriarca Hipogrifo|r
step
    >>|cffffd100Entregas em {area:16624=Shen'dar Village}|r
    .goto 2521,44.39,44.94
    .turnin -92516 >>Entregue Hipogrifos hostis - |cMC_FRIENDLY_Teeri Benvento|r
    .goto 2521,44.8,44.25
    .turnin -93951 >>Entregue Leve beleza - |cMC_FRIENDLY_Taleen Cintilinha|r
    .goto 2521,45.15,45.19
    .turnin -92551 >>Entregue Suprimentos roubados - |cMC_FRIENDLY_Danarii Bramivéu|r
    .goto 2521,45.58,45.45
    .turnin -92550 >>Entregue Pânico no planalto - |cMC_FRIENDLY_Oficial Aonda|r
    .goto 2521,45.58,45.45
    .turnin -93927 >>Entregue Último pedido - |cMC_FRIENDLY_Oficial Aonda|r
    .goto 2521,45.58,45.45
    .accept 92579 >>Aceite To Valanaar - |cMC_FRIENDLY_Oficial Aonda|r
    .req nivel=6;todas=92550+93927
    .goto 2521,45.58,45.45
    .accept 93948 >>Aceite Entrega de sinete - |cMC_FRIENDLY_Oficial Aonda|r
    .req nivel=6;todas=92550+93927
step
    >>|cffffd100Pedra Eólica Fendaal|r
    >>Na estrada para sudeste até {area:16638=Valanaar}, Pedra Eólica Fendaal vigia Al'Aketh Assassins, logo ao norte dele.
    .goto 2521,56.73,61.04
    .accept 98512 >>Aceite Al'Aketh Assassins - |cMC_FRIENDLY_Pedra Eólica Fendaal|r
    .req nivel=6
    .goto 2521,57.9,61.1,40,0
    .goto 2521,55.73,60.52,40,0
    .goto 2521,54.7,62.8,40,0
    .goto 2521,54.2,58.3,40,0
    .complete -98512,1 >>Mate |cMC_ENEMY_Assassino de Al'Aketh|r
    .goto 2521,56.73,61.04
    .turnin -98512 >>Entregue Al'Aketh Assassins - |cMC_FRIENDLY_Pedra Eólica Fendaal|r
step
    >>|cffffd100{area:16638=Valanaar}|r
    .goto 2521,66.16,76.54
    .turnin -93948 >>Entregue Entrega de sinete - |cMC_FRIENDLY_Talaanis Cantonegro|r
    .goto 2521,66.13,76.68
    .turnin -92579 >>Entregue To Valanaar - |cMC_FRIENDLY_Valennia Tempespunho|r
    .goto 2521,66.13,76.68
    .accept 92700 >>Aceite The Grand Skyseer - |cMC_FRIENDLY_Valennia Tempespunho|r
    .req nivel=4;pre=92579
    .goto 2521,66.13,76.68
    .accept 93949 >>Aceite De antena em pé - |cMC_FRIENDLY_Valennia Tempespunho|r
    .req nivel=6;pre=93948
step
    >>|cffffd100De volta a {area:16638=Valanaar}|r
    .goto 2521,65.88,74.36
    .accept 94897 >>Aceite O destino de um amor - |cMC_FRIENDLY_Ealaane Correnimbo|r
    .req nivel=8
    .goto 2521,65.88,74.36
    .accept 94896 >>Aceite Auxílio aos refugiados - |cMC_FRIENDLY_Ealaane Correnimbo|r
    .req nivel=8
    .goto 2521,63.93,75.06
    .accept 94484 >>Aceite Silêncio enervante - |cMC_FRIENDLY_Lotheluum Brisastral|r
    .req nivel=8;fechada=94493
step
    >>|cffffd100Saltacéus|r
    >>Saltacéus saltitam pelos campos logo a oeste de Valennia.
    .goto 2521,63.4,76.7,40,0
    .goto 2521,63.2,74,37,0
    .goto 2521,65.4,75.8,40,0
    .goto 2521,63.7,78.7,40,0
    .goto 2521,62,73.8,40,0
    .goto 2521,61.1,76.5,26,0
    .complete -93949,1 >>Mate |cMC_ENEMY_Saltacéu|r
step
    >>|cffffd100Ayessa Cantalva|r
    .goto 2521,66.13,76.68
    .turnin -93949 >>Entregue De antena em pé - |cMC_FRIENDLY_Valennia Tempespunho|r
    .goto 2521,59.07,79.75
    .turnin -92700 >>Entregue The Grand Skyseer - |cMC_FRIENDLY_Ayessa Cantalva|r
    .goto 2521,59.07,79.75
    .accept 92708 >>Aceite A Grand Adventure - |cMC_FRIENDLY_Ayessa Cantalva|r
    .req nivel=7;pre=92700
    .goto 2521,59.07,79.75
    .accept 93735 >>Aceite The Broken Construct - |cMC_FRIENDLY_Ayessa Cantalva|r
    .req nivel=4;pre=92700
    .goto 2521,59.15,79.73
    .complete -92708 >>Complete A Grand Adventure |cff9a9a9a(fale com Ayessa Cantalva)|r
    .goto 2521,59.07,79.75
    .turnin -92708 >>Entregue A Grand Adventure - |cMC_FRIENDLY_Ayessa Cantalva|r
    .xp 10 >>Alcance o nível 10 << Shaman
    .goto 2521,58.23,78.57 << Shaman
    .accept 97243 >>Aceite Call of Fire - |cMC_FRIENDLY_Sessaria Andacéu|r |cff9a9a9a(Sessaria Andacéu, ao lado de Ayessa Cantalva: Call of Fire)|r << Shaman
    .req nivel=10;fechada=1524 << Shaman
    .goto 2521,58.13,78.29
    .accept 93736 >>Aceite Unwelcome Spirits - |cMC_FRIENDLY_Endaria Miranévoa|r
    .req nivel=4;pre=92700
step
    >>|cffffd100Nyalah Chamarrútila e Alvarion Campo de Vento|r
    >>Nyalah Chamarrútila espera dentro de uma casa na borda oeste de {area:16638=Valanaar}; Alvarion Campo de Vento está ali pertinho.
    .goto 2521,62.13,72.63
    .home 16638 >>Defina sua Pedra de Regresso: {area:16638=Valanaar}
    .goto 2521,62.09,73.26
    .accept 92679 >>Aceite Dízimo de sangue - |cMC_FRIENDLY_Alvarion Campo de Vento|r
    .req nivel=5
    .goto 2521,62.09,73.26
    .complete -92679,2 >>Fale com |cMC_FRIENDLY_Alvarion Campo de Vento|r
    .xp 10 >>Alcance o nível 10 << Hunter
    .goto 2521,59.58,72.6 << Hunter
    .accept 94978 >>Aceite Taming the Beast - |cMC_FRIENDLY_Quel'ana Ventiágil|r |cff9a9a9a(Quel'ana Ventiágil, a poucos passos a oeste de Nyalah Chamarrútila: Taming the Beast, o primeiro bastão)|r << Hunter
    .req nivel=10 << Hunter
    .goto 2521,60.63,72.69
    .accept 93317 >>Aceite Temporada do caranguejo - |cMC_FRIENDLY_Nyalah Chamarrútila|r |cff9a9a9a(Nyalah Chamarrútila, lá dentro)|r
    .req nivel=4
step
    >>|cffffd100Riaani Ventonegro|r
    >>Riaani Ventonegro fica em {area:16626=Gustberry Lowlands}, logo a noroeste da cidade.
    .goto 2521,58.98,73.02
    .turnin -93735 >>Entregue The Broken Construct - |cMC_FRIENDLY_Riaani Ventonegro|r
    .goto 2521,58.98,73.02
    .accept 93737 >>Aceite The Broken Construct - |cMC_FRIENDLY_Riaani Ventonegro|r
    .req nivel=4;pre=93735
    .goto 2521,58.98,73.02
    .complete -93737,1 >>Fale com |cMC_FRIENDLY_Riaani Ventonegro|r
    .xp 10 >>Alcance o nível 10 << Warrior
    .goto 2521,59.82,72.85 << Warrior
    .accept 94003 >>Aceite The Skybreaker Bulwark - |cMC_FRIENDLY_Seena Rompe-céus|r |cff9a9a9a(Seena Rompe-céus, ao lado de Riaani Ventonegro: The Skybreaker Bulwark)|r << Warrior
    .req nivel=10 << Warrior
step
    >>|cffffd100{area:16663=Windfield Orchard}|r
    >>{area:16663=Windfield Orchard} fica a oeste de {area:16638=Valanaar}, pela estrada costeira.
    .goto 2521,46.7,81.95
    .complete -92679,1 >>Fale com |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .goto 2521,46.7,81.95
    .turnin -92679 >>Entregue Dízimo de sangue - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .goto 2521,46.7,81.95
    .accept 92682 >>Aceite Faça alguma coisa útil - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .req nivel=5;pre=92679
    .goto 2521,46.7,81.95
    .accept 92683 >>Aceite Pó de asaleve - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .req nivel=5;pre=92679
    .goto 2521,46.7,81.95
    .accept 92684 >>Aceite Vagaventos turrões turrões - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .req nivel=5;pre=92679
step
    >>|cffffd100O pomar|r
    >>Maçãs-dos-raios e pó de asaleve estão espalhados pelo pomar; Bandidos Famintos o saqueiam. Vagaventos pastam nos campos a leste dele. O constructo quebrado flutua na borda norte do pomar.
    .goto 2521,46.01,79.32,8,0
    .goto 2521,46.08,78.89,8,0
    .goto 2521,46.19,78.32,8,0
    .goto 2521,46.23,79.65,8,0
    .goto 2521,46.3,79.2,8,0
    .goto 2521,46.34,80.1,8,0
    .goto 2521,46.45,78.49,8,0
    .goto 2521,46.5,78.13,8,0
    .complete -92682,1 >>Colete |cMC_LOOT_Maçã-dos-raios Madura|r (Maçã-dos-raios Madura) |cff9a9a9a(Maçãs-dos-raios Maduras)|r
    .goto 2521,47.9,82.6,40,0
    .goto 2521,49.5,82.3,36,0
    .goto 2521,46.7,79.8,40,0
    .goto 2521,49,84.5,40,0
    .goto 2521,48.5,79.4,40,0
    .goto 2521,49.9,80.5,40,0
    .complete -92682,2 >>Mate |cMC_ENEMY_Bandido Faminto|r |cff9a9a9a(Bandidos Famintos)|r
    .goto 2521,50,82.3,40,0
    .goto 2521,51.5,82.4,40,0
    .goto 2521,51.6,79.9,40,0
    .goto 2521,53.2,78.5,40,0
    .goto 2521,49.4,79.6,40,0
    .goto 2521,49.37,75.15,40,0
    .goto 2521,52.9,70.3,40,0
    .goto 2521,55.6,69.7,40,0
    .complete -92684,1 >>Colete |cMC_LOOT_Lombo de Vagaventos das Terras Baixas|r (Vagaventos Turrão)
    .goto 2521,49.9,81.5,40,0
    .goto 2521,50.5,80.1,26,0
    .goto 2521,48.4,78.7,37,0
    .goto 2521,51.7,82.7,40,0
    .goto 2521,49.7,77.4,35,0
    .goto 2521,47.6,76.8,40,0
    .goto 2521,51.4,76.5,19,0
    .complete -92683,1 >>Colete |cMC_LOOT_Pó de Asaleve|r (Flutterfly Dust)
    .goto 2521,48.92,78.65
    .accept 92698 >>Aceite What Is My Purpose? - |cMC_FRIENDLY_Construto Ciclônico Defeituoso|r
    .req nivel=5;pre=92679
    .goto 2521,51.18,86.09 << Shaman
    .turnin -97243 >>Entregue Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r << Shaman
    .goto 2521,51.18,86.09 << Shaman
    .accept 97244 >>Aceite Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r << Shaman
    .req nivel=10;pre=97243 << Shaman
step
    >>|cffffd100Aamelia Campo de Vento|r
    .goto 2521,46.7,81.95
    .turnin -92682 >>Entregue Faça alguma coisa útil - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .goto 2521,46.7,81.95
    .turnin -92684 >>Entregue Vagaventos turrões turrões - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .goto 2521,46.7,81.95
    .turnin -92683 >>Entregue Pó de asaleve - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .goto 2521,46.7,81.95
    .turnin -92698 >>Entregue What Is My Purpose? - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .goto 2521,46.7,81.95
    .accept 92685 >>Aceite The Hills Have Eyes - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .req nivel=5;todas=92682+92683+92684
step
    >>|cffffd100{area:16626=Gustberry Lowlands}: vá matando estes pelo caminho|r
    >>Os Bandoleiros Bandidos tomaram as colinas ao norte de {area:16663=Windfield Orchard}; são eles que deixam cair as Máscaras de Bandido Manchadas de Sangue.
    .goto 2521,46.5,80.8,40,0
    .goto 2521,45.9,77.9,40,0
    .goto 2521,47.8,77.7,40,0
    .goto 2521,47.83,74.74,40,0
    .goto 2521,49.8,76.2,40,0
    .goto 2521,50.5,73.1,40,0
    .goto 2521,51.4,69.6,40,0
    .goto 2521,54.4,73.1,40,0
    .complete -92685,1 >>Colete |cMC_LOOT_Máscara de Bandido Manchada de Sangue|r (Bandoleiro Bandido)
    .goto 2521,43.26,74.5,8,0
    .goto 2521,43.54,74.64,8,0
    .goto 2521,43.66,75.08,8,0
    .goto 2521,43.85,75.37,8,0
    .goto 2521,44.7,73.4,8,0
    .goto 2521,44.71,76.76,8,0
    .goto 2521,44.8,74.2,8,0
    .goto 2521,45.04,73.61,8,0
    .complete -93737,4 >>Colete |cMC_LOOT_Núcleo de Constructo de Ar|r (Construct Parts)
step
    >>|cffffd100Defendendo o que é nosso|r
    .goto 2521,46.7,81.95
    .turnin -92685 >>Entregue The Hills Have Eyes - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .goto 2521,46.7,81.95
    .accept 92693 >>Aceite Defendendo o que é nosso - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .req nivel=5;pre=92685
    .goto 2521,46.66,81.91
    .complete -92693,1 >>Fale com |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .goto 2521,47.53,78.51,15,0
    .goto 2521,49,77.9,40,0
    .goto 2521,48.3,76.1,40,0
    .complete -92693,2 >>Mate |cMC_ENEMY_Ferauu the Bludgeon|r
    .goto 2521,47.28,79.86
    .turnin -92693 >>Entregue Defendendo o que é nosso - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .goto 2521,47.28,79.86
    .accept 92703 >>Aceite Deliver the News - |cMC_FRIENDLY_Aamelia Campo de Vento|r
    .req nivel=5;pre=92693
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: vá matando estes pelo caminho|r
    >>Raio Cristalizado está numa caverna nas colinas a noroeste de Riaani Ventonegro.
    .goto 2521,51.54,70.55,34,0
    .goto 2521,52.2,74.8,40,0
    .goto 2521,53.6,77.4,40,0
    .complete -93317,1 >>Colete |cMC_LOOT_Carne de Rastejante Cantéolo|r (Rastejante Cantéolo)
    .goto 2521,51.4,67.5,8,0
    .goto 2521,51.8,67.28,8,0
    .goto 2521,51.9,65.6,8,0
    .goto 2521,52.8,64.8,8,0
    .goto 2521,52.87,66.23,8,0
    .goto 2521,53.16,65.56,8,0
    .complete -93737,2 >>Colete |cMC_LOOT_Raio Cristalizado|r (Peças de Constructo) |cff9a9a9a(No subterrâneo)|r
    .goto 2521,51.6,71.9 << Hunter
    .complete -94978,1 >>Mate |cMC_ENEMY_Rastejante Cantéolo|r |cff9a9a9a(dome um com o primeiro Bastão de Adestramento de Quel'ana Ventiágil enquanto estiver no meio deles)|r << Hunter
step
    >>|cffffd100Girozéfiro Encantado|r
    >>Os Girozéfiros Encantados estão debaixo d'água, bem ao norte, a leste de {area:16624=Shen'dar Village} e a sudoeste de {area:16625=Windsong Lake}.
    .goto 2521,49.4,46,8,0
    .goto 2521,49.94,44.85,8,0
    .goto 2521,50.56,44.37,8,0
    .goto 2521,51.51,46.51,8,0
    .goto 2521,52.4,45.8,8,0
    .goto 2521,52.77,51.6,8,0
    .goto 2521,52.8,49.7,8,0
    .goto 2521,53.07,51.26,8,0
    .complete -93737,3 >>Colete |cMC_LOOT_Girozéfiro Encantado|r (Peças de Constructo) |cff9a9a9a(Debaixo d'água)|r
step
    >>|cffffd100Alvarion Campo de Vento e Riaani Ventonegro|r
    .goto 2521,62.09,73.26
    .turnin -92703 >>Entregue Deliver the News - |cMC_FRIENDLY_Alvarion Campo de Vento|r
step << Warrior/Hunter/Rogue/Shaman/Druid
    >>|cffffd100Instrutor de classe|r
    .goto 2521,63.93,75.06 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,59.82,72.85 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,59.82,72.48 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,59.58,72.6 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,58.23,78.57 << Warrior/Hunter/Rogue/Shaman/Druid
    .trainer >>Treine suas magias de classe << Warrior/Hunter/Rogue/Shaman/Druid
step << Warlock
    >>|cffffd100Instrutor de bruxo|r
    .goto 1411,40.6,68.4 << Warlock
    .trainer >>Treine suas magias de classe |cff9a9a9a(Rupertino Boch em {zone:1420=Tirisfal Glades}; {area:16638=Valanaar} não tem instrutor de bruxo)|r << Warlock
step
    >>|cffffd100{area:16638=Valanaar}|r
    .goto 2521,60.63,72.69
    .turnin -93317 >>Entregue Temporada do caranguejo - |cMC_FRIENDLY_Nyalah Chamarrútila|r
    .goto 2521,58.98,73.02
    .turnin -93737 >>Entregue The Broken Construct - |cMC_FRIENDLY_Riaani Ventonegro|r
    .goto 2521,58.98,73.02
    .accept 93738 >>Aceite The Broken Construct - |cMC_FRIENDLY_Riaani Ventonegro|r
    .req nivel=4;pre=93737
step << Hunter
    >>|cffffd100Taming the Beast|r
    >>Quel'ana Ventiágil pega de volta o primeiro Bastão de Adestramento e entrega mais dois, um de cada vez: Vagaventos Turrões e Vuldrens Alfa andam pelos campos logo ao norte dela. Dome cada um com o seu bastão e devolva o bastão a ela. Quel'dora Ventiágil, ao lado dela, ensina {spell:5149=Beast Training}.
    .goto 2521,59.58,72.6
    .turnin -94978 >>Entregue Taming the Beast - |cMC_FRIENDLY_Quel'ana Ventiágil|r
    .goto 2521,59.58,72.6
    .accept 94979 >>Aceite Taming the Beast - |cMC_FRIENDLY_Quel'ana Ventiágil|r
    .req nivel=10;pre=94978
    .goto 2521,59.9,69.8
    .complete -94979,1 >>Mate |cMC_ENEMY_Vagaventos Turrão|r
    .goto 2521,59.58,72.6
    .turnin -94979 >>Entregue Taming the Beast - |cMC_FRIENDLY_Quel'ana Ventiágil|r
    .goto 2521,59.58,72.6
    .accept 94013 >>Aceite Taming the Beast - |cMC_FRIENDLY_Quel'ana Ventiágil|r
    .req nivel=10;pre=94979;fechada=6063
    .goto 2521,61.6,68.8
    .complete -94013,1 >>Mate |cMC_ENEMY_Vuldren Alfa|r
    .goto 2521,59.58,72.6
    .turnin -94013 >>Entregue Taming the Beast - |cMC_FRIENDLY_Quel'ana Ventiágil|r
    .goto 2521,59.58,72.6
    .accept 94050 >>Aceite Training the Beast - |cMC_FRIENDLY_Quel'ana Ventiágil|r
    .req nivel=10;pre=94013
    .goto 2521,59.59,72.53
    .turnin -94050 >>Entregue Training the Beast - |cMC_FRIENDLY_Quel'dora Ventiágil|r
step
    >>|cffffd100Ayessa Cantalva|r
    >>Belathaan Brightwish espera na estrada ao norte de {area:16638=Valanaar}, na direção de {area:16629=Shrine of Akir}.
    .goto 2521,59.07,79.75
    .turnin -93738 >>Entregue The Broken Construct - |cMC_FRIENDLY_Ayessa Cantalva|r
    .goto 2521,59.07,79.75
    .accept 93746 >>Aceite Reação firme - |cMC_FRIENDLY_Ayessa Cantalva|r
    .req nivel=4;pre=93738
    .goto 2521,59.92,57.03
    .complete -93746,1 >>Mate |cMC_ENEMY_Belathaan Brightwish|r
    .goto 2521,59.07,79.75
    .turnin -93746 >>Entregue Reação firme - |cMC_FRIENDLY_Ayessa Cantalva|r
    .goto 2521,59.07,79.75
    .accept 92871 >>Aceite In Service of Zephras - |cMC_FRIENDLY_Ayessa Cantalva|r
    .req nivel=6;pre=93746
    .goto 2521,59.07,79.75
    .accept 93740 >>Aceite Blood for Blood - |cMC_FRIENDLY_Ayessa Cantalva|r
    .req nivel=6;pre=93746
step
    >>|cffffd100Valennia Tempespunho|r
    .goto 2521,66.13,76.68
    .turnin -92871 >>Entregue In Service of Zephras - |cMC_FRIENDLY_Valennia Tempespunho|r
    .goto 2521,66.13,76.68
    .accept 93320 >>Aceite Tower Defense - |cMC_FRIENDLY_Valennia Tempespunho|r
    .req nivel=6;pre=92860+92871
step << Druid
    >>|cffffd100Lotheluum Brisastral|r
    >>Lotheluum Brisastral fica no lado leste de {area:16638=Valanaar}. Urs'endris espera junto à cachoeira logo ao norte de {area:17675=East Pylon Watchtower}: saia da cidade pelo norte, suba a crista a leste da estrada e plane até ele com {spell:1259416=Walk on Air}.
    .goto 2521,63.93,75.06
    .accept 94006 >>Aceite The Great Ursera Spirit - |cMC_FRIENDLY_Lotheluum Brisastral|r
    .req nivel=10
    .goto 2521,69.69,61.57
    .turnin -94006 >>Entregue The Great Ursera Spirit - |cMC_FRIENDLY_Urs'endris|r
    .goto 2521,69.69,61.57
    .accept 94638 >>Aceite Strength and Mercy - |cMC_FRIENDLY_Urs'endris|r
    .req nivel=10;pre=94006
step
    >>|cffffd100{area:17675=East Pylon Watchtower}|r
    >>Siga para nordeste até {area:17675=East Pylon Watchtower}. O acampamento Al'Aketh fica logo a oeste dela, com Commander Belguilos na ponta norte. Qualquer sectário pode deixar cair um amuleto de pedra eólica.
    .goto 2521,69.57,67.12
    .turnin -93320 >>Entregue Tower Defense
    .goto 2521,69.57,67.12
    .accept 92642 >>Aceite Disrupting Logistics
    .req nivel=6;pre=93320
    .goto 2521,69.57,67.12
    .accept 92645 >>Aceite Breaking the Breaker
    .req nivel=6;pre=93320
    .goto 2521,65,66.7
    .complete -92642,1 >>Mate |cMC_ENEMY_Al'Aketh Healer|r
    .goto 2521,65.2,67.9,40,0
    .goto 2521,65.1,66.1,35,0
    .goto 2521,65.8,64.9,40,0
    .goto 2521,65.5,69.8,28,0
    .goto 2521,62.9,66.8,34,0
    .goto 2521,63.6,69.6,40,0
    .complete -92642,2 >>Mate |cMC_ENEMY_Al'Aketh Brawler|r
    .goto 2521,65.58,65.62
    .complete -92645,1 >>Mate |cMC_ENEMY_Commander Belguilos|r
    .goto 2521,65.7,65.1,40,0
    .goto 2521,64.8,66.9,40,0
    .goto 2521,62.7,62,40,0
    .goto 2521,60.3,62.6,40,0
    .goto 2521,61.4,70.9,40,0
    .goto 2521,65.5,56.7,40,0
    .goto 2521,62.6,52.7,40,0
    .goto 2521,59.4,52.5,40,0
    .complete -93740,1 >>Colete |cMC_LOOT_Patuá da Pedra Eólica de Al'Aketh|r (Al'Aketh Preacher, Pilhador Al'Aketh, Caça-tempestades Al'Aketh)
    .goto 2521,64.43,63.71 << Shaman
    .complete -97244,1 >>Colete |cMC_LOOT_Coração de Faladiel|r (Skypriest Faladiel) |cff9a9a9a(Skypriest Faladiel, na colina a oeste da cachoeira, logo ao norte da torre de vigia)|r << Shaman
    .goto 2521,69.57,67.12
    .turnin -92642 >>Entregue Disrupting Logistics
    .goto 2521,69.57,67.12
    .turnin -92645 >>Entregue Breaking the Breaker
    .goto 2521,69.57,67.12
    .accept 92880 >>Aceite Retorno a Valanaar
    .req nivel=6;todas=92642+92645
step
    >>|cffffd100De volta a {area:16638=Valanaar}|r
    .goto 2521,59.07,79.75
    .turnin -93740 >>Entregue Blood for Blood - |cMC_FRIENDLY_Ayessa Cantalva|r
    .goto 2521,66.13,76.68
    .turnin -92880 >>Entregue Retorno a Valanaar - |cMC_FRIENDLY_Valennia Tempespunho|r
    .goto 2521,66.13,76.68
    .accept 92881 >>Aceite O pedido do Sumo Ancião - |cMC_FRIENDLY_Valennia Tempespunho|r
    .req nivel=6;pre=92880
    .goto 2521,66.16,76.54
    .turnin -92881 >>Entregue O pedido do Sumo Ancião - |cMC_FRIENDLY_Talaanis Cantonegro|r
    .goto 2521,66.16,76.54
    .accept 92643 >>Aceite O desertor - |cMC_FRIENDLY_Talaanis Cantonegro|r
    .req nivel=6;todas=92881+92880
step
    >>|cffffd100O traidor|r
    >>A casa do vira-casaca fica em {area:16626=Gustberry Lowlands}, a noroeste de {area:16638=Valanaar}, logo ao norte de Pedra Eólica Fendaal.
    .goto 2521,56,58.8
    .complete -92643 >>Complete O desertor |cff9a9a9a(revistar o sectário morto na casa)|r
    .goto 2521,55.99,58.76
    .turnin -92643 >>Entregue O desertor - |cMC_FRIENDLY_Cultista Morto|r
    .goto 2521,55.99,58.76
    .accept 92644 >>Aceite Uma notícia infeliz - |cMC_FRIENDLY_Cultista Morto|r
    .req nivel=6;pre=92643
step << Druid
    >>|cffffd100Ur'endra|r
    >>Ur'endra tem o covil numa caverna nos penhascos logo ao sul da casa do traidor, onde {area:16623=Shen'dar Highlands} encontra {area:16626=Gustberry Lowlands}.
    .goto 2521,53.92,65.36,15,0
    .goto 2521,55.4,67.7,18,0
    .complete -94638,1 >>Mate |cMC_ENEMY_Ur'endra|r
step << Shaman
    >>|cffffd100{zone:2521=Zephras Isle}|r
    .goto 2521,51.2,86.2,20
step << Shaman
    >>|cffffd100Olariaan Swiftburn|r
    >>Leve Coração de Faladiel para Olariaan Swiftburn no Shrine of Flames, a sudoeste de {area:16638=Valanaar}, e depois siga para oeste em {area:16623=Shen'dar Highlands}: a casa de Kuramaa fica nas colinas ao sul dos lagos dos Rastejantes Cantéolo.
    .goto 2521,51.18,86.09
    .turnin -97244 >>Entregue Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r
    .goto 2521,51.18,86.09
    .accept 97245 >>Aceite Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r
    .req nivel=10;pre=97244
    .goto 2521,42.44,68.75
    .complete -97245,1 >>Colete |cMC_LOOT_Máscara de Kuramaa|r (Kuramaa)
step << Shaman
    >>|cffffd100{zone:2521=Zephras Isle}|r
    .goto 2521,51.2,86.2,20
step << Shaman
    >>|cffffd100Chama Eterna|r
    >>Volte a Olariaan Swiftburn. Espere ele acender Brazier of Offering e leve a chama direto para Braseiro da Chama Eterna ao lado de Sessaria Andacéu em {area:16638=Valanaar} antes que o tempo acabe.
    .goto 2521,51.18,86.09
    .turnin -97245 >>Entregue Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r
    .goto 2521,51.18,86.09
    .accept 97257 >>Aceite Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r
    .req nivel=10;pre=97245
    .complete -97257 >>Complete Call of Fire
    .goto 2521,58.23,78.57
    .turnin -97257 >>Entregue Call of Fire - |cMC_FRIENDLY_Sessaria Andacéu|r
step
    >>|cffffd100Uma notícia infeliz|r
    .goto 2521,66.16,76.54
    .turnin -92644 >>Entregue Uma notícia infeliz - |cMC_FRIENDLY_Talaanis Cantonegro|r
    .goto 2521,66.16,76.54
    .accept 94568 >>Aceite Os verdadeiros planos da seita - |cMC_FRIENDLY_Talaanis Cantonegro|r
    .req nivel=6;pre=92644
    .goto 2521,66.17,76.51
    .complete -94568 >>Complete Os verdadeiros planos da seita |cff9a9a9a(fale com Talaanis Cantonegro)|r
    .goto 2521,66.16,76.54
    .turnin -94568 >>Entregue Os verdadeiros planos da seita - |cMC_FRIENDLY_Talaanis Cantonegro|r
    .goto 2521,66.16,76.54
    .accept 92640 >>Aceite Tempos desesperados - |cMC_FRIENDLY_Talaanis Cantonegro|r
    .req nivel=6;pre=94568
step
    >>|cffffd100Tempos desesperados|r
    >>Valennia pede que você ouça os dois líderes: Ayessa Cantalva, da Horda, e Elaadrin Plenovento, da Aliança. O nome de Elaadrin Plenovento aparece em vermelho para você, mas ele conversa com você mesmo assim, e a missão exige os dois.
    .goto 2521,66.13,76.68
    .complete -92640,1 >>Fale com |cMC_FRIENDLY_Valennia Tempespunho|r |cff9a9a9a(No andar de cima)|r
    .goto 2521,59.07,79.75
    .complete -92640,2 >>Fale com |cMC_FRIENDLY_Ayessa Cantalva|r
    .goto 2521,66.59,79.92
    .complete -92640,3 >>Fale com |cMC_FRIENDLY_Elaadrin Plenovento|r
    .goto 2521,66.13,76.68
    .turnin -92640 >>Entregue Tempos desesperados - |cMC_FRIENDLY_Valennia Tempespunho|r
    .goto 2521,66.13,76.68
    .accept 93065 >>Aceite Prepare-se para a batalha - |cMC_FRIENDLY_Valennia Tempespunho|r
    .req nivel=7;pre=92640
step
    >>|cffffd100De volta a {area:16638=Valanaar}|r
    .goto 2521,63.93,75.06 << Druid
    .goto 2521,65.91,80.57 << Mage
    .goto 2521,59.82,72.85 << Warrior
    .goto 2521,59.82,72.48 << Rogue
    .goto 2521,59.58,72.6 << Hunter
    .goto 2521,58.23,78.57 << Shaman
    .trainer >>Treine suas magias de classe
step
    >>|cffffd100Tempos desesperados|r
    .goto 2521,61.18,70.95
    .complete -93065,1 >>Fale com |cMC_FRIENDLY_Valennia Tempespunho|r |cff9a9a9a(fale com Valennia Tempespunho)|r
    .goto 2521,61.09,70.98
    .turnin -93065 >>Entregue Prepare-se para a batalha - |cMC_FRIENDLY_Valennia Tempespunho|r
    .goto 2521,61.09,70.98
    .accept 92947 >>Aceite Fazendo nossa jogada - |cMC_FRIENDLY_Valennia Tempespunho|r
    .req nivel=7;pre=93065
step << Warrior
    >>|cffffd100Zaal Stormshield|r
    >>Zaal Stormshield guarda Baluarte do Rompe-céus no lado oeste do santuário.
    .goto 2521,56.5,50.5
    .complete -94003,1 >>Colete |cMC_LOOT_Baluarte do Rompe-céus|r (Zaal Stormshield)
step << Druid
    >>|cffffd100Strength and Mercy|r
    >>Subindo para o norte depois de Valennia, Urs'endris espera junto à cachoeira a nordeste, logo ao norte de {area:17675=East Pylon Watchtower}: da crista acima dela, plane até lá com {spell:1259416=Walk on Air}.
    .goto 2521,69.69,61.57
    .turnin -94638 >>Entregue Strength and Mercy - |cMC_FRIENDLY_Urs'endris|r
step
    >>|cffffd100Elegael Patacardo|r
    >>Siga para o norte, entrando em {area:16631=Shadowgale Forest}; Elegael Patacardo acampa na borda sul.
    .goto 2521,61.68,39.13
    .turnin -94484 >>Entregue Silêncio enervante - |cMC_FRIENDLY_Elegael Patacardo|r
    .goto 2521,61.68,39.13
    .accept 94485 >>Aceite Lágrimas da dama - |cMC_FRIENDLY_Elegael Patacardo|r
    .req nivel=8;pre=94484+94493
    .goto 2521,61.68,39.13
    .accept 94486 >>Aceite Penas isolantes - |cMC_FRIENDLY_Elegael Patacardo|r
    .req nivel=8;pre=94484+94493
    .goto 2521,61.68,39.13
    .accept 94487 >>Aceite Indesejados e indignos - |cMC_FRIENDLY_Elegael Patacardo|r
    .req nivel=8;pre=94484+94493
step
    >>|cffffd100{area:16631=Shadowgale Forest}: vá matando estes pelo caminho|r
    >>Musgo Lágrima-de-dama cresce em volta do acampamento de Elegael Patacardo, e Shriekings voam sobre ele. O acampamento Al'Aketh a leste dela guarda Herança Sangrenta.
    .goto 2521,58.53,40.31,8,0
    .goto 2521,58.69,39.98,8,0
    .goto 2521,58.93,38.62,8,0
    .goto 2521,59.19,38.44,8,0
    .goto 2521,59.4,39.49,8,0
    .goto 2521,59.44,39.87,8,0
    .goto 2521,59.6,40.37,8,0
    .goto 2521,59.64,40.68,8,0
    .complete -94485,1 >>Colete |cMC_LOOT_Musgo Lágrima-de-dama|r (Musgo Lágrima-de-dama)
    .goto 2521,62.9,38.8,40,0
    .goto 2521,62.7,36.9,40,0
    .goto 2521,60.2,37.8,15,0
    .goto 2521,61.1,35.5,40,0
    .goto 2521,64.8,37.7,40,0
    .goto 2521,65.1,39.7,38,0
    .complete -94487,1 >>Colete |cMC_LOOT_Herança Sangrenta|r (Soldado de Infantaria Al'Aketh, Caça-tempestades Al'Aketh)
    .goto 2521,60.5,39.5,40,0
    .goto 2521,60.6,37.6,40,0
    .goto 2521,61.7,36.2,40,0
    .goto 2521,60.2,34,40,0
    .goto 2521,58.1,37.3,40,0
    .goto 2521,56.1,37,40,0
    .goto 2521,55.5,39.1,40,0
    .goto 2521,57.2,40.7,40,0
    .complete -94486,1 >>Colete |cMC_LOOT_Pena de Guinchote Imaculada|r (Guinchote Ventosombra)
step
    >>|cffffd100Elegael Patacardo de novo|r
    .goto 2521,61.68,39.13
    .turnin -94485 >>Entregue Lágrimas da dama - |cMC_FRIENDLY_Elegael Patacardo|r
    .goto 2521,61.68,39.13
    .turnin -94487 >>Entregue Indesejados e indignos - |cMC_FRIENDLY_Elegael Patacardo|r
    .goto 2521,61.68,39.13
    .turnin -94486 >>Entregue Penas isolantes - |cMC_FRIENDLY_Elegael Patacardo|r
    .goto 2521,61.68,39.13
    .accept 94488 >>Aceite Os laços que unem - |cMC_FRIENDLY_Elegael Patacardo|r
    .req nivel=8;todas=94485+94486+94487
    .goto 2521,61.68,39.13
    .accept 94489 >>Aceite As feridas da traição - |cMC_FRIENDLY_Elegael Patacardo|r
    .req nivel=8;todas=94485+94486+94487
step
    >>|cffffd100O acampamento Al'Aketh|r
    >>Comandante Haalien, Jorel Cantavento e Naaleos Murmufólia estão no acampamento do culto a leste de Elegael Patacardo. Vayn Miralua fica na borda. Haalien também deixa cair Missiva rasgada: leia para iniciar a próxima missão. Para As feridas da traição, entre no Nightfang Den, cure 7 druidas feridos e encontre Jorel Cantavento.
    .goto 2521,63.65,36.2
    .accept 93165 >>Aceite Menos misericórdia, mais orelhas - |cMC_FRIENDLY_Vayn Miralua|r
    .req nivel=8;pre=94484+94493
    .goto 2521,65.53,36.32
    .complete -94488,1 >>Colete |cMC_LOOT_Cabeça Decepada do Comandante Haalien|r (Comandante Haalien)
    .goto 2521,64.96,34.95
    .complete -94489,1 >>Mate |cMC_ENEMY_Naaleos Murmufólia|r |cff9a9a9a(No subterrâneo)|r
    .goto 2521,64.45,34.64
    .complete -94489,2 >>Fale com |cMC_FRIENDLY_Jorel Cantavento|r |cff9a9a9a(No subterrâneo)|r
    .goto 2521,63.7,37.1
    .complete -93165,1 >>Colete |cMC_LOOT_Orelha de Sectário Al'Aketh|r (Al'Aketh Preacher, Pilhador Al'Aketh, Al'Aketh Brawler)
    .goto 2521,63.65,36.2
    .turnin -93165 >>Entregue Menos misericórdia, mais orelhas - |cMC_FRIENDLY_Vayn Miralua|r
step
    >>|cffffd100Elegael Patacardo, última vez|r
    .goto 2521,61.68,39.13
    .turnin -94488 >>Entregue Os laços que unem - |cMC_FRIENDLY_Elegael Patacardo|r
    .goto 2521,61.68,39.13
    .turnin -94489 >>Entregue As feridas da traição - |cMC_FRIENDLY_Elegael Patacardo|r
    .goto 2521,61.68,39.13
    .turnin -94490 >>Entregue Missiva rasgada - |cMC_FRIENDLY_Elegael Patacardo|r
    .req pronta=1
step
    >>|cffffd100The Strange Hermit|r
    >>O eremita mora na margem oeste de {area:16625=Windsong Lake}.
    .goto 2521,53.96,38.94
    .accept 93159 >>Aceite The Strange Hermit - |cMC_FRIENDLY_Strange Hermit|r
    .req nivel=8
    .goto 2521,53.96,38.9
    .complete -93159,1 >>Fale com |cMC_FRIENDLY_Strange Hermit|r |cff9a9a9a(fale com Strange Hermit)|r
    .goto 2521,53.96,38.94
    .turnin -93159 >>Entregue The Strange Hermit - |cMC_FRIENDLY_Strange Hermit|r
    .goto 2521,53.96,38.94
    .accept 93160 >>Aceite The Forest's Bounty - |cMC_FRIENDLY_Strange Hermit|r
    .req nivel=8;pre=93159
    .goto 2521,53.96,38.94
    .accept 93172 >>Aceite Free the Hollows - |cMC_FRIENDLY_Strange Hermit|r
    .req nivel=8;pre=93159
step
    .se skill,202,1,Engineering
    .se !knows,1230656
    >>|cffffd100Camping 101: Engineering|r
    >>The Strange Hermit também tem uma Introdução ao acampamento para engenheiros e a recebe de volta quando sua habilidade em Engineering chegar a 20: colete ou produza até lá; o guia continua enquanto isso.
    .goto 2521,53.96,38.94
    .accept 98285 >>Aceite Camping 101: Engineering - |cMC_FRIENDLY_Strange Hermit|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96058+97902+97918+97930+97941+97954+98287;prof=202:1:Engineering
step
    >>|cffffd100{area:16625=Windsong Lake}|r
    >>Os cones de Semente-de-zéfiro crescem ao sul do eremita; os Abantesmas do Vento vagam a leste do lago e também deixam cair as Essências de Abantesma do Vento para Unwelcome Spirits, de Endaria Miranévoa. Os pertences dos refugiados ficam ao longo da margem norte de {area:16625=Windsong Lake}; Resaan Correnimbo está na ponta noroeste dela.
    .goto 2521,55.56,39.25,8,0
    .goto 2521,55.71,40.4,8,0
    .goto 2521,55.92,40.72,8,0
    .goto 2521,56,37.78,8,0
    .goto 2521,56.02,39.97,8,0
    .goto 2521,56.8,37.98,8,0
    .goto 2521,56.92,37.25,8,0
    .goto 2521,57.03,39.33,8,0
    .complete -93160,1 >>Colete |cMC_LOOT_Semente-de-zéfiro|r (Pinha de Semente-de-zéfiro)
    .goto 2521,56.7,35.3
    .complete -93172,1 >>Mate |cMC_ENEMY_Abantesma do Vento|r
    .goto 2521,57.11,33.75,15,0
    .goto 2521,58.5,35.9,31,0
    .goto 2521,58.21,31.75,38,0
    .goto 2521,56.97,29.46,15,0
    .complete -93736,1 >>Colete |cMC_LOOT_Essência de Abantesma do Vento|r (Abantesma do Vento)
    .goto 2521,56.64,29.35,8,0
    .goto 2521,56.68,33.5,8,0
    .goto 2521,56.78,33.96,8,0
    .goto 2521,56.95,29.34,8,0
    .goto 2521,57.18,33.37,8,0
    .goto 2521,57.54,31.93,8,0
    .goto 2521,57.56,31.12,8,0
    .goto 2521,57.93,26.93,8,0
    .complete -94896,1 >>Colete |cMC_LOOT_Pertences Abandonados|r (Pertences Abandonados)
    .goto 2521,57.01,29.44
    .complete -94897,1 >>Colete |cMC_LOOT_Herança de Resaan|r (Resaan Correnimbo)
step
    >>|cffffd100The Strange Hermit|r
    .goto 2521,53.96,38.94
    .turnin -93160 >>Entregue The Forest's Bounty - |cMC_FRIENDLY_Strange Hermit|r
    .goto 2521,53.96,38.94
    .turnin -93172 >>Entregue Free the Hollows - |cMC_FRIENDLY_Strange Hermit|r
step
    .se onquest,98285
    .se complete,98285
    >>|cffffd100Strange Hermit|r
    .goto 2521,53.96,38.9
    .complete -98285 >>Complete Camping 101: Engineering |cff9a9a9a(fale com Strange Hermit)|r
    .req prof=202:1:Engineering
    .goto 2521,53.96,38.94
    .turnin -98285 >>Entregue Camping 101: Engineering - |cMC_FRIENDLY_Strange Hermit|r
    .req prof=202:1:Engineering
step
    >>|cffffd100{area:16629=Shrine of Akir}|r
    >>{area:16629=Shrine of Akir} fica ao norte de {area:16638=Valanaar}. Abra caminho entre os guardas até Hyusaa Brisaveloz, no lado leste.
    .goto 2521,64,52.1,40,0
    .goto 2521,61.9,51.9,40,0
    .goto 2521,62.6,49.4,40,0
    .goto 2521,60.2,50.9,40,0
    .goto 2521,60.4,49.2,40,0
    .complete -92947,1 >>Mate |cMC_ENEMY_Guardião Al'Aketh|r
    .goto 2521,63,50.3,40,0
    .goto 2521,61.7,51.7,40,0
    .goto 2521,62.7,46.8,39,0
    .goto 2521,65,47.9,35,0
    .goto 2521,60.3,49.4,40,0
    .goto 2521,64.3,46,34,0
    .complete -92947,2 >>Mate |cMC_ENEMY_Evoca-espírito Al'Aketh|r
    .goto 2521,62.9,50.3,40,0
    .goto 2521,61.6,51.4,40,0
    .goto 2521,60.4,49.6,40,0
    .complete -92947,3 >>Mate |cMC_ENEMY_Mestre de Espadas Al'Aketh|r
    .goto 2521,63.77,50.51
    .complete -92947,4 >>Fale com |cMC_FRIENDLY_Hyusaa Brisaveloz|r
    .goto 2521,63.74,50.49
    .turnin -92947 >>Entregue Fazendo nossa jogada - |cMC_FRIENDLY_Hyusaa Brisaveloz|r
    .goto 2521,63.74,50.49
    .accept 93958 >>Aceite O sanctum sanctorum - |cMC_FRIENDLY_Hyusaa Brisaveloz|r
    .req nivel=7;pre=92947
    .goto 2521,65.2,50.33
    .turnin -93958 >>Entregue O sanctum sanctorum - |cMC_FRIENDLY_Valennia Tempespunho|r
    .goto 2521,65.2,50.33
    .accept 92646 >>Aceite Confront Lorthuna - |cMC_FRIENDLY_Valennia Tempespunho|r
    .req nivel=7;pre=93958;fechada=93835
step
    >>|cffffd100Portal para {area:16630=Rohashi Spires}|r
    .goto 2521,65.6,50.3,20
step
    >>|cffffd100Confront Lorthuna|r
    >>Pegue o Portal para {area:16630=Rohashi Spires} no santuário até as alturas. Lute para leste ao longo da saliência até os Pacificadores no fim dela, suba a corrente de vento até o terraço superior e diga a Elaadrin Plenovento que você está pronto. Deixe Portal to Valanaar lá em cima em paz até Rohash se retirar; depois ele leva você direto de volta à cidade.
    .goto 2521,74.8,53.4
    .complete -92646 >>Complete Confront Lorthuna
step
    >>|cffffd100The Fate of Zephras|r
    .goto 2521,59.07,79.75
    .turnin -92646 >>Entregue Confront Lorthuna - |cMC_FRIENDLY_Ayessa Cantalva|r
    .goto 2521,59.07,79.75
    .accept 93836 >>Aceite The Fate of Zephras - |cMC_FRIENDLY_Ayessa Cantalva|r
    .req nivel=7;pre=92646
    .goto 2521,58.13,78.29
    .turnin -93736 >>Entregue Unwelcome Spirits - |cMC_FRIENDLY_Endaria Miranévoa|r
step << Warrior
    >>|cffffd100Seena Rompe-céus|r
    >>Seena Rompe-céus fica ao lado de Riaani Ventonegro, logo a noroeste de {area:16638=Valanaar}.
    .goto 2521,59.82,72.85
    .turnin -94003 >>Entregue The Skybreaker Bulwark - |cMC_FRIENDLY_Seena Rompe-céus|r
step
    >>|cffffd100{area:16638=Valanaar}|r
    >>Ayessa Cantalva manda você seguir para Kalimdor. Depois de treinar, embarque no barco celeste no cais da borda sudoeste de {area:16638=Valanaar}: ela voa até o norte de {zone:1412=Mulgore}, onde Alaana Stormwalker espera.
    .goto 2521,66.17,76.51
    .complete -93836,1 >>Fale com |cMC_FRIENDLY_Talaanis Cantonegro|r |cff9a9a9a(fale com Talaanis Cantonegro)|r
    .goto 2521,66.16,76.54
    .turnin -93836 >>Entregue The Fate of Zephras - |cMC_FRIENDLY_Talaanis Cantonegro|r
    .goto 2521,66.16,76.54
    .accept 93090 >>Aceite What Comes Next - |cMC_FRIENDLY_Talaanis Cantonegro|r
    .req nivel=7;pre=93836
    .goto 2521,65.88,74.36
    .turnin -94896 >>Entregue Auxílio aos refugiados - |cMC_FRIENDLY_Ealaane Correnimbo|r
    .goto 2521,65.88,74.36
    .turnin -94897 >>Entregue O destino de um amor - |cMC_FRIENDLY_Ealaane Correnimbo|r
    .goto 2521,63.93,75.06
    .turnin -94491 >>Entregue O destino do esconderijo - |cMC_FRIENDLY_Lotheluum Brisastral|r
step
    >>|cffffd100{area:16638=Valanaar}|r
    .goto 2521,63.93,75.06 << Druid
    .goto 2521,65.91,80.57 << Mage
    .goto 2521,59.82,72.85 << Warrior
    .goto 2521,59.82,72.48 << Rogue
    .goto 2521,59.58,72.6 << Hunter
    .goto 2521,58.23,78.57 << Shaman
    .trainer >>Treine suas magias de classe
    .goto 2521,59.07,79.75
    .turnin -93090 >>Entregue What Comes Next - |cMC_FRIENDLY_Ayessa Cantalva|r
    .goto 2521,59.07,79.75
    .accept 95349 >>Aceite The Earthen Ring - |cMC_FRIENDLY_Ayessa Cantalva|r
    .req nivel=7;pre=93090
step
    >>|cffffd100Saia de {zone:2521=Zephras Isle} rumo a {zone:1412=Mulgore}|r
    .goto 2521,57.9,80.8,20
step
    >>|cffffd100Norte de {zone:1412=Mulgore}|r
    >>Você deixa a ilha de vez. Alaana Stormwalker espera onde o dirigível pousa.
    .goto 1412,33.3,22.47
    .turnin -95349 >>Entregue The Earthen Ring - |cMC_FRIENDLY_Alaana Stormwalker|r
    .goto 1412,33.3,22.47
    .accept 95350 >>Aceite Boas-vindas a Azeroth - |cMC_FRIENDLY_Alaana Stormwalker|r |cff9a9a9a(Alaana Stormwalker: guarde: Thrall em {zone:1454=Orgrimmar}, no início do próximo guia)|r
    .req nivel=7
    .goto 1412,33.34,22.48 << Druid
    .accept 94911 >>Aceite Child of Nature - |cMC_FRIENDLY_Muln Earthfury|r |cff9a9a9a(Muln Earthfury, junto ao pouso: para Turak Runa Totem em {zone:1456=Thunder Bluff})|r << Druid
    .req nivel=10 << Druid
step
    >>|cffffd100Clarice Nourrice|r
    >>Clarice Nourrice fica em {area:2197=Pools of Vision}, a caverna sob {area:1640=Spirit Rise}: desça por dentro, a seta não distingue os andares.
    .xp 12 >>Alcance o nível 12
    .goto 1456,28.13,25.49
    .accept 264 >>Aceite Até que a morte nos separe - |cMC_FRIENDLY_Clarice Nourrice|r
    .req nivel=12
step << Paladin/Priest/Mage
    >>|cffffd100Instrutor de classe|r
    .goto 1456,25.64,20.7 << Paladin/Priest/Mage
    .goto 1456,25.13,20.92 << Paladin/Priest/Mage
    .goto 1456,25.08,14.54 << Paladin/Priest/Mage
    .trainer >>Treine suas magias de classe << Paladin/Priest/Mage
step
    >>|cffffd100Tradições do Penhasco|r
    >>Eylah Solchifre quer incenso tauren: compre as quatro partes de Nida Casco Invernal, a herborista, Nata Andarilho da Aurora, a fornecedora de encantamento, Mahu, o fornecedor de couraria, e Naal Corre com a Névoa, o fornecedor de culinária, depois combine-as em Incenso Preparado.
    .goto 1456,46.55,49.67
    .fp Thunder Bluff,22 >>Aprenda a rota de voo: {area:1638=Thunder Bluff}
    .goto 1456,38.42,55.66
    .accept 97485 >>Aceite Tradições do Penhasco - |cMC_FRIENDLY_Eylah Solchifre|r
    .req nivel=3
    .goto 1456,49.23,40.05
    .collect 278079,1 >>Colete |cMC_LOOT_Pacotão de Plantas|r (1) |cff9a9a9a(Pacotão de Plantas, de Nida Casco Invernal)|r
    .goto 1456,45.48,38.97
    .collect 278080,1 >>Colete |cMC_LOOT_Pacotão de Galhos Secos de Cedro|r (1) |cff9a9a9a(Pacotão de Galhos Secos de Cedro, de Nata Andarilho da Aurora)|r
    .goto 1456,43.7,44.25
    .collect 278081,1 >>Colete |cMC_LOOT_Fio de Tendão|r (1) |cff9a9a9a(Fio de Tendão, de Mahu)|r
    .goto 1456,50.69,51.93
    .collect 278083,1 >>Colete |cMC_LOOT_Pederneira e Lenha Cerimoniais|r (1) |cff9a9a9a(Pederneira e Lenha Cerimoniais, de Naal Corre com a Névoa)|r
step << Druid
    >>|cffffd100Turak Runa Totem|r
    .goto 1456,75.03,28.26
    .turnin -94911 >>Entregue Child of Nature - |cMC_FRIENDLY_Turak Runa Totem|r
    .goto 1456,75.03,28.26
    .accept 94913 >>Aceite Moonglade - |cMC_FRIENDLY_Turak Runa Totem|r
    .req nivel=10;pre=94911
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Treine suas magias de classe
step
    >>|cffffd100{area:1641=Hunter Rise}|r
    >>Use Incenso Preparado no tapete cerimonial e no incensário do penhasco voltado para o sul em {area:1641=Hunter Rise}.
    .goto 1456,53.3,87.9
    .complete -97485,2 >>Use |cMC_LOOT_Incenso Preparado|r
    .use 278078
step
    >>|cffffd100Eylah Solchifre|r
    .goto 1456,38.26,56.29
    .turnin -97485 >>Entregue Tradições do Penhasco - |cMC_FRIENDLY_Eylah Solchifre|r
step << Warrior
    .se money,>=,1000
    .se !skill,160,1,Two-Handed Maces
    >>|cffffd100Ansekhwa|r
    >>Já que está aqui: aprenda {spell:199=Two-Handed Maces} com Ansekhwa (10 pratas); arma de duas mãos é o jeito mais rápido de upar Guerreiro.
    .goto 1456,40.46,62.46
    .trainer >>Treine suas magias de classe
step << Hunter
    .se money,>=,1000
    .se !skill,136,1,Staves
    >>|cffffd100Ansekhwa|r
    >>Já que está aqui: aprenda Cajados com Ansekhwa (10 pratas); a arma corpo a corpo do Caçador vale pelos atributos, e as de duas mãos são as que mais trazem.
    .goto 1456,40.46,62.46
    .trainer >>Treine suas magias de classe
step
    >>|cffffd100Rumo a {zone:1412=Mulgore}|r
    >>Desça pelo elevador oeste de {zone:1456=Thunder Bluff}: a estrada ao pé dele segue para sudeste por {zone:1412=Mulgore} até {zone:1413=Barrens}.
    .goto 1412,37.6,33,20
step
    >>|cffffd100Rumo a {zone:1413=Barrens}|r
    .goto 1413,41.9,58.6,20
step
    >>|cffffd100{area:378=Camp Taurajo}|r
    >>A estrada de {zone:1412=Mulgore} encontra {area:458=Gold Road} em {area:378=Camp Taurajo}: Omusa Chifre Troante, o mestre de mantícoras, fica ao lado de Kirge Chifre Austero, no seu caminho para o norte até a Encruzilhada.
    .goto 1413,44.4,59.13
    .fp Camp Taurajo,77 >>Aprenda a rota de voo: {area:378=Camp Taurajo} - |cMC_FRIENDLY_Omusa Chifre Troante|r
step
    >>|cffffd100{area:380=The Crossroads}|r
    .goto 1413,52.2,31,20
step
    >>|cffffd100{area:380=The Crossroads}|r
    >>Aprenda a rota de voo com Devrak na plataforma da torre. As missões próprias de {area:380=The Crossroads} vêm depois de {zone:1421=Silverpine Forest}, no guia de {zone:1413=Barrens}.
    .goto 1413,51.46,30.31
    .fp Crossroads,25 >>Aprenda a rota de voo: Crossroads - |cMC_FRIENDLY_Devrak|r
step
    >>|cffffd100Rezlak|r
    .goto 1411,46.29,22.92
    .accept 834 >>Aceite Ventos do deserto - |cMC_FRIENDLY_Rezlak|r
    .req nivel=7
    .goto 1411,49.38,22.2,20,0
    .goto 1411,50.17,25.72,40,0
    .goto 1411,48.41,32.93,40,0
    .complete -834,1 >>Colete |cMC_LOOT_Saco de Suprimentos|r (Saco de Suprimentos Roubado)
    .goto 1411,46.29,22.92
    .turnin -834 >>Entregue Ventos do deserto - |cMC_FRIENDLY_Rezlak|r
    .goto 1411,46.29,22.92
    .accept 835 >>Aceite Faça o que eu digo... - |cMC_FRIENDLY_Rezlak|r
    .req nivel=7;pre=834
step
    >>|cffffd100{area:370=Drygulch Ravine}|r
    .goto 1411,52.1,21,37,0
    .goto 1411,52.6,24.2,40,0
    .goto 1411,53.9,22.7,32,0
    .goto 1411,54,25.3,37,0
    .goto 1411,54,27.6,15,0
    .complete -835,1 >>Mate |cMC_ENEMY_Selvagem Sopravento|r
    .goto 1411,51.4,19.6,23,0
    .goto 1411,51.6,22.8,40,0
    .goto 1411,53.7,22,27,0
    .goto 1411,53.2,24,15,0
    .complete -835,2 >>Mate |cMC_ENEMY_Bruxa da Tempestade Sopravento|r
step
    >>|cffffd100Rezlak|r
    .goto 1411,46.29,22.92
    .turnin -835 >>Entregue Faça o que eu digo... - |cMC_FRIENDLY_Rezlak|r
    .goto 1411,46.29,22.92
    .turnin -97281 >>Entregue Uma tempestade se formando - |cMC_FRIENDLY_Rezlak|r
    .req pronta=1
step
    >>|cffffd100Até {zone:1454=Orgrimmar}|r
    .goto 1454,55.6,72.3,20
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/05-stonetalon-mountains
#levels 22-23
#name 22-23 {zone:1440=Ashenvale} & {zone:1421=Silverpine Forest}
#group Magrão Community
#next P:horde/06-hillsbrad-foothills

step << Rogue
    >>|cffffd100Capataz Arruela|r
    >>No caminho para o norte a partir do acampamento de Seereth, mantenha-se a leste da estrada até a torre da Empreendimentos S.A. ao norte de {area:382=Sludge Fen}. Antes de chegar perto de Arruela, use Sinalizador para disparar dois sinalizadores, depois selecione-o e use /saudar: ele ataca quem chega sem sinalizar antes.
    .goto 1413,55.41,5.42
    .turnin -2458 >>Entregue Missão secreta - |cMC_FRIENDLY_Capataz Arruela|r
    >>Missão: possível, mas não provável é para nível 23 ou mais: os zangões da torre são 25 e Gallywix é um elite 23. Faça quando puder, com um grupo, a partir dos Venenos do guia de classe (Horda).
step
    >>|cffffd100Kadrak|r
    >>Do acampamento de Seereth, siga para nordeste por {zone:1413=Barrens} até a estrada ao norte da Encruzilhada; Ladinos vindos da torre de Arruela seguem para oeste até ela. Kadrak fica na torre de vigia de {area:1703=Mor'shan Rampart}, onde a estrada entra em {zone:1440=Ashenvale}.
    .goto 1413,48.07,5.41
    .turnin -6541 >>Entregue Apresente-se a Kadrak - |cMC_FRIENDLY_Kadrak|r
step
    >>|cffffd100Rumo a {zone:1440=Ashenvale}|r
    .goto 1440,71.1,68.1,20
step
    >>|cffffd100{area:431=Splintertree Post}|r
    >>{area:431=Splintertree Post} fica logo ao norte, subindo a estrada. Vindo do sul, o mestre de voo e o quadro de caça do Senani Coração Trovejante em {area:428=Night Run} vêm primeiro, depois os vendedores. Koray'bin, no acampamento madeireiro, oferece Vanguardeiros do Vale Gris: deixe para a próxima visita a {zone:1440=Ashenvale}, no 26.
    .goto 1440,73.12,61.51
    .fp Splintertree Post,61 >>Aprenda a rota de voo: {area:431=Splintertree Post}
    .goto 1440,73.69,61.3
    .turnin -6382 >>Entregue A caçada do Vale Gris - |cMC_FRIENDLY_Senani Coração Trovejante|r
    .goto 1440,73.69,61.3
    .turnin -6383 >>Entregue A Caçada do Vale Gris - |cMC_FRIENDLY_Senani Coração Trovejante|r
    >>Os alvos de caça de Senani Coração Trovejante, Ursangous e Shadumbra, são para a próxima visita a {zone:1440=Ashenvale}, no nível 26; Garraguda (31) só a partir do nível 30.
    .goto 1440,73.45,60.36
    .vendor >>Venda o lixo
step
    .se onquest,6503
    >>|cffffd100Vanguardeiros do Vale Gris|r
    >>Vanguardeiros do Vale Gris (23-24), elfos noturnos, rondam a mata ao sul e a sudeste do acampamento de lenhadores; eles ficam furtivos, então fique atento.
    .goto 1440,72.5,69.5
    .complete -6503,1 >>Mate |cMC_ENEMY_Vanguardeiro do Vale Gris|r
step
    .se onquest,6503
    >>|cffffd100Acampamento de Lenhadores Brado Guerreiro|r
    >>De volta a Koray'bin no acampamento madeireiro, na estrada para o norte, rumo ao Posto Machadada.
    .goto 1440,71.07,68.17
    .turnin -6503 >>Entregue Vanguardeiros do Vale Gris - |cMC_FRIENDLY_Koray'bin|r
step
    >>|cffffd100Va'xug Firefure|r
    >>No caminho para oeste, Va'xug Firefure está preso numa ravina ao sul da estrada principal, a sudeste de {area:415=Astranaar}. Cervos Galhassombra e Ursos do Vale Gris andam pela mata em toda a volta.
    .goto 1440,40.4,61.5
    .accept 98251 >>Aceite Não volto nunca mais - |cMC_FRIENDLY_Va'xug Firefure|r
    .req nivel=18
    .goto 1440,40.1,63.3,40,0
    .goto 1440,37.9,61.1,40,0
    .goto 1440,38.4,67.1,40,0
    .goto 1440,37.19,71.5,23,0
    .goto 1440,40.6,72.9,40,0
    .goto 1440,42.9,68.5,40,0
    .goto 1440,42.3,59.7,40,0
    .goto 1440,47.2,52.9,40,0
    .complete -98251,1 >>Mate |cMC_ENEMY_Cervo Galhassombra|r
    .goto 1440,38.6,62.5,40,0
    .goto 1440,39.6,65.2,40,0
    .goto 1440,40.7,66.7,40,0
    .goto 1440,42.1,64.5,40,0
    .goto 1440,42.2,61.9,40,0
    .goto 1440,45,58,40,0
    .goto 1440,48.5,64.2,40,0
    .goto 1440,41.5,70.3,40,0
    .complete -98251,2 >>Mate |cMC_ENEMY_Urso do Vale Gris|r
    .goto 1440,40.37,61.43
    .turnin -98251 >>Entregue Não volto nunca mais - |cMC_FRIENDLY_Va'xug Firefure|r
    .goto 1440,40.37,61.43
    .accept 98252 >>Aceite A Void Path - |cMC_FRIENDLY_Va'xug Firefure|r
    .req nivel=18;pre=98251
step
    >>|cffffd100A Void Path|r
    >>Conduza o Eye of Kilrogg de Va'xug Firefure para fora da ravina até a estrada principal em até quatro minutos; se a canalização quebrar, peça a Va'xug Firefure de novo.
    .goto 1440,38.2,58.1
    .complete -98252 >>Complete A Void Path
    .goto 1440,38.2,58.1
    .turnin -98252 >>Entregue A Void Path - |cMC_FRIENDLY_Eye of Kilrogg|r
    .req pronta=1
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>Siga para oeste pela estrada principal por {zone:1440=Ashenvale}, passando por {area:415=Astranaar} (Aliança: fique na estrada), até a costa. {area:2897=Zoram'gar Outpost} fica em {area:414=Zoram Strand}, no noroeste: Marukai e Muglash ficam em volta, e o Mensageiro do Brado Guerreiro junto ao mestre de voo. As outras missões de lá, incluindo a de Pelocardo, ficam para a próxima visita, no nível 26.
    .goto 1440,12.14,33.8
    .fp Zoram'gar Outpost,58 >>Aprenda a rota de voo: {area:2897=Zoram'gar Outpost}
    .goto 1440,11.65,34.95
    .accept 6442 >>Aceite Nagas na Praia de Zoram - |cMC_FRIENDLY_Marukai|r
    .req nivel=14
    .goto 1440,11.98,34.6
    .accept 6641 >>Aceite Vorsha, a Açoitadora - |cMC_FRIENDLY_Muglash|r |cff9a9a9a(Muglash: pegue por último, a escolta dele começa na hora)|r
    .req nivel=20
step
    >>|cffffd100Vorsha, a Açoitadora|r
    >>Muglash caminha para o norte pela praia até um braseiro naga. Apague o braseiro e depois proteja-o durante as ondas de nagas até Vorsha, a Açoitadora morrer; as nagas Cauda-de-ira soltam as cabeças que Marukai quer.
    .complete -6641 >>Complete Vorsha, a Açoitadora
step
    >>|cffffd100Cabeças de naga|r
    >>Toda naga Iracauda ao longo da praia ao norte do posto deixa cair cabeças.
    .goto 1440,8.9,29.5,40,0
    .goto 1440,11,28.9,40,0
    .goto 1440,11.3,26.7,40,0
    .goto 1440,11,25,40,0
    .goto 1440,11.8,24.3,40,0
    .goto 1440,9.7,25.3,40,0
    .goto 1440,12.8,28.8,40,0
    .goto 1440,13.7,30.9,40,0
    .complete -6442,1 >>Colete |cMC_LOOT_Cabeça de Iracauda|r (Caudavalha Iracauda, Bruxa do Mar Iracauda, Sacerdotisa Iracauda)
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>De volta ao posto avançado.
    .goto 1440,12.12,34.23
    .turnin -6641 >>Entregue Vorsha, a Açoitadora - |cMC_FRIENDLY_Mensageiro do Brado Guerreiro|r
    .goto 1440,11.65,34.95
    .turnin -6442 >>Entregue Nagas na Praia de Zoram - |cMC_FRIENDLY_Marukai|r
step
    .se onquest,1063
    .se taxi,22
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    >>Primeiro A Bruxa Anciã: voe para {area:1638=Thunder Bluff} pelo mestre de voo de {area:2897=Zoram'gar Outpost}. Magatha Temível Totem e Boticário Zaqueu enviam você ao Boticário Lindolfo em {area:272=Tarren Mill}, a base do próximo guia, e a rota de voo de {area:1638=Thunder Bluff} leva você até {zone:1454=Orgrimmar}.
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock
    .se onquest,1063
    .se !taxi,22
    >>|cffffd100Voe para {area:378=Camp Taurajo}|r
    >>Primeiro A Bruxa Anciã: voe para {area:378=Camp Taurajo} pelo mestre de voo de {area:2897=Zoram'gar Outpost} e siga a pé até {zone:1456=Thunder Bluff}. Magatha Temível Totem e Boticário Zaqueu enviam você ao Boticário Lindolfo em {area:272=Tarren Mill}, a base do próximo guia, e a rota de voo de {zone:1456=Thunder Bluff} leva você até {zone:1454=Orgrimmar}.
    .fly Camp Taurajo,378 >>Voe para {area:378=Camp Taurajo}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock
    .se onquest,1063
    .se !taxi,22
    >>|cffffd100Para {zone:1456=Thunder Bluff}|r
    >>De {area:378=Camp Taurajo}, siga a estrada para o oeste pelo portão até {zone:1412=Mulgore}, depois para o norte passando por {area:222=Bloodhoof Village} até {zone:1456=Thunder Bluff}; um elevador ao pé dos penhascos leva você para cima.
    .goto 1456,47,49.8,20
step
    .se onquest,1063+1064+1065
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Tal, o mestre de mantícoras, fica no platô central: pegue a rota de voo dele se ainda não tiver. Magatha Temível Totem fica em {area:1639=Elder Rise}, a leste; Boticário Zaqueu em {area:2197=Pools of Vision}, as cavernas sob {area:1640=Spirit Rise}, a oeste.
    .goto 1456,46.99,49.66
    .fp Thunder Bluff,22 >>Aprenda a rota de voo: {area:1638=Thunder Bluff} - |cMC_FRIENDLY_Tal|r
    .goto 1456,69.7,31.1
    .turnin -1063 >>Entregue A Bruxa Anciã - |cMC_FRIENDLY_Magatha Temível Totem|r
    .goto 1456,69.7,31.1
    .accept 1064 >>Aceite Ajuda Renegada - |cMC_FRIENDLY_Magatha Temível Totem|r
    .req nivel=13;pre=1063
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Treine suas magias de classe |cff9a9a9a(Turak Runa Totem, {area:1639=Elder Rise})|r << Druid
    .goto 1456,23.1,20.97
    .turnin -1064 >>Entregue Ajuda Renegada - |cMC_FRIENDLY_Boticário Zaqueu|r
    .goto 1456,23.1,20.97
    .accept 1065 >>Aceite A jornada para Serraria Tarren - |cMC_FRIENDLY_Boticário Zaqueu|r |cff9a9a9a(Boticário Zaqueu: o bilhete é para o Boticário Lindolfo em {area:272=Tarren Mill}, no próximo guia)|r
    .req nivel=13;pre=1064
step
    .se turnedin,1063
    .se available,1064,13,1063,,
    >>|cffffd100Magatha Temível Totem|r
    >>A tarefa de A Bruxa Anciã já está com Magatha Temível Totem: pegue Ajuda Renegada com ela em {area:1639=Elder Rise}, para Boticário Zaqueu em {area:2197=Pools of Vision}, embaixo de {area:1640=Spirit Rise}.
    .goto 1456,69.7,31.1
    .accept 1064 >>Aceite Ajuda Renegada - |cMC_FRIENDLY_Magatha Temível Totem|r |cff9a9a9a(Magatha Temível Totem, {area:1639=Elder Rise})|r
    .req nivel=13;pre=1063
    .goto 1456,23.1,20.97
    .turnin -1064 >>Entregue Ajuda Renegada - |cMC_FRIENDLY_Boticário Zaqueu|r
    .goto 1456,23.1,20.97
    .accept 1065 >>Aceite A jornada para Serraria Tarren - |cMC_FRIENDLY_Boticário Zaqueu|r |cff9a9a9a(Boticário Zaqueu: o bilhete é para o Boticário Lindolfo em {area:272=Tarren Mill}, no próximo guia)|r
    .req nivel=13;pre=1064
step
    .se turnedin,1064
    .se available,1065,13,1064,,
    >>|cffffd100Boticário Zaqueu|r
    >>Ajuda Renegada já está com Boticário Zaqueu: pegue o bilhete dela para {area:272=Tarren Mill} em {area:2197=Pools of Vision}, embaixo de {area:1640=Spirit Rise}.
    .goto 1456,23.1,20.97
    .accept 1065 >>Aceite A jornada para Serraria Tarren - |cMC_FRIENDLY_Boticário Zaqueu|r |cff9a9a9a(Boticário Zaqueu: o bilhete é para o Boticário Lindolfo em {area:272=Tarren Mill}, no próximo guia)|r
    .req nivel=13;pre=1064
step
    .se onquest,1065
    >>|cffffd100Voe para {area:1637=Orgrimmar}|r
    >>Suba de volta até Tal no platô central e voe para {area:1637=Orgrimmar}.
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step
    .se !onquest,1063+1064+1065
    >>|cffffd100Voe para {area:1637=Orgrimmar}|r
    >>Voe para {area:1637=Orgrimmar} pelo mestre de voo de {area:2897=Zoram'gar Outpost}.
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step << Druid
    .se !onquest,1065
    >>|cffffd100Instrutor de druida|r
    .goto 1412,33.39,22.17 << Druid
    .trainer >>Treine suas magias de classe |cff9a9a9a(Sheal Runa Totem em {zone:1412=Mulgore}; {zone:1454=Orgrimmar} não tem instrutor de druida)|r << Druid
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,42.77,51.38 << Rogue
    .goto 1454,35.49,87.79 << Priest
    .goto 1454,38.3,85.65 << Mage
    .goto 1454,47.91,46.15 << Warlock
    .goto 1454,66.25,18.6 << Hunter
    .goto 1454,79.6,31.34 << Warrior
    .trainer >>Treine suas magias de classe
step << Warlock
    >>|cffffd100A vinculação|r
    >>Gan'rul Olho de Sangue fica em Cleft of Shadow. Use Pingente de Dogran no círculo de invocação ali e derrote a súcubo para vinculá-la.
    .goto 1454,48.29,45.5
    .turnin -1512 >>Entregue Presente do amor - |cMC_FRIENDLY_Gan'rul Olho de Sangue|r
    .goto 1454,48.25,45.34
    .accept 1513 >>Aceite A vinculação - |cMC_FRIENDLY_Gan'rul Olho de Sangue|r
    .req nivel=20;pre=1512;fechada=1472
    .goto 1454,49.43,50.04
    .complete -1513,1 >>Mate |cMC_ENEMY_Súcubo Evocado|r
    .goto 1454,48.22,45.87
    .turnin -1513 >>Entregue A vinculação - |cMC_FRIENDLY_Gan'rul Olho de Sangue|r
step << Rogue
    .se complete,2478
    >>|cffffd100Shenthul|r
    >>Se você fez Missão: possível, mas não provável em grupo, Shenthul, em Cleft of Shadow, recebe a entrega agora.
    .goto 1454,43.02,53.32
    .turnin -2478 >>Entregue Missão: possível, mas não provável - |cMC_FRIENDLY_Shenthul|r
    .goto 1454,43.02,53.32
    .accept 2479 >>Aceite A ajuda de Hinoto - |cMC_FRIENDLY_Shenthul|r |cff9a9a9a(Serguei Hinoto, em {area:272=Tarren Mill}, ensina Venenos: guarde-a)|r
    .req nivel=20;pre=2478
step
    >>|cffffd100Zepelim para {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step << Paladin
    >>|cffffd100{area:159=Brill}|r
    >>Shária Calmafonte treina Paladinos em {area:159=Brill}, a uma curta caminhada para o norte pela estrada a partir das torres de zepelim. Volte pela mesma estrada para Pinhaprata.
    .goto 1420,30.99,66.33 << Paladin
    .trainer >>Treine suas magias de classe
step << Tauren Druid/Skyborne Druid
    .se onquest,30
    >>|cffffd100Strange Lockbox|r
    >>Das torres do zepelim, corra para o sul, entrando em Pinhaprata, e a oeste, passando por {area:240=Dead Field}, até a costa: Strange Lockbox fica no fundo de águas muito profundas ali, ao lado de uma fissura de ar onde você consegue respirar. Fique de olho no fôlego na descida. Ele guarda a Meio-pingente da Resistência Aquática para a Missão do leão marinho. Depois siga para {area:228=The Sepulcher}.
    .goto 1421,29.53,29.4
    .collect 15882,1 >>Colete |cMC_LOOT_Meio-pingente da Resistência Aquática|r (1) |cff9a9a9a(Meio-pingente da Resistência Aquática, do Strange Lockbox)|r
step
    >>|cffffd100{area:228=The Sepulcher}|r
    >>Desça a estrada por Pinhaprata até {area:228=The Sepulcher}: das torres dos zepelins, para o sul por Tirisfal; de Strange Lockbox, para sudeste, da costa até a estrada. Sacerdote Sombrio Allister e Boticário Renferrel ficam na entrada da cripta.
    .goto 1421,42.77,40.88
    .accept 493 >>Aceite Jornada ao Contraforte de Eira dos Montes - |cMC_FRIENDLY_Boticário Renferrel|r |cff9a9a9a(Boticário Renferrel: Lydon em {area:272=Tarren Mill}, no próximo guia)|r
    .req nivel=19
    .goto 1421,43.89,41
    .accept 95981 >>Aceite De olho nas estradas - |cMC_FRIENDLY_Sacerdote Sombrio Allister|r
    .req nivel=10;pre=482
    .goto 1421,43.89,41
    .accept 516 >>Aceite Cilada de Beren - |cMC_FRIENDLY_Sacerdote Sombrio Allister|r |cff9a9a9a(Sacerdote Sombrio Allister: Cilada de Beren, a sudeste de {area:233=Ambermill})|r
    .req nivel=16
    .goto 1421,43.89,41
    .accept 479 >>Aceite Investigações de Lenhâmbar - |cMC_FRIENDLY_Sacerdote Sombrio Allister|r |cff9a9a9a(Sacerdote Sombrio Allister: os pingentes de {area:233=Ambermill}, nas mesmas estradas)|r
    .req nivel=10;pre=482
step << Undead
    .se onquest,6324
    >>|cffffd100Necroguarda Rodrigo|r
    >>Necroguarda Rodrigo fica logo a oeste da entrada da cripta: entregue a ele Caixote do Antônio, de {zone:1458=Undercity}.
    .goto 1421,43.37,41.54
    .turnin -6324 >>Entregue Fale novamente com Rodrigo - |cMC_FRIENDLY_Necroguarda Rodrigo|r
step
    >>|cffffd100Cilada de Beren|r
    >>Os mortos-vivos Corvinalle assombram as ruínas de Cilada de Beren, a leste da estrada, no sudeste da floresta; um Guardião Corvinalle deixa cair o Bilhetinho que leva a Offering Stone. Um espírito elite (20) costuma ficar ao lado de Offering Stone: afaste os Corvinalle da pedra antes de lutar com eles.
    .accept 95884 >>Aceite The Offering Stone |cff9a9a9a(Bilhetinho, de um Guardião Corvinalle)|r
    .req nivel=20;item=271343
    .goto 1421,58.1,69.8
    .turnin -95884 >>Entregue The Offering Stone - |cMC_FRIENDLY_Offering Stone|r
    .goto 1421,57.96,69.78
    .accept 95883 >>Aceite The Tortured Soul - |cMC_FRIENDLY_Offering Stone|r |cff9a9a9a(Offering Stone oferece The Tortured Soul depois que o Bilhetinho é colocado; no subterrâneo)|r
    .req nivel=20;pre=95884
    .goto 1421,58.1,69.9
    .complete -95883,1 >>Colete |cMC_LOOT_Alma Torturada|r (Mourejante Corvinalle, Guardião Corvinalle) |cff9a9a9a(Alma Torturada, das Almas Torturadas no meio das ruínas; no subterrâneo)|r
    .goto 1421,57.96,69.78
    .turnin -95883 >>Entregue The Tortured Soul - |cMC_FRIENDLY_Offering Stone|r
step
    >>|cffffd100The Offering of Blood|r
    >>A missão dá a você um Alma Torturada: use-o ao lado de Offering Stone para oferecer seu sangue, depois mate o espírito elite que responder. The Tortured Soul é elite: é recomendado formar grupo.
    .goto 1421,57.96,69.78
    .turnin -95885 >>Entregue The Offering of Blood - |cMC_FRIENDLY_Offering Stone|r
    .req pronta=1
step
    >>|cffffd100Rumo a {area:287=Hillsbrad}|r
    .goto 1424,20.8,47.4,20
step
    >>|cffffd100{area:285=Southpoint Tower}|r
    >>De volta à estrada para o sul. Onde ela vira para leste rumo a {area:287=Hillsbrad}, Sicário Açoute espera em {area:285=Southpoint Tower}.
    .goto 1424,20.71,47.32
    .accept 494 >>Aceite Hora de atacar - |cMC_FRIENDLY_Sicário Açoute|r |cff9a9a9a(Sicário Açoute: Darthalia em {area:272=Tarren Mill})|r
    .req nivel=19
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/06-hillsbrad-foothills
#levels 23-25
#name 23-25 {zone:1424=Hillsbrad Foothills}
#group Magrão Community
#next P:horde/04-the-barrens

step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>{area:272=Tarren Mill} é sua base neste guia: você volta aqui entre cada volta. Todos ficam em volta da praça da cidade.
    .goto 1424,60.1,18.54
    .fp Tarren Mill,13 >>Aprenda a rota de voo: {area:272=Tarren Mill} - |cMC_FRIENDLY_Clarissa|r
    .goto 1424,61.41,19.09
    .accept 501 >>Aceite Elixir da dor - |cMC_FRIENDLY_Boticário Lindolfo|r
    .req nivel=21
    .goto 1424,61.41,19.09
    .accept 496 >>Aceite Elixir do sofrimento - |cMC_FRIENDLY_Boticário Lindolfo|r
    .req nivel=19
    .goto 1424,61.41,19.09
    .turnin -493 >>Entregue Jornada ao Contraforte de Eira dos Montes - |cMC_FRIENDLY_Boticário Lindolfo|r
    .goto 1424,61.41,19.09
    .turnin -1065 >>Entregue A jornada para Serraria Tarren - |cMC_FRIENDLY_Boticário Lindolfo|r
    .goto 1424,61.41,19.09
    .accept 1066 >>Aceite Sangue dos Inocentes - |cMC_FRIENDLY_Boticário Lindolfo|r |cff9a9a9a(Boticário Lindolfo: os frascos vêm dos Magos das Sombras da Camarilha no caminho para Forte do Desterro)|r
    .req nivel=13;pre=1065
    .goto 1424,62.12,20.32
    .turnin -494 >>Entregue Hora de atacar - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 527 >>Aceite A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .req nivel=19
    .goto 1424,62.49,20.6
    .accept 549 >>Aceite PROCURA-SE: integrantes da Camarilha
    .req nivel=17
    .goto 1424,63.07,20.63
    .accept 498 >>Aceite O resgate - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, lá dentro)|r
    .req nivel=17
    .goto 1424,62.63,19.09
    .home 272 >>Defina sua Pedra de Regresso: {area:272=Tarren Mill}
step << Rogue
    >>|cffffd100Serguei Hinoto|r
    >>Depois de entregar Missão: possível, mas não provável a Shenthul, leve A ajuda de Hinoto a Serguei Hinoto, em {area:272=Tarren Mill}. Fique ao lado dele até o objetivo da poção terminar e entregue a continuação para aprender Venenos. Termine mesmo que o veneno de Zanzil já tenha saído; só tirar a penalidade não ensina a perícia.
    .goto 1424,61.47,19.15
    .turnin -2479 >>Entregue A ajuda de Hinoto - |cMC_FRIENDLY_Serguei Hinoto|r
    .goto 1424,61.47,19.15
    .turnin -2480 >>Entregue A ajuda de Hinoto - |cMC_FRIENDLY_Serguei Hinoto|r
    .req pronta=1
    >>Cadeia dos venenos pela metade? Retome a etapa em que parou no guia de classe Venenos (Horda); missões já concluídas não precisam ser refeitas. Junte um grupo para o Gallywix, termine a continuação do Hinoto e depois volte para este guia de evolução.
step
    >>|cffffd100Ursos, rastejantes e leões|r
    >>A oeste da Serraria Tarren, Ursos Cinzentos, Rastejantes do Musgo da Floresta e Leões da Montanha Esfomeados vagam pelas colinas no caminho até as fazendas. Os rastejantes raramente derrubam Pus de Rastejante; você só precisa de um.
    .goto 1424,54.3,39.6,40,0
    .goto 1424,54.78,42.53,40,0
    .goto 1424,50.2,36.1,40,0
    .goto 1424,53.4,46.8,40,0
    .goto 1424,52.1,31.9,40,0
    .goto 1424,49.2,44.7,40,0
    .goto 1424,60,35.1,40,0
    .goto 1424,57.9,29.1,40,0
    .complete -496,1 >>Colete |cMC_LOOT_Língua de Urso Cinzento|r (Urso Cinzento Feroz, Urso Cinzento)
    .goto 1424,59.9,36.2,40,0
    .goto 1424,62.9,38.5,40,0
    .goto 1424,63.1,31.7,40,0
    .goto 1424,65.57,26.83,30,0
    .goto 1424,57.3,29.5,40,0
    .goto 1424,60.44,14.78,22,0
    .goto 1424,63.26,13.46,22,0
    .goto 1424,68.3,10.5,40,0
    .complete -496,2 >>Colete |cMC_LOOT_Pus de Rastejante|r (Rastejante do Musgo da Floresta, Rastejante do Musgo Gigante)
step
    >>|cffffd100{area:286=Hillsbrad Fields}|r
    >>As fazendas a leste da cidade de {area:287=Hillsbrad}. Fazendeiro Raí trabalha no campo perto da casa da fazenda ao norte, Fazendeiro Pegaz no que fica mais a sudeste; Lavradores e Fazendeiros estão por toda parte. Fazendeira Kalaba cuida do campo ao sul das fazendas. Cuidado: Guardas do Kirin Tor (55) ficam ao norte das fazendas, na estrada que sobe para Alterac: fique nos campos.
    .goto 1424,35.3,41,40,0
    .goto 1424,35,38,15,0
    .goto 1424,34.9,45.9,38,0
    .goto 1424,33,35.2,40,0
    .goto 1424,30.9,37.6,40,0
    .complete -527,1 >>Mate |cMC_ENEMY_Fazendeiro de Eira dos Montes|r
    .goto 1424,35.1,40.7,40,0
    .goto 1424,35.2,38,15,0
    .goto 1424,32.5,35.6,28,0
    .goto 1424,30.7,37.7,40,0
    .complete -527,2 >>Mate |cMC_ENEMY_Lavrador de Eira dos Montes|r
    .goto 1424,33.22,34.76
    .complete -527,3 >>Mate |cMC_ENEMY_Fazendeiro Raí|r
    .goto 1424,35.2,38
    .complete -527,4 >>Mate |cMC_ENEMY_Fazendeiro Pegaz|r
step
    >>|cffffd100Sangue de Leão da Montanha|r
    >>Cuidado: quando um leão é atacado, os leões por perto vêm ajudar, e os ursos negros que dividem esses campos também podem entrar na briga.
    .goto 1424,54.3,39.6,40,0
    .goto 1424,53.2,36.3,40,0
    .goto 1424,54.9,43.4,40,0
    .goto 1424,51.2,42.5,40,0
    .goto 1424,58.3,41,40,0
    .goto 1424,53.7,31.9,40,0
    .goto 1424,49.8,35,40,0
    .goto 1424,52.9,48.9,40,0
    .complete -501,1 >>Colete |cMC_LOOT_Sangue de Leão da Montanha|r (Leão da Montanha Esfomeado)
step
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.12,20.32
    .turnin -527 >>Entregue A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 528 >>Aceite A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .req nivel=19;pre=527
    .goto 1424,61.41,19.09
    .turnin -501 >>Entregue Elixir da dor - |cMC_FRIENDLY_Boticário Lindolfo|r
    .goto 1424,61.41,19.09
    .accept 502 >>Aceite Elixir da dor - |cMC_FRIENDLY_Boticário Lindolfo|r
    .req nivel=21;pre=501
    .goto 1424,61.41,19.09
    .turnin -496 >>Entregue Elixir do sofrimento - |cMC_FRIENDLY_Boticário Lindolfo|r
    .goto 1424,61.41,19.09
    .accept 499 >>Aceite Elixir do Sofrimento - |cMC_FRIENDLY_Boticário Lindolfo|r
    .req nivel=19;pre=496
    .goto 1424,61.43,19.24
    .turnin -499 >>Entregue Elixir do Sofrimento - |cMC_FRIENDLY_Umpi|r
step
    >>|cffffd100Fido|r
    >>Fido é o cachorro de Fazendeiro Raí, na casa da fazenda ao norte, em {area:286=Hillsbrad Fields}.
    .goto 1424,33.04,36.08
    .turnin -502 >>Entregue Elixir da dor - |cMC_FRIENDLY_Fido|r
step
    >>|cffffd100{area:286=Hillsbrad Fields}: vá matando estes pelo caminho|r
    .goto 1424,30.2,41.7,40,0
    .goto 1424,35,46,40,0
    .complete -528,1 >>Mate |cMC_ENEMY_Camponês de Eira dos Montes|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.12,20.32
    .turnin -528 >>Entregue A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
step
    >>|cffffd100{area:275=Durnholde Keep}: vá matando estes pelo caminho|r
    >>Drull e Tog'thar estão acorrentados nas construções do pátio de {area:275=Durnholde Keep}. Os cadeados precisam de chaves: Carcereiro Elton carrega a Chave de Ouro Desluzido e Carcereiro Mairo, a Chave de Ouro Lustroso, ambos na fortaleza. Mate-os e depois abra os dois cadeados. De {area:272=Tarren Mill}, siga para sudeste pelas colinas rumo a {area:275=Durnholde Keep}.
    .goto 1424,65.9,47.3,40,0
    .goto 1424,67.1,50.9,40,0
    .goto 1424,75.3,41.5,40,0
    .goto 1424,78.2,43,40,0
    .goto 1424,80.7,45.8,40,0
    .goto 1424,82.2,42.4,40,0
    .complete -549,1 >>Mate |cMC_ENEMY_Ladino da Camarilha|r
    .goto 1424,66.9,48,40,0
    .goto 1424,77.1,45.1,40,0
    .goto 1424,79.9,45.3,40,0
    .goto 1424,79.5,40.4,40,0
    .goto 1424,82.3,41.4,40,0
    .goto 1424,76.1,40.5,40,0
    .complete -549,2 >>Mate |cMC_ENEMY_Vigia da Camarilha|r |cff9a9a9a(Vigia da Camarilha anda por aqui: procure dentro do círculo no mapa)|r
    .goto 1424,75.29,41.73,8,0
    .goto 1424,79.6,41.83,8,0
    .collect 3467,1 >>Colete |cMC_LOOT_Chave de Ouro Desluzido|r (1) |cff9a9a9a(Chave de Ouro Desluzido, de Carcereiro Elton)|r
    .goto 1424,78,40.16
    .collect 3499,1 >>Colete |cMC_LOOT_Chave de Ouro Lustroso|r (1) |cff9a9a9a(Chave de Ouro Lustroso, de Carcereiro Mairo)|r
    .goto 1424,75.33,41.5
    .complete -498,1 >>Interaja com |cMC_PICK_Bola e corrente presas|r |cff9a9a9a(Bola e corrente de Drull)|r
    .goto 1424,79.79,39.65
    .complete -498,2 >>Interaja com |cMC_PICK_Bola e Corrente Trancada|r |cff9a9a9a(Bola e corrente de Tog'thar)|r
    .goto 1424,78.9,40.1,40,0
    .goto 1424,75.9,41.5,40,0
    .goto 1424,80.6,44.3,40,0
    .goto 1424,80.3,46.9,40,0
    .goto 1424,82.7,40.1,40,0
    .goto 1424,66.02,47.75,40,0
    .complete -1066,1 >>Colete |cMC_LOOT_Ampola de Sangue Inocente|r (Mago das Sombras da Camarilha) |cff9a9a9a(Ampola de Sangue Inocente, dos Magos das Sombras da Camarilha)|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,63.35,20.75
    .turnin -498 >>Entregue O resgate - |cMC_FRIENDLY_Krusk|r
    .goto 1424,62.36,20.52
    .turnin -549 >>Entregue PROCURA-SE: integrantes da Camarilha - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .goto 1424,61.41,19.09
    .turnin -1066 >>Entregue Sangue dos Inocentes - |cMC_FRIENDLY_Boticário Lindolfo|r
    .goto 1424,61.41,19.09
    .accept 1067 >>Aceite Volte ao Penhasco do Trovão - |cMC_FRIENDLY_Boticário Lindolfo|r |cff9a9a9a(Boticário Lindolfo: a toxina dele é para Boticário Zaqueu, na parada de {zone:1456=Thunder Bluff} do guia de {zone:1413=Barrens} e Garraprata)|r
    .req nivel=13;pre=1066
step
    >>|cffffd100{area:228=The Sepulcher}|r
    >>De {area:272=Tarren Mill}, voe para {area:228=The Sepulcher}: Sacerdote Sombrio Allister fica na entrada da cripta.
    .fly The Sepulcher,228 >>Voe para {area:228=The Sepulcher}
step
    .se complete,95981
    >>|cffffd100Sacerdote Sombrio Allister|r
    .goto 1421,43.89,41
    .turnin -95981 >>Entregue De olho nas estradas - |cMC_FRIENDLY_Sacerdote Sombrio Allister|r
step
    .se complete,479
    >>|cffffd100Sacerdote Sombrio Allister|r
    .goto 1421,43.89,41
    .turnin -479 >>Entregue Investigações de Lenhâmbar - |cMC_FRIENDLY_Sacerdote Sombrio Allister|r
step
    .se complete,516
    >>|cffffd100Sacerdote Sombrio Allister|r
    .goto 1421,43.89,41
    .turnin -516 >>Entregue Cilada de Beren - |cMC_FRIENDLY_Sacerdote Sombrio Allister|r
step
    >>|cffffd100Voe para a {area:1497=Undercity}|r
    >>Siga voando com Carlos Razok, o tratador de morcegos logo a leste da cripta, até a {area:1497=Undercity}.
    .fly Undercity,1497 >>Voe para {area:1497=Undercity}
step << Undead Priest
    >>|cffffd100Aelthalyste|r
    >>Aelthalyste fica no War Quarter.
    .goto 1458,49.08,18.34 << Undead
    .turnin -5646 >>Entregue Peste Devoradora - |cMC_FRIENDLY_Aelthalyste|r << Undead
step
    >>|cffffd100The Undercity|r
    >>Treine e reabasteça em {zone:1458=Undercity} antes do zepelim.
    .goto 1458,49.03,18.27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,48.26,15.51 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,83.91,72.08 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,58.64,32.08
    .vendor >>Venda o lixo
step << Warrior
    .se money,>=,1000
    .se !skill,55,1,Two-Handed Swords
    >>|cffffd100Arquibaldo|r
    >>Já que está aqui: aprenda {spell:202=Two-Handed Swords} com Arquibaldo (War Quarter, 10 pratas); arma de duas mãos é o jeito mais rápido de upar Guerreiro.
    .goto 1458,57.1,32.26
    .trainer >>Treine suas magias de classe
step << Warrior
    .se level,>=,20
    .se money,>=,10000
    .se !skill,229,1,Polearms
    >>|cffffd100Arquibaldo|r
    >>Já que está aqui: aprenda Armas de Haste com Arquibaldo (War Quarter, 1 ouro); arma de duas mãos é o jeito mais rápido de upar Guerreiro.
    .goto 1458,57.1,32.26
    .trainer >>Treine suas magias de classe
step << Paladin
    .se money,>=,1000
    .se !skill,55,1,Two-Handed Swords
    >>|cffffd100Arquibaldo|r
    >>Já que está aqui: aprenda {spell:202=Two-Handed Swords} com Arquibaldo (War Quarter, 10 pratas); arma de duas mãos é o jeito mais rápido de upar Paladino.
    .goto 1458,57.1,32.26
    .trainer >>Treine suas magias de classe
step << Hunter
    .se level,>=,20
    .se money,>=,10000
    .se !skill,229,1,Polearms
    >>|cffffd100Arquibaldo|r
    >>Já que está aqui: aprenda Armas de Haste com Arquibaldo (War Quarter, 1 ouro); a arma corpo a corpo do Caçador vale pelos atributos, e as de duas mãos são as que mais trazem.
    .goto 1458,57.1,32.26
    .trainer >>Treine suas magias de classe
step << Rogue
    .se money,>=,1000
    .se !skill,43,1,Swords
    >>|cffffd100Arquibaldo|r
    >>Já que está aqui: aprenda Espadas com Arquibaldo (War Quarter, 10 pratas); espada na mão principal faz o Ladino subir de nível sem tropeço.
    .goto 1458,57.1,32.26
    .trainer >>Treine suas magias de classe
step << Tauren Druid/Skyborne Druid
    .se onquest,30
    >>|cffffd100Missão do leão marinho|r
    >>Use {spell:18960=Teleport: Moonglade}. Junte as duas metades do pingente em {area:2362=Shrine of Remulos}, na margem noroeste do lago, antes de ver Dendrite Stellardor em {area:2361=Nighthaven}. Dendrite Stellardor fica no andar de cima do prédio dele: suba por dentro, a seta não diferencia os andares.
    .goto 1450,36,41.42
    .complete -30,1 >>Colete |cMC_LOOT_Pingente do Leão Marinho|r (Santuário de Remulos) |cff9a9a9a(Pingente do Leão Marinho: use uma metade em {area:2362=Shrine of Remulos})|r
    .goto 1450,56.07,30.38
    .turnin -30 >>Entregue Missão do leão marinho - |cMC_FRIENDLY_Dendrite Stellardor|r
step << Tauren Druid/Skyborne Druid
    .se turnedin,30
    .se !turnedin,31
    >>|cffffd100Forma aquática|r
    >>Pegue Forma aquática com Dendrite Stellardor, que fica no andar de cima do prédio dele. Depois Bonthen Vento do Prado, em {area:2361=Nighthaven}, leva druidas de voo até {area:1638=Thunder Bluff}: Turak Runa Totem fica em {area:1639=Elder Rise}.
    .goto 1450,56.07,30.38
    .accept 31 >>Aceite Forma aquática - |cMC_FRIENDLY_Dendrite Stellardor|r
    .req nivel=16;pre=30
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
    .goto 1456,76.21,27.6
    .turnin -31 >>Entregue Forma aquática - |cMC_FRIENDLY_Turak Runa Totem|r
step << Tauren Druid/Skyborne Druid
    .se zone,1638
    >>|cffffd100De volta à Encruzilhada|r
    >>Treine com Turak Runa Totem. Boticário Zaqueu, nas {area:2197=Pools of Vision} sob {area:1640=Spirit Rise}, recebe a toxina de Lindolfo se você a tiver. Antes de seguir voo, Tah Casco Invernal e Zangan Casco de Pedra, a uma curta caminhada a leste do mestre de mantícoras, dão duas missões feitas pelo caminho dos próximos guias; depois voe para a Encruzilhada, onde começa o próximo guia.
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Treine suas magias de classe
    .goto 1456,23.1,20.97
    .turnin -1067 >>Entregue Volte ao Penhasco do Trovão - |cMC_FRIENDLY_Boticário Zaqueu|r
    .goto 1456,23.1,20.97
    .accept 1086 >>Aceite Aeroporto de máquinas voadoras - |cMC_FRIENDLY_Boticário Zaqueu|r |cff9a9a9a(Boticário Zaqueu: o Vaporizador Tóxico, para {area:461=Windshear Crag} no próximo guia)|r
    .req nivel=13;pre=1067
    .goto 1456,53.76,47.35
    .accept 97538 >>Aceite Pigmento para tinta - |cMC_FRIENDLY_Tah Casco Invernal|r |cff9a9a9a(Tah Casco Invernal: Pigmento para tinta, a Erva-do-pântano em {area:464=Mirkfallon Lake}, perto da Rocha do Sol)|r
    .req nivel=20
    .fly Crossroads, >>Voe para Crossroads
step
    .se !turnedin,31
    >>|cffffd100Zepelim para {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.9,20
step
    .se !turnedin,31
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,45.3,63.7,20
step << Hunter/Shaman
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>Treine antes de seguir voo: o próximo guia voa daqui.
    .goto 1454,38.68,36.64 << Shaman
    .goto 1454,66.91,19.95 << Hunter
    .trainer >>Treine suas magias de classe
]===])

MagraoRegisterGuide("pt", [===[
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
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    >>Voe para {area:1638=Thunder Bluff} (sem essa rota de voo, a seta passa por {area:378=Camp Taurajo} e {zone:1412=Mulgore}): dois de seus anciãos dão missões feitas no percurso deste guia e do próximo, e Boticário Zaqueu recebe a toxina de Lydon.
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step
    .se onquest,1067
    >>|cffffd100Boticário Zaqueu|r
    >>Boticário Zaqueu fica em {area:2197=Pools of Vision}, as cavernas sob {area:1640=Spirit Rise}, a oeste de Tal.
    .goto 1456,22.94,20.88
    .turnin -1067 >>Entregue Volte ao Penhasco do Trovão - |cMC_FRIENDLY_Boticário Zaqueu|r
    .goto 1456,22.8,20.97
    .accept 1086 >>Aceite Aeroporto de máquinas voadoras - |cMC_FRIENDLY_Boticário Zaqueu|r |cff9a9a9a(Boticário Zaqueu: o Vaporizador Tóxico vai no Venture Co. Copter Pad em {area:461=Windshear Crag}, na ida a Penhasco Cortavento deste guia)|r
    .req nivel=13;pre=1067
step
    .se turnedin,1067
    .se available,1086,13,1067,,
    .pular camp-taurajo,!onquest,868+959+1094+1491+1536+6401
    >>|cffffd100Boticário Zaqueu|r
    >>A toxina já está com Boticário Zaqueu: pegue Aeroporto de máquinas voadoras com ela em {area:2197=Pools of Vision}, embaixo de {area:1640=Spirit Rise}.
    .goto 1456,22.8,20.97
    .accept 1086 >>Aceite Aeroporto de máquinas voadoras - |cMC_FRIENDLY_Boticário Zaqueu|r |cff9a9a9a(Boticário Zaqueu: o Vaporizador Tóxico vai no Venture Co. Copter Pad em {area:461=Windshear Crag}, na ida a Penhasco Cortavento deste guia)|r
    .req nivel=13;pre=1067
step
    .se !onquest,97538
    .pular camp-taurajo,!onquest,868+959+1094+1491+1536+6401
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Tal, o mestre de mantícoras, fica no platô central: pegue a rota de voo dele se ainda não tiver. Tah Casco Invernal e Zangan Casco de Pedra ficam a uma curta caminhada a leste dele.
    .goto 1456,46.55,49.67
    .fp Thunder Bluff,22 >>Aprenda a rota de voo: {area:1638=Thunder Bluff} - |cMC_FRIENDLY_Tal|r
    .goto 1456,53.73,47.68
    .accept 97538 >>Aceite Pigmento para tinta - |cMC_FRIENDLY_Tah Casco Invernal|r |cff9a9a9a(Tah Casco Invernal: Mirkweed cresce em {area:464=Mirkfallon Lake}, perto da Rocha do Sol)|r
    .req nivel=20
step
    .pular camp-taurajo,!onquest,868+959+1094+1491+1536+6401
    >>|cffffd100Voe para {area:378=Camp Taurajo}|r
    >>Voe para {area:378=Camp Taurajo}: Tal, no platô central de {zone:1456=Thunder Bluff}, ou o mestre de mantícoras da Encruzilhada, se você começar este guia lá.
    .fly Camp Taurajo,378 >>Voe para {area:378=Camp Taurajo}
step
    #label camp-taurajo
    >>|cffffd100{area:378=Camp Taurajo}|r
    >>O voo pousa no mestre de mantícoras de {area:378=Camp Taurajo}. Trapista Forjaço fica na borda norte do acampamento, Jorn Vidente do Céu e Denterroto (na jaula) no meio.
    .goto 1413,45.06,57.68
    .accept 893 >>Aceite Armas preferidas - |cMC_FRIENDLY_Trapista Forjaço|r |cff9a9a9a(Trapista Forjaço, na borda norte do acampamento)|r
    .req nivel=17
    .goto 1413,44.78,59.14
    .accept 874 >>Aceite Mahren Vidente do Céu - |cMC_FRIENDLY_Jorn Vidente do Céu|r
    .req nivel=9;pre=913
    .goto 1413,44.51,59.25
    .accept 879 >>Aceite Traição fatal - |cMC_FRIENDLY_Denterroto|r |cff9a9a9a(Denterroto, na jaula)|r
    .req nivel=17;pre=5052
    .goto 1413,45.52,58.98
    .home 378 >>Defina sua Pedra de Regresso: {area:378=Camp Taurajo}
step
    .se group
    >>|cffffd100Bruto Logmar|r
    >>Bruto Logmar fica ao lado do mestre de voo. O Pilhador Furioso dele (23) é elite: recomenda-se formar grupo; os dois Soldados Invasores não.
    .goto 1413,44.58,59.22
    .accept 97250 >>Aceite Culpa errônea justamente corrigida - |cMC_FRIENDLY_Bruto Logmar|r |cff9a9a9a(Bruto Logmar: os soldados e o pilhador acampam logo a leste de Gann Agulha de Pedra, no caminho para o sul)|r
    .req nivel=18
step
    >>|cffffd100{area:390=Field of Giants}|r
    >>Ao sul do Acampamento Taurajo, no caminho para Gann Agulha de Pedra, Montes de Terra Silitídeos se espalham por {area:390=Field of Giants}; os ovos ficam neles, e Enxameadores Silitídeos saem para defendê-los. Cuidado: os Enxameadores Silitídeos da área soltam muitos bichinhos que interrompem feitiços; escudos de dano como Espinhos os matam com um golpe.
    .goto 1413,42.45,69.72,8,0
    .goto 1413,42.6,69.98,8,0
    .goto 1413,42.66,71.29,8,0
    .goto 1413,42.87,71.07,8,0
    .goto 1413,42.88,70.12,8,0
    .goto 1413,42.91,71.5,8,0
    .goto 1413,42.92,69.55,8,0
    .goto 1413,43.05,71.78,8,0
    .complete -868,1 >>Colete |cMC_LOOT_Ovo de Silitídeo|r (Monte de Terra Silitídeo)
step << Shaman
    .se onquest,1536
    >>|cffffd100{zone:1413=The Barrens}|r
    .goto 1413,43.4,77.4,20
step << Shaman
    .se complete,1536
    >>|cffffd100Salma|r
    >>A cabana de Salma fica na crista acima do bebedouro dos javaligs, ao sul de {area:378=Camp Taurajo}, no caminho até {area:359=Bael Modan}.
    .goto 1413,43.41,77.46
    .turnin -1536 >>Entregue O clamor da água - |cMC_FRIENDLY_Salma|r
step << Shaman
    >>|cffffd100Salma|r
    .goto 1413,43.41,77.46
    .accept 1534 >>Aceite O clamor da água - |cMC_FRIENDLY_Salma|r |cff9a9a9a(Salma: o odre azul é enchido em {zone:1440=Ashenvale}, no próximo guia)|r
    .req nivel=20;pre=1536
step
    >>|cffffd100Gann Agulha de Pedra|r
    >>Gann Agulha de Pedra anda pela estrada para o sul, rumo a {area:359=Bael Modan}, entre cerca de 46,75 e 46,81: se ele não estiver na seta, siga a estrada até encontrá-lo. Sulhasa fica empoleirado na árvore logo a leste da estrada, em 47.9,77.5.
    .goto 1413,45.75,78.07
    .accept 843 >>Aceite Reivindicação de Gann - |cMC_FRIENDLY_Gann Agulha de Pedra|r |cff9a9a9a(Gann Agulha de Pedra anda por {area:1701=Blackthorn Ridge}: procure dentro do círculo no mapa)|r
    .req nivel=17
    .goto 1413,47.8,77.6
    .accept 98093 >>Aceite Trabalho de campo - |cMC_FRIENDLY_Sulhasa|r |cff9a9a9a(Sulhasa, no alto da árvore logo a leste de Gann Agulha de Pedra)|r
    .req nivel=18
step
    .se group
    >>|cffffd100Culpa errônea justamente corrigida|r
    >>A poucos passos a leste da árvore de Sulhasa, um acampamento pequeno: dois Soldados Invasores e o Pilhador Furioso de Logmar. O Pilhador Furioso é elite: recomenda-se formar grupo.
    .goto 1413,48.8,77
    .complete -97250,1 >>Mate |cMC_ENEMY_Soldado Invasor|r
    .goto 1413,48.8,77
    .complete -97250,2 >>Mate |cMC_ENEMY_Pilhador Furioso|r
step
    >>|cffffd100{area:359=Bael Modan}|r
    >>Ao sul de Gann, os anões de Bael'dun escavam em {area:359=Bael Modan}. Escavadores e Encarregados trabalham no buraco; Prospector Khazgorm (26) está com o diário: puxe-o sozinho. Cuidado: Escavadores (nível 21-22) e Encarregados (nível 22-23) saem correndo atrás de ajuda quando caem para 15% de vida, então mais anões podem entrar na briga.
    .goto 1413,47.3,84.3,40,0
    .goto 1413,47.2,85.6,40,0
    .goto 1413,48,85,15,0
    .goto 1413,48.1,86.1,23,0
    .complete -843,1 >>Mate |cMC_ENEMY_Escavador de Bael'Dun|r
    .goto 1413,47.6,84.6,27,0
    .goto 1413,47.4,85.5,15,0
    .goto 1413,48.1,85.9,15,0
    .complete -843,2 >>Mate |cMC_ENEMY_Encarregado de Bael'Dun|r |cff9a9a9a(Encarregado de Bael'Dun anda por {area:359=Bael Modan}: procure dentro do círculo no mapa)|r
    .goto 1413,47.6,85.5,37,0
    .goto 1413,48.3,86.2,15,0
    .complete -843,3 >>Colete |cMC_LOOT_Diário de Khazgorm|r (Prospector Khazgorm)
step
    >>|cffffd100{area:1701=Blackthorn Ridge}|r
    >>A oeste de Gann, os Crinavalha ocupam {area:1701=Blackthorn Ridge}. Kâz fica no lado leste, Nak ao sul, Lok Mataorc na ponta oeste. Lok (25) e os Belicosos (24-25) estão alguns níveis acima de você; Hagg Quebra-tauren, um elite raro, às vezes anda pela serra: deixe-o em paz. Desbravadores e Espreitadores deixam cair o Punhal, Videntes a Varinha, Belicosos o Escudo de Guerra.
    .goto 1413,43.75,83.26
    .complete -879,2 >>Colete |cMC_LOOT_Crânio de Nak|r (Nak)
    .goto 1413,43.2,82.9,40,0
    .goto 1413,41.9,81.9,40,0
    .goto 1413,42.4,78.7,34,0
    .goto 1413,41,80.6,40,0
    .goto 1413,41.3,78.9,25,0
    .complete -893,2 >>Colete |cMC_LOOT_Varinha de Crinavalha Carbonizada|r (Vidente Crinavalha)
    .goto 1413,41.9,81.7,36,0
    .goto 1413,42,80.8,25,0
    .goto 1413,40.8,81.1,25,0
    .goto 1413,41.5,79,40,0
    .complete -893,3 >>Colete |cMC_LOOT_Escudo de Guerra Crinavalha|r (Belicoso Crinavalha)
    .goto 1413,40.15,80.54
    .complete -879,3 >>Colete |cMC_LOOT_Crânio de Lok|r (Lok Mataorc)
    .goto 1413,42.7,81.5,40,0
    .goto 1413,43.1,82.9,40,0
    .goto 1413,44,80.5,36,0
    .goto 1413,44,82.2,31,0
    .goto 1413,41.9,79,18,0
    .goto 1413,44,83.5,40,0
    .goto 1413,44.7,81.2,15,0
    .goto 1413,45.4,80.1,15,0
    .complete -893,1 >>Colete |cMC_LOOT_Punhal Crinavalha|r (Espreitador Crinavalha, Desbravador Crinavalha)
    .goto 1413,45.12,80.07
    .complete -879,1 >>Colete |cMC_LOOT_Crânio de Kaz|r (Kâz)
step
    >>|cffffd100Trabalho de campo|r
    >>No caminho de volta para o leste, até Gann Agulha de Pedra: Espreitadores Presavaia e lagartos Borrascouro andam pela planície entre a serra e o acampamento dele. Cuidado: Tenentes Qiraji (28, elite) às vezes ficam nessa planície: passe bem longe deles.
    .goto 1413,45.3,77.7,40,0
    .goto 1413,44.2,76.6,40,0
    .goto 1413,44.4,74.8,40,0
    .goto 1413,45.5,75.3,40,0
    .goto 1413,47.1,77.4,40,0
    .goto 1413,46.7,79.9,40,0
    .goto 1413,46.8,81.3,40,0
    .goto 1413,48.3,81,40,0
    .complete -98093,1 >>Mate |cMC_ENEMY_Espreitador Presavaia|r |cff9a9a9a(Espreitador Presavaia anda por {area:1156=Southern Barrens}: procure dentro do círculo no mapa)|r
    .goto 1413,44.5,78.9,40,0
    .goto 1413,45.18,77.59,40,0
    .goto 1413,46.6,77.3,40,0
    .goto 1413,46.5,79.5,40,0
    .goto 1413,47.9,80.9,40,0
    .goto 1413,49.3,79.3,40,0
    .goto 1413,50.1,80.4,40,0
    .goto 1413,50.4,76.5,40,0
    .complete -98093,2 >>Mate |cMC_ENEMY_Borrascouro|r
step
    >>|cffffd100Gann Agulha de Pedra|r
    .goto 1413,45.83,78.7
    .turnin -843 >>Entregue Reivindicação de Gann - |cMC_FRIENDLY_Gann Agulha de Pedra|r
    .goto 1413,45.83,78.7
    .accept 846 >>Aceite A vingança de Gann - |cMC_FRIENDLY_Gann Agulha de Pedra|r
    .req nivel=17;pre=843
    .goto 1413,47.8,77.6
    .turnin -98093 >>Entregue Trabalho de campo - |cMC_FRIENDLY_Sulhasa|r
step
    >>|cffffd100Fortaleza de Bael'dun|r
    >>Os Soldados, Carabineiros e Oficiais de Bael'dun guardam a fortaleza no lado leste da escavação; os três itens caem deles. General Duas-tranças (30) e seus Oficiais ficam no andar de baixo: cuide dos soldados e carabineiros dos níveis de cima e fique longe dele. Cuidado: os Carabineiros (nível 24-25) atiram de 5 a 30 metros, então os que estiverem perto podem entrar na briga à distância.
    .goto 1413,48.8,84.3,40,0
    .goto 1413,49.5,84,31,0
    .complete -846,1 >>Colete |cMC_LOOT_Nitroglicerina|r (Soldado de Bael'dun, Oficial de Bael'dun, Lorde Cyrik Umbraforja)
    .goto 1413,48.8,84.3,40,0
    .goto 1413,49.5,84,31,0
    .complete -846,2 >>Colete |cMC_LOOT_Polpa de Madeira|r (Soldado de Bael'dun, Carabineiro de Bael'dun, Lorde Cyrik Umbraforja)
    .goto 1413,48.8,84.3,40,0
    .goto 1413,49.5,84,31,0
    .complete -846,3 >>Colete |cMC_LOOT_Nitrato de Sódio|r (Soldado de Bael'dun, Oficial de Bael'dun, Lorde Cyrik Umbraforja)
step
    >>|cffffd100Gann Agulha de Pedra|r
    .goto 1413,46.09,81.28
    .turnin -846 >>Entregue A vingança de Gann - |cMC_FRIENDLY_Gann Agulha de Pedra|r
    .goto 1413,46.09,81.28
    .accept 849 >>Aceite A vingança de Gann - |cMC_FRIENDLY_Gann Agulha de Pedra|r
    .req nivel=17;pre=846
step
    >>|cffffd100A máquina voadora|r
    >>A máquina voadora dos anões fica na plataforma dentro do sítio de escavação. Use nela Banana de Dinamite de Gann que Gann Agulha de Pedra deu a você.
    .goto 1413,46.97,85.63
    .complete -849,1 >>Interaja com |cMC_PICK_Máquina Voadora de Bael Modan|r
step
    >>|cffffd100Gann Agulha de Pedra|r
    .goto 1413,46.09,81.28
    .turnin -849 >>Entregue A vingança de Gann - |cMC_FRIENDLY_Gann Agulha de Pedra|r
step
    >>|cffffd100Para {area:378=Camp Taurajo}|r
    >>Para o norte pela estrada até {area:378=Camp Taurajo}: sua Pedra de Regresso leva você até lá, se estiver pronta.
    .goto 1413,45.6,59,20
step
    >>|cffffd100{area:378=Camp Taurajo}|r
    .goto 1413,44.51,59.25
    .turnin -879 >>Entregue Traição fatal - |cMC_FRIENDLY_Denterroto|r
    .goto 1413,44.51,59.25
    .accept 906 >>Aceite Traição intestina - |cMC_FRIENDLY_Denterroto|r
    .req nivel=17;pre=879
    .goto 1413,44.78,59.14
    .turnin -885 >>Entregue Anhan Guera - |cMC_FRIENDLY_Jorn Vidente do Céu|r
    .req pronta=1
    .goto 1413,45.06,58.99
    .vendor >>Venda o lixo
    .goto 1413,45.06,57.68
    .turnin -893 >>Entregue Armas preferidas - |cMC_FRIENDLY_Trapista Forjaço|r
step
    .se group
    >>|cffffd100Bruto Logmar|r
    .goto 1413,44.58,59.22
    .turnin -97250 >>Entregue Culpa errônea justamente corrigida - |cMC_FRIENDLY_Bruto Logmar|r
step
    >>|cffffd100Voe para a Encruzilhada|r
    .fly Crossroads, >>Voe para Crossroads
step
    >>|cffffd100{area:380=The Crossroads}|r
    .goto 1413,51.47,30.83
    .turnin -906 >>Entregue Traição intestina - |cMC_FRIENDLY_Thork|r
    .goto 1413,51.03,29.57
    .turnin -868 >>Entregue Ovo tipo extra - |cMC_FRIENDLY_Korran|r
step
    .se onquest,1094+874+873
    >>|cffffd100Voe para {area:392=Ratchet}|r
    .fly Ratchet,392 >>Voe para {area:392=Ratchet}
step
    .se onquest,1094
    >>|cffffd100Cobogó|r
    >>Cobogó fica ao lado do mestre de voo onde você pousa. As novas ordens dele voltam para Zé Fízzica, em {area:1076=Webwinder Path}, mais adiante neste guia.
    .goto 1413,62.94,37.2
    .turnin -1094 >>Entregue Instruções adicionais - |cMC_FRIENDLY_Cobogó|r
    .goto 1413,62.94,37.2
    .accept 1095 >>Aceite Instruções adicionais - |cMC_FRIENDLY_Cobogó|r |cff9a9a9a(Cobogó: para Zé Fízzica, no caminho de subida por {area:1076=Webwinder Path})|r
    .req nivel=16;pre=1094
step
    .se turnedin,1094
    .se available,1095,16,1094,,
    >>|cffffd100Cobogó|r
    >>Cobogó fica ao lado do mestre de voo. As novas ordens dele voltam para Zé Fízzica em {area:1076=Webwinder Path}, mais adiante neste guia.
    .goto 1413,62.94,37.2
    .accept 1095 >>Aceite Instruções adicionais - |cMC_FRIENDLY_Cobogó|r |cff9a9a9a(Cobogó: para Zé Fízzica, no caminho de subida por {area:1076=Webwinder Path})|r
    .req nivel=16;pre=1094
step
    >>|cffffd100{area:391=Merchant Coast}|r
    >>Mahren Vidente do Céu acampa na praia logo ao norte do mestre de voo de {area:392=Ratchet}.
    .goto 1413,65.8,43.81
    .turnin -874 >>Entregue Mahren Vidente do Céu - |cMC_FRIENDLY_Mahren Vidente do Céu|r
    .goto 1413,65.8,43.81
    .accept 873 >>Aceite Isha Awak - |cMC_FRIENDLY_Mahren Vidente do Céu|r
    .req nivel=10;pre=874
step
    >>|cffffd100Isha Awak|r
    >>Isha Awak, um grande manguadonte, nada nas águas rasas da {area:391=Merchant Coast}, a leste de Mahren Vidente do Céu.
    .goto 1413,65.5,47.2,15,0
    .goto 1413,64.27,50.54,25,0
    .goto 1413,63.6,53.9,15,0
    .complete -873,1 >>Colete |cMC_LOOT_Coração de Isha Awak|r (Isha Awak)
step
    >>|cffffd100{area:401=The Tidus Stair}|r
    .goto 1413,65.8,43.81
    .turnin -873 >>Entregue Isha Awak - |cMC_FRIENDLY_Mahren Vidente do Céu|r
step
    .se turnedin,1062
    >>|cffffd100Seereth Quebra-pedra|r
    >>Siga a estrada para o oeste, passando pelos bunkers de Regthar: Seereth Quebra-pedra acampa ao lado dela, na entrada da Cordilheira das Torres de Pedra.
    .goto 1413,35.23,27.84
    .accept 1068 >>Aceite Retalhando as máquinas retalhadoras - |cMC_FRIENDLY_Seereth Quebra-pedra|r |cff9a9a9a(Seereth Quebra-pedra: XT:9 e XT:4 vagam a leste de Zé Fízzica, na descida da Rocha do Sol)|r
    .req nivel=13;pre=1062
step
    >>|cffffd100A estrada para o oeste|r
    .goto 1413,35.3,27.9,20
step
    >>|cffffd100{area:2539=Malaka'jin}|r
    >>Siga a estrada mais para oeste, passando pelo acampamento de Seereth Quebra-pedra, até Torres de Pedra: Mandingueiro Jin'Zil espera no subterrâneo em {area:2539=Malaka'jin}, ao pé de {area:1076=Webwinder Path}.
    .goto 1442,74.48,97.81
    .accept 1058 >>Aceite A magia florestal de Jin'Zil - |cMC_FRIENDLY_Mandingueiro Jin'Zil|r |cff9a9a9a(Mandingueiro Jin'Zil, no subterrâneo)|r
    .req nivel=20
step
    .se onquest,1095
    >>|cffffd100Zé Fízzica|r
    >>Suba {area:1076=Webwinder Path} até a cabana de Zé Fízzica, onde a estrada se bifurca para leste rumo a {area:461=Windshear Crag}: as ordens de Cobogó são para ele.
    .goto 1442,58.94,62.61
    .turnin -1095 >>Entregue Instruções adicionais - |cMC_FRIENDLY_Zé Fízzica|r
    .goto 1442,58.94,62.61
    .accept 1096 >>Aceite Hanfritz Schaventorck - |cMC_FRIENDLY_Zé Fízzica|r |cff9a9a9a(Zé Fízzica: Hanfritz Schaventorck, no alto da torre da Empreendimentos S.A. em {area:461=Windshear Crag})|r
    .req nivel=16;pre=1095
    >>Guarde Hanfritz Schaventorck (27) e os robôs de Seereth Quebra-pedra: {area:461=Windshear Crag} fica para uma só ida, na descida da Rocha do Sol.
step
    >>|cffffd100{area:460=Sun Rock Retreat}|r
    >>Continue subindo {area:1076=Webwinder Path}, da cabana de Zé Fízzica até {area:460=Sun Rock Retreat}.
    .goto 1442,47.4,64.19
    .accept 6562 >>Aceite Problemas nas Profundezas - |cMC_FRIENDLY_Tsunomem|r |cff9a9a9a(Tsunomem: Je'neu Sancrea em Zoram'gar, no próximo guia)|r
    .req nivel=17;fechada=6563
    .goto 1442,47.4,64.19
    .accept 6393 >>Aceite Guerra elemental - |cMC_FRIENDLY_Tsunomem|r
    .req nivel=19
    .goto 1442,47.1,61.11
    .accept 5881 >>Aceite Chamando as reservas - |cMC_FRIENDLY_Maggran Ata Terra|r |cff9a9a9a(Maggran Ata Terra: Grish fica em {area:1718=Great Lift}, no caminho do próximo guia até {zone:1441=Thousand Needles})|r
    .req nivel=23
    .goto 1442,47.1,61.11
    .accept 86576 >>Aceite Berloques Furissangue - |cMC_FRIENDLY_Maggran Ata Terra|r |cff9a9a9a(Maggran Ata Terra: Pedras Solares Lampejantes das harpias Furissangue)|r
    .req nivel=18
    .goto 1442,47.1,61.11
    .accept 6282 >>Aceite Harpias ameaçadoras - |cMC_FRIENDLY_Maggran Ata Terra|r
    .req nivel=18
    .goto 1442,47.38,58.42
    .accept 6301 >>Aceite Ciclo de renascimento - |cMC_FRIENDLY_Tammra Campo de Vento|r
    .req nivel=17
    .goto 1442,45.91,60.34
    .accept 1087 >>Aceite O legado de Cenarius - |cMC_FRIENDLY_Braelyn Manígnea|r |cff9a9a9a(Braelyn Manígnea, do lado de fora do portão)|r
    .req nivel=20
    .goto 1442,45.03,59.79
    .fp Sun Rock Retreat,29 >>Aprenda a rota de voo: {area:460=Sun Rock Retreat}
    .goto 1442,45.25,59.14
    .vendor >>Venda o lixo
step
    .se onquest,6401
    >>|cffffd100Tammra Campo de Vento|r
    >>Tammra Campo de Vento fica junto à fogueira dentro da Rocha do Sol: a notícia de Makaba de que Kaya está viva é para ela.
    .goto 1442,47.38,58.42
    .turnin -6401 >>Entregue Kaya está viva - |cMC_FRIENDLY_Tammra Campo de Vento|r
step
    >>|cffffd100Sementes de Gaia|r
    >>As Sementes de Gaia ficam na grama em volta da margem sul de {area:464=Mirkfallon Lake}, ao norte de Rocha do Sol. Cuidado: as Asaltivas em volta do lago podem vir em bando.
    .goto 1442,45.74,43.08,8,0
    .goto 1442,45.91,40.68,8,0
    .goto 1442,46.25,39.45,8,0
    .goto 1442,46.58,37.52,8,0
    .goto 1442,47.9,44.29,8,0
    .goto 1442,47.97,39.65,8,0
    .goto 1442,48.33,35.96,8,0
    .goto 1442,48.84,43.81,8,0
    .complete -6301,1 >>Colete |cMC_LOOT_Semente de Gaia|r (Semente de Gaia)
step
    >>|cffffd100{zone:1442=Stonetalon Mountains}: vá matando estes pelo caminho|r
    >>Siga a estrada para o norte rumo a {area:467=Stonetalon Peak}. Ginetes Galhados pastam pelo caminho; as Feras de Seiva, os Corredores do Crepúsculo e os Dragões Encantados vagam pela mata abaixo do pico, e os druidas cenarianos ocupam o bosque de lá.
    .goto 1442,46.8,38.2,40,0
    .goto 1442,47.1,31.6,40,0
    .goto 1442,46.7,27.4,40,0
    .goto 1442,44.8,23.7,40,0
    .goto 1442,45.5,21,40,0
    .goto 1442,40.1,15.3,40,0
    .goto 1442,40.3,11.1,40,0
    .goto 1442,39.5,8.3,40,0
    .complete -1058,3 >>Colete |cMC_LOOT_Olho de Corcel|r (Ginete Galhado, Grande Ginete)
    .goto 1442,36.8,19.5,40,0
    .goto 1442,38.2,15.4,40,0
    .goto 1442,33.9,17.5,40,0
    .goto 1442,40,12.5,40,0
    .goto 1442,38.1,10.1,40,0
    .complete -1058,1 >>Colete |cMC_LOOT_Seiva das Torres de Pedra|r (Fera de Seiva)
    .goto 1442,39.6,17.7,40,0
    .goto 1442,39.64,14.03,40,0
    .goto 1442,33.9,9,40,0
    .goto 1442,32,11,40,0
    .complete -1058,2 >>Colete |cMC_LOOT_Bigodes de Felino do Crepúsculo|r (Corredor do Crepúsculo)
    .goto 1442,33.13,13.21,8,0
    .goto 1442,37.41,20.93,8,0
    .goto 1442,39.77,13.76,8,0
    .complete -1058,4 >>Colete |cMC_LOOT_Escama de Dragão Encantado|r (Dragão Encantado, Dragão Encantado Manhoso)
    .goto 1442,38.3,13.3,15,0
    .goto 1442,36.5,13.1,15,0
    .goto 1442,36.7,15.6,15,0
    .goto 1442,35.3,11.6,19,0
    .complete -1087,2 >>Mate |cMC_ENEMY_Filha de Cenarius|r
    .goto 1442,37.6,12.3,40,0
    .goto 1442,35.6,12.9,17,0
    .complete -1087,1 >>Mate |cMC_ENEMY_Filho de Cenarius|r
    .goto 1442,36.5,14.8,28,0
    .goto 1442,36.4,11.9,15,0
    .goto 1442,34.7,12.4,15,0
    .complete -1087,3 >>Mate |cMC_ENEMY_Botânico Cenariano|r
step
    >>|cffffd100{area:460=Sun Rock Retreat}|r
    .goto 1442,47.38,58.42
    .turnin -6301 >>Entregue Ciclo de renascimento - |cMC_FRIENDLY_Tammra Campo de Vento|r
    .goto 1442,47.38,58.42
    .accept 6381 >>Aceite Vida nova - |cMC_FRIENDLY_Tammra Campo de Vento|r
    .req nivel=17;pre=6301
    .goto 1442,45.91,60.34
    .turnin -1087 >>Entregue O legado de Cenarius - |cMC_FRIENDLY_Braelyn Manígnea|r
    >>A próxima missão de Braelyn Manígnea, Ornanos, fica no lado da Aliança de {zone:1440=Ashenvale}. Pule-a.
step
    >>|cffffd100{area:465=The Charred Vale}: vá matando estes pelo caminho|r
    >>A sudoeste da Rocha do Sol fica o {area:465=The Charred Vale}, queimado. Plante as Sementes de Gaia nos montes de terra no fundo do vale; os elementais de fogo deixam cair Incenderitas. Harpias e Emboscadoras Furissangue fazem ninho no lado norte, Matadoras e Plumerrantes ao sul.
    .goto 1442,37,60.6,22,0
    .goto 1442,34.7,63.3,40,0
    .goto 1442,29.4,65.6,40,0
    .goto 1442,31.7,73.3,40,0
    .goto 1442,35.9,72.9,40,0
    .goto 1442,36.98,49.78,40,0
    .complete -6393,1 >>Colete |cMC_LOOT_Incenderitas|r (Espírito Errante das Chamas, Assolador Ardente, Destruidor Ardente)
    .goto 1442,35,62.8,40,0
    .goto 1442,37.3,65.7,40,0
    .goto 1442,32.6,64.9,40,0
    .goto 1442,36.2,67.4,40,0
    .goto 1442,32.7,60.2,40,0
    .goto 1442,35.1,68.4,40,0
    .goto 1442,36.9,69.4,40,0
    .goto 1442,35,70.3,40,0
    .complete -86576,1 >>Colete |cMC_LOOT_Pedra Solar Lampejante|r (Arauto do Vento Furissangue, Bruxa da Tempestade Furissangue, Harpia Furissangue) |cff9a9a9a(Pedra Solar Lampejante, de qualquer harpia Furissangue)|r
    .goto 1442,34.9,62,40,0
    .goto 1442,32.1,65.1,40,0
    .goto 1442,31.7,59.8,40,0
    .complete -6282,1 >>Mate |cMC_ENEMY_Harpia Furissangue|r
    .goto 1442,27.82,64.7,8,0
    .goto 1442,29.06,68.86,8,0
    .goto 1442,29.13,63.74,8,0
    .goto 1442,29.62,71.34,8,0
    .goto 1442,30.06,68.36,8,0
    .goto 1442,30.11,62.51,8,0
    .goto 1442,30.2,67.61,8,0
    .goto 1442,30.45,73.78,8,0
    .complete -6381,1 >>Interaja com |cMC_PICK_Monturo de Terra de Gaia|r |cff9a9a9a(Montes de Terra de Gaia)|r
    .goto 1442,35.2,67.4,33,0
    .goto 1442,36.8,67.7,15,0
    .goto 1442,35,69.9,32,0
    .goto 1442,29.8,69.3,40,0
    .complete -6282,4 >>Mate |cMC_ENEMY_Plumerrante Furissangue|r
    .goto 1442,35.71,68.72,40,0
    .goto 1442,30.1,68.6,40,0
    .goto 1442,27.8,70.1,40,0
    .complete -6282,3 >>Mate |cMC_ENEMY_Matadora Furissangue|r
    .goto 1442,35.4,63.8,20,0
    .goto 1442,30.8,65.3,15,0
    .goto 1442,31.6,59.5,40,0
    .goto 1442,30.1,61.9,40,0
    .complete -6282,2 >>Mate |cMC_ENEMY_Emboscadora Furissangue|r
step
    >>|cffffd100{area:460=Sun Rock Retreat}|r
    .goto 1442,47.38,58.42
    .turnin -6381 >>Entregue Vida nova - |cMC_FRIENDLY_Tammra Campo de Vento|r
    .goto 1442,47.41,61.04
    .turnin -6282 >>Entregue Harpias ameaçadoras - |cMC_FRIENDLY_Maggran Ata Terra|r
    .goto 1442,47.11,64.07
    .turnin -86576 >>Entregue Berloques Furissangue - |cMC_FRIENDLY_Mor'rogal|r
    .goto 1442,47.12,64.3
    .turnin -6393 >>Entregue Guerra elemental - |cMC_FRIENDLY_Tsunomem|r
step
    .se onquest,1068
    >>|cffffd100Retalhando as máquinas retalhadoras|r
    >>Desça de volta {area:1076=Webwinder Path} até a cabana de Zé Fízzica e siga a estrada para o leste rumo a {area:461=Windshear Crag}: XT:9 patrulha a estrada logo a leste da bifurcação, XT:4 as encostas mais a nordeste, abaixo do penhasco. Os dois são robôs retalhadores solitários; eles vagam, então siga a estrada até encontrá-los.
    .goto 1442,64.09,56.62
    .complete -1068,2 >>Mate |cMC_ENEMY_XT:9|r
    .goto 1442,67.2,46.69
    .complete -1068,1 >>Mate |cMC_ENEMY_XT:4|r
step
    .se onquest,1096
    >>|cffffd100Hanfritz Schaventorck|r
    >>Continue para o leste até {area:461=Windshear Crag}, passando por onde XT:4 vaga: Hanfritz Schaventorck (27) fica no alto da torre da Empreendimentos S.A. Limpe a Empreendimentos S.A. no caminho para cima. O Braço Mecânico dele é para Zé.
    .goto 1442,64.5,40.3,15,0
    .goto 1442,63,39.9,20,0
    .complete -1096,1 >>Colete |cMC_LOOT_Braço Mecânico do Hanfritz|r (Hanfritz Schaventorck) |cff9a9a9a(Braço Mecânico do Hanfritz, de Hanfritz Schaventorck)|r
step
    .se complete,1096
    >>|cffffd100Zé Fízzica|r
    >>De volta a oeste até a cabana de Zé Fízzica, no caminho de descida para {area:2539=Malaka'jin}.
    .goto 1442,58.94,62.61
    .turnin -1096 >>Entregue Hanfritz Schaventorck - |cMC_FRIENDLY_Zé Fízzica|r
step
    >>|cffffd100{area:2539=Malaka'jin}|r
    >>Continue descendo por {area:1076=Webwinder Path} até {area:2539=Malaka'jin}.
    .goto 1442,74.48,97.81
    .turnin -1058 >>Entregue A magia florestal de Jin'Zil - |cMC_FRIENDLY_Mandingueiro Jin'Zil|r
step
    .se complete,1068
    >>|cffffd100Seereth Quebra-pedra|r
    >>Para o leste pela estrada, de {area:2539=Malaka'jin} até o acampamento de Seereth Quebra-pedra.
    .goto 1413,35.23,27.84
    .turnin -1068 >>Entregue Retalhando as máquinas retalhadoras - |cMC_FRIENDLY_Seereth Quebra-pedra|r
    >>O próximo guia voa para {area:2897=Zoram'gar Outpost}: use a Pedra de Regresso para {area:378=Camp Taurajo} se ela estiver pronta, ou siga a pé para leste até o mestre de voo da Encruzilhada.
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/07-ashenvale
#levels 27-29
#name 27-29 {zone:1440=Ashenvale} & {zone:1441=Thousand Needles}
#group Magrão Community
#next P:horde/30-40/01-hillsbrad-foothills

step
    >>|cffffd100Voe para {area:2897=Zoram'gar Outpost}|r
    >>Para leste pela estrada, do acampamento de Seereth até o mestre de mantícoras da Encruzilhada, e voe para {area:2897=Zoram'gar Outpost}. Se a Pedra de Regresso estiver pronta, volte para {area:378=Camp Taurajo} e voe de lá.
    .fly Zoram'gar Outpost,2897 >>Voe para {area:2897=Zoram'gar Outpost}
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>Je'neu Sancrea, Karang Amakkar e Mitsuwa ficam no assentamento.
    .goto 1440,11.52,34.3
    .turnin -6562 >>Entregue Problemas nas Profundezas - |cMC_FRIENDLY_Je'neu Sancrea|r
    .goto 1440,11.52,34.3
    .accept 6563 >>Aceite A essência de Aku'mai - |cMC_FRIENDLY_Je'neu Sancrea|r
    .req nivel=17
    .goto 1440,11.83,34.48
    .accept 216 >>Aceite No meio do caminho tinha uma pedra... e um pelocardo... - |cMC_FRIENDLY_Karang Amakkar|r
    .req nivel=21
    .goto 1440,11.63,34.9
    .accept 6462 >>Aceite Patuá troll - |cMC_FRIENDLY_Mitsuwa|r |cff9a9a9a(Mitsuwa: os amuletos troll ficam no Covil dos Pelocardo, a leste do assentamento)|r
    .req nivel=19
step
    >>|cffffd100Ruínas das {area:2797=Blackfathom Deeps}|r
    >>O caminho até as Safiras passa pelas ruínas submersas no extremo norte da praia: desça as escadas até o fosso.
    .goto 1440,14.5,14.2,20
step
    >>|cffffd100Safiras de Aku'Mai|r
    >>As Safiras são cristais azuis nas paredes dos túneis que levam ao portal das {area:2797=Blackfathom Deeps}, no subsolo e fora da instância: nade para baixo a partir do fosso, por baixo da parede, até a caverna. Os sátiros e nagas dos túneis são elite: é recomendado formar grupo. Os cristais reaparecem rápido, então não é preciso ir fundo.
    .goto 1440,12.9,13.22,8,0
    .goto 1440,13.07,12.87,8,0
    .goto 1440,13.17,13.49,8,0
    .goto 1440,13.35,12.78,8,0
    .goto 1440,13.45,12.56,8,0
    .goto 1440,13.53,11.85,8,0
    .goto 1440,13.59,13.14,8,0
    .goto 1440,13.69,12.27,8,0
    .complete -6563,1 >>Colete |cMC_LOOT_Safira de Aku'Mai|r (Safira de Aku'Mai)
step
    >>|cffffd100{area:2301=Thistlefur Village}|r
    >>A leste de Zoram'gar, os furbolgs Pelocardo lotam a aldeia e as colinas em volta do covil deles. Cuidado: um Xamã com 15% de vida ou menos sai correndo atrás de ajuda, o que pode trazer mais furbolgs.
    .goto 1440,32.1,38.9,40,0
    .goto 1440,33.4,37.1,40,0
    .goto 1440,36.7,36.1,40,0
    .goto 1440,37.7,34.2,40,0
    .goto 1440,36,32.5,40,0
    .goto 1440,39.92,31.96,15,0
    .goto 1440,39.5,37.2,40,0
    .goto 1440,32.3,42.7,40,0
    .complete -216,1 >>Mate |cMC_ENEMY_Vingador Pelocardo|r
    .goto 1440,31.6,39.6,40,0
    .goto 1440,33.9,38.9,40,0
    .goto 1440,35.9,36.9,40,0
    .goto 1440,38,35,40,0
    .goto 1440,39.6,36.6,40,0
    .goto 1440,39.92,32.01,15,0
    .goto 1440,35.7,32.3,40,0
    .goto 1440,32.6,42.8,40,0
    .complete -216,2 >>Mate |cMC_ENEMY_Xamã Pelocardo|r
step
    >>|cffffd100Toca dos Pelocardo|r
    >>Dentro da toca, Baús Trolls (Baú dos Trolls) ficam ao longo dos túneis.
    .goto 1440,39.4,33.5,8,0
    .goto 1440,39.61,32.91,8,0
    .goto 1440,39.84,34.09,8,0
    .goto 1440,39.85,33.76,8,0
    .goto 1440,39.91,32.98,8,0
    .goto 1440,39.96,32.45,8,0
    .goto 1440,40.19,30.99,8,0
    .goto 1440,40.32,33.21,8,0
    .complete -6462,1 >>Colete |cMC_LOOT_Patuá Troll|r (Baú dos Trolls) |cff9a9a9a(Debaixo da terra)|r
step
    >>|cffffd100Ruul Casco de Neve|r
    >>Ruul Casco de Neve está preso no fundo da Toca dos Pelocardo: liberte-o e proteja-o até a saída, e então ele corre para casa em {area:428=Night Run}. Cuidado: acontecem duas emboscadas programadas, cada uma com três Pelocardo (um xamã, um desbravador e um vingador, ursa ou vigia da toca): a primeira quando você volta à bifurcação do túnel dentro da caverna, a segunda logo depois do portão onde Dal Sangarra ronda.
    .goto 1440,41.43,34.49
    .accept 6482 >>Aceite Liberdade para Ruul! - |cMC_FRIENDLY_Ruul Casco de Neve|r |cff9a9a9a(Ruul Casco de Neve, no subterrâneo)|r
    .req nivel=19
    .complete -6482 >>Complete Liberdade para Ruul!
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>De volta a oeste até Zoram'gar, saindo de Pelocardo, antes de seguir para o leste de vez.
    >>Je'neu Sancrea oferece em seguida uma missão das {area:2797=Blackfathom Deeps}; deixe-a de lado a menos que tenha um grupo.
    .goto 1440,11.52,34.3
    .turnin -6563 >>Entregue A essência de Aku'mai - |cMC_FRIENDLY_Je'neu Sancrea|r
    .goto 1440,11.83,34.48
    .turnin -216 >>Entregue No meio do caminho tinha uma pedra... e um pelocardo... - |cMC_FRIENDLY_Karang Amakkar|r
    .goto 1440,11.63,34.9
    .turnin -6462 >>Entregue Patuá troll - |cMC_FRIENDLY_Mitsuwa|r
    .goto 1440,11.83,34.48
    .accept 6621 >>Aceite O rei dos Torpeflora - |cMC_FRIENDLY_Karang Amakkar|r |cff9a9a9a(Karang Amakkar: uma defesa de estandarte na mata Torpeflora, a leste de {area:421=Mystral Lake}: ondas de furbolgs, depois Chefe Murgut)|r
    .req nivel=21;pre=216
step << Shaman
    >>|cffffd100Fonte das {area:418=Ruins of Stardust}|r
    >>A fonte fica no meio das {area:418=Ruins of Stardust}, onde Ursangous anda: use o Odre Azul Vazio lá.
    .goto 1440,33.55,67.47
    .complete -1534,1 >>Colete |cMC_LOOT_Odre Azul Cheio|r (Poço das Ruínas de Poeira Estelar)
step
    .se turnedin,6383
    >>|cffffd100Ursangous|r
    >>Siga a estrada principal para leste passando {area:415=Astranaar} (Aliança: fique na estrada). Ursangous, um urso-pardo grande, vaga pelas {area:418=Ruins of Stardust} ao sul da estrada, a oeste do {area:421=Mystral Lake}. A pata dele inicia a próxima missão de caça.
    .goto 1440,39.8,65.2,15,0
    .goto 1440,40.7,66.4,15,0
    .goto 1440,42,68.7,15,0
    .goto 1440,43,63.1,15,0
    .goto 1440,43.7,68.8,15,0
    .collect 16303,1 >>Colete |cMC_LOOT_Pata de Ursangous|r (1)
    .accept 23 >>Aceite Pata de Ursangous
    .req nivel=20;pre=6383;item=16303
step
    >>|cffffd100O rei dos Torpeflora|r
    >>Os furbolgs Torpeflora ocupam a mata a leste do {area:421=Mystral Lake}, ao sul da estrada. Coloque o Estandarte de Karang no Foulweald Totem Mound e proteja-o: os furbolgs vêm derrubá-lo. Chefe Murgut vem por último; o totem dele cai no cesto.
    .goto 1440,56.4,63.5
    .complete -6621,1 >>Use |cMC_LOOT_Estandarte de Karang|r
    .use 16972
    .goto 1440,56.17,63.12,8,0
    .goto 1440,56.32,63.53,8,0
    .goto 1440,56.36,63.92,8,0
    .goto 1440,56.62,63.38,8,0
    .goto 1440,56.77,63.73,8,0
    .goto 1440,56.96,65.9,8,0
    .goto 1440,56.99,63.97,8,0
    .goto 1440,57.02,63.49,8,0
    .complete -6621,1 >>Colete |cMC_LOOT_Totem de Murgut|r (Cesto do Totem de Murgut)
step
    >>|cffffd100Junte-se aos bons|r
    >>Continue para leste pela estrada. Torek espera a sudoeste do Acampamento de Lenhadores Brado Guerreiro. Ele e seus peões invadem o {area:2360=Silverwing Outpost}: deixe que eles atraiam a ameaça e fique com Torek até Duriel Flameluna morrer.
    .goto 1440,68.27,75.27
    .accept 6544 >>Aceite Junte-se aos bons - |cMC_FRIENDLY_Torek|r
    .req nivel=20
    .complete -6544 >>Complete Junte-se aos bons
step
    >>|cffffd100Acampamento de Lenhadores Brado Guerreiro|r
    >>De {area:2360=Silverwing Outpost}, siga para nordeste até o Acampamento de Lenhadores Brado Guerreiro, na estrada: Koray'bin fica lá.
    .goto 1440,71.07,68.17
    .accept 6503 >>Aceite Vanguardeiros do Vale Gris - |cMC_FRIENDLY_Koray'bin|r
    .req nivel=19
step
    >>|cffffd100Vanguardeiros do Vale Gris|r
    >>Vanguardeiros do Vale Gris (23-24), elfos noturnos, rondam a mata ao sul e a sudeste do acampamento de lenhadores; eles ficam furtivos, então fique atento.
    .goto 1440,72.5,69.5
    .complete -6503,1 >>Mate |cMC_ENEMY_Vanguardeiro do Vale Gris|r
step
    >>|cffffd100Acampamento de Lenhadores Brado Guerreiro|r
    >>De volta a Koray'bin no acampamento madeireiro, na estrada para o norte, rumo ao Posto Machadada.
    .goto 1440,71.07,68.17
    .turnin -6503 >>Entregue Vanguardeiros do Vale Gris - |cMC_FRIENDLY_Koray'bin|r
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.03,62.53
    .turnin -6544 >>Entregue Junte-se aos bons - |cMC_FRIENDLY_Ertog Raivatusco|r
    .goto 1440,73.05,61.41
    .accept 6441 >>Aceite Chifres de Sátiro
    .req nivel=21
step
    .se !turnedin,6383
    >>|cffffd100Senani Coração Trovejante|r
    >>Senani Coração Trovejante cuida do quadro de caçadas em {area:428=Night Run}, perto do mestre de voo: pegue A Caçada do Vale Gris e entregue-a na hora. Ursangous, Garraguda e Shadumbra só deixam cair os troféus depois disso.
    .goto 1440,73.69,61.3
    .turnin -6383 >>Entregue A Caçada do Vale Gris - |cMC_FRIENDLY_Senani Coração Trovejante|r
step
    .se onquest,23
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -23 >>Entregue Pata de Ursangous - |cMC_FRIENDLY_Senani Coração Trovejante|r
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.58,59.98
    .accept 25 >>Aceite Paralisação nas Torres de Pedra - |cMC_FRIENDLY_Mastok Wrilehiss|r
    .req nivel=23
    .goto 1440,74.03,60.91
    .turnin -6482 >>Entregue Liberdade para Ruul! - |cMC_FRIENDLY_Yama Casco de Neve|r
    .goto 1440,69.94,71.1
    .turnin -6504 >>Entregue As páginas perdidas - |cMC_FRIENDLY_Gurda Marcafúria|r
    .req pronta=1
    .goto 1440,73.45,60.36
    .vendor >>Venda o lixo
step
    >>|cffffd100Sátiros Malmíscar|r
    >>A noroeste do Posto Machadada, os sátiros Malmíscar acampam na mata. Todo sátiro pode deixar cair chifres. Cuidado: Ladinos e Espreitadores das Sombras Malmíscar andam em furtividade e entram nas lutas sem aviso.
    .goto 1440,66.9,56.3,40,0
    .goto 1440,66.5,54.5,40,0
    .goto 1440,66.5,52.2,40,0
    .goto 1440,68.4,53.7,40,0
    .goto 1440,78.52,46.63,40,0
    .goto 1440,79.8,49.9,40,0
    .goto 1440,80.9,50.8,40,0
    .goto 1440,82.6,50.5,40,0
    .complete -6441,1 >>Colete |cMC_LOOT_Chifres de Sátiro|r (Assombrante Malmíscar, Devoto Vil Xaviano, Traidor Xaviano)
step
    .se turnedin,6383
    >>|cffffd100Shadumbra|r
    >>Shadumbra, uma pantera das sombras, ronda a mata em volta do {area:426=Raynewood Retreat}, a oeste do acampamento Malmíscar. A cabeça dela inicia a próxima missão de caça.
    .goto 1440,60.4,52.2,15,0
    .goto 1440,59.3,54,15,0
    .goto 1440,61.4,49.8,15,0
    .goto 1440,57.5,56.1,15,0
    .goto 1440,54.4,54.9,15,0
    .collect 16304,1 >>Colete |cMC_LOOT_Cabeça de Shadumbra|r (1)
    .accept 24 >>Aceite Cabeça de Shadumbra
    .req nivel=20;pre=6383;item=16304
step
    .se onquest,1195
    >>|cffffd100Irmãs Risonhas|r
    >>As Irmãs Risonhas, dríades, vagam pelo {area:426=Raynewood Retreat} em volta da mata de Shadumbra; uma delas deixa cair o Frasco Cinzelado de Zangan Casco de Pedra, o que pode exigir várias mortes.
    .goto 1440,59,56.1
    .collect 5867,1 >>Colete |cMC_LOOT_Frasco Cinzelado|r (1) |cff9a9a9a(Frasco Cinzelado, de uma Irmã Risonha)|r
step
    .se onquest,1195
    >>|cffffd100Poço Lunar do Vale Gris|r
    >>Ao sul de Raynewood, o poço lunar fica numa depressão a oeste do rio, difícil de ver da estrada; o {area:421=Mystral Lake} fica a oeste dele. Use o Frasco Cinzelado no poço lunar para enchê-lo.
    .goto 1440,60.2,72.9
    .complete -1195,1 >>Use |cMC_LOOT_Frasco Cinzelado|r |cff9a9a9a(Frasco Cinzelado, no Poço Lunar do Vale Gris)|r
    .use 5867
    .goto 1440,60.2,72.91
    .complete -1195,1 >>Colete |cMC_LOOT_Frasco Cinzelado Cheio|r (Poço Lunar do Vale Gris)
step
    >>|cffffd100Mareante|r
    >>De volta a sudoeste até o {area:421=Mystral Lake}. Mareante, uma elemental da água corrompida, flutua em volta da ilha do lago e debaixo d'água. Ela só deixa cair o Globo d'Água Conspurcado depois que você pegar Paralisação nas Torres de Pedra com Mastok Wrilehiss; o item inicia uma missão para o Posto Machadada.
    .goto 1440,46,70
    .collect 16408,1 >>Colete |cMC_LOOT_Globo d'Água Conspurcado|r (1)
    .accept 1918 >>Aceite O elemento conspurcado
    .req nivel=23;item=16408
step
    >>|cffffd100{area:421=Mystral Lake}|r
    >>Elementais da Água Contaminados flutuam pelas margens do lago; o gazebo fica na ilha, com vista para o posto avançado da Aliança.
    .goto 1440,45.9,69.6,40,0
    .goto 1440,47.5,71.2,40,0
    .goto 1440,47.8,69.1,39,0
    .goto 1440,46.8,67.4,24,0
    .goto 1440,48.8,72.3,32,0
    .goto 1440,49.9,70.1,40,0
    .complete -25,1 >>Mate |cMC_ENEMY_Elemental da Água Contaminado|r |cff9a9a9a(Debaixo d'água)|r
    .complete -25 >>Complete Paralisação nas Torres de Pedra
step
    .se turnedin,6383
    .se !onquest,23
    .se !turnedin,23
    >>|cffffd100Ursangous|r
    >>A oeste do Lago Mystral, Ursangous, um urso-pardo grande, vaga pelas {area:418=Ruins of Stardust}: agora a pata dele cai para você.
    .goto 1440,39.8,65.2
    .collect 16303,1 >>Colete |cMC_LOOT_Pata de Ursangous|r (1)
    .accept 23 >>Aceite Pata de Ursangous
    .req nivel=20;pre=6383;item=16303
step
    .se turnedin,6383
    .se !onquest,2
    .se !turnedin,2
    .se level,>=,30
    >>|cffffd100Garraguda|r
    >>No caminho de volta para o nordeste, rumo ao Posto Machadada: Garraguda ronda a mata a sudeste do Acampamento de Lenhadores Brado Guerreiro. A garra dela inicia a próxima missão de caça. Cuidado: Garraguda é uma sabre-da-noite de nível 31 e bate forte: puxe-a sozinha, longe dos Vanguardeiros.
    .goto 1440,75,70.1
    .collect 16305,1 >>Colete |cMC_LOOT_Garra de Garraguda|r (1)
    .accept 2 >>Aceite Garra de Garraguda
    .req nivel=20;pre=6383;item=16305
step
    .se onquest,23+24
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -23 >>Entregue Pata de Ursangous - |cMC_FRIENDLY_Senani Coração Trovejante|r
    .goto 1440,73.69,61.3
    .turnin -24 >>Entregue Cabeça de Shadumbra - |cMC_FRIENDLY_Senani Coração Trovejante|r
step
    .se onquest,2
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -2 >>Entregue Garra de Garraguda - |cMC_FRIENDLY_Senani Coração Trovejante|r
step
    .se turnedin,2
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -247 >>Entregue Caçada do Vale Gris terminada - |cMC_FRIENDLY_Senani Coração Trovejante|r
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.05,61.41
    .turnin -6441 >>Entregue Chifres de Sátiro
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.58,59.98
    .turnin -25 >>Entregue Paralisação nas Torres de Pedra - |cMC_FRIENDLY_Mastok Wrilehiss|r
step
    .se onquest,1918
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.58,59.98
    .turnin -1918 >>Entregue O elemento conspurcado - |cMC_FRIENDLY_Mastok Wrilehiss|r
    .goto 1440,73.58,59.98
    .accept 824 >>Aceite Je'neu da Harmonia Telúrica - |cMC_FRIENDLY_Mastok Wrilehiss|r
    .req nivel=23;pre=1918
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    .fly Zoram'gar Outpost,2897 >>Voe para {area:2897=Zoram'gar Outpost}
    .goto 1440,11.83,34.48
    .turnin -6621 >>Entregue O rei dos Torpeflora - |cMC_FRIENDLY_Karang Amakkar|r
step
    .se onquest,824
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    .goto 1440,11.52,34.3
    .turnin -824 >>Entregue Je'neu da Harmonia Telúrica - |cMC_FRIENDLY_Je'neu Sancrea|r
step
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    >>Voe para {area:1638=Thunder Bluff} a partir de Zoram'gar. Se você não tem a rota de voo de lá, voe para o {area:378=Camp Taurajo} e siga a pé para o norte por {zone:1412=Mulgore}.
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Orc Druid/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Troll Druid/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock/Undead Druid
    >>|cffffd100{area:17045=Skywatcher Plateau}|r
    >>O acampamento da Harmonia Telúrica e suas três missões ficam no alto de {area:17045=Skywatcher Plateau}, ao norte de {zone:1456=Thunder Bluff}. Voe para {zone:1456=Thunder Bluff} se você já tem a rota de voo de lá e desça por um elevador; senão, voe para {area:378=Camp Taurajo} e siga a pé para o norte por {zone:1412=Mulgore}; a seta então leva você em volta até o extremo norte do planalto e para cima dele.
    .goto 1412,40.6,22.2,20
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Orc Druid/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Troll Druid/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock/Undead Druid
    >>|cffffd100{area:17045=Skywatcher Plateau}|r
    .goto 1412,30.5,8.2,20
step
    >>|cffffd100A Harmonia Telúrica|r
    >>O acampamento da Harmonia Telúrica fica ao norte dos penhascos: Mazu'kon, Yorn Grimtotem e Muln Earthfury. Saindo de {zone:1456=Thunder Bluff}, desça por um elevador; vindo a pé de {area:378=Camp Taurajo}, siga ao norte, passando pelos penhascos.
    .goto 1412,32.43,20.03
    .accept 96260 >>Aceite Stronger than Steel - |cMC_FRIENDLY_Yorn Grimtotem|r
    .req nivel=23
    .goto 1412,32.5,20.6
    .accept 96241 >>Aceite Talkin' bout Toxins, Mon - |cMC_FRIENDLY_Mazu'kon|r
    .req nivel=23
    .goto 1412,33.34,22.48
    .accept 96259 >>Aceite Defending the Dead - |cMC_FRIENDLY_Muln Earthfury|r |cff9a9a9a(Muln Earthfury: The Broodmother vem depois que esta for entregue)|r
    .req nivel=23
step
    >>|cffffd100{area:17044=Gloomrise}: vá matando estes pelo caminho|r
    >>Ao norte do acampamento, aranhas infestam o cemitério em {area:17044=Gloomrise}. Use o Extrator de Toxinas de Mazu'kon nos Cadáveres Roídos; as Tecelãs deixam cair a Seda Cristalina. Broodmother Valraxx (30, elite) fica no extremo norte: deixe-a em paz, a menos que faça The Broodmother em grupo; o Pergaminho Sangrento dela inicia A Darker Truth.
    .goto 1412,33.1,13.8,40,0
    .goto 1412,32.7,10.9,40,0
    .goto 1412,35.7,12.4,40,0
    .goto 1412,34.8,10.1,32,0
    .goto 1412,33.6,7.9,40,0
    .complete -96260,1 >>Colete |cMC_LOOT_Seda Cristalina|r (Gloomrise Spinner) |cff9a9a9a(Seda Cristalina, das Tecelãs de Penumbrascente (Gloomrise Spinner))|r
    .goto 1412,33.5,13.8,40,0
    .goto 1412,33.2,17.1,40,0
    .goto 1412,34.9,11.6,40,0
    .goto 1412,32.6,10.7,40,0
    .goto 1412,36.3,13.1,40,0
    .goto 1412,34.7,9.9,38,0
    .goto 1412,33.8,8,40,0
    .complete -96259,2 >>Mate |cMC_ENEMY_Gloomrise Soldier|r
    .goto 1412,33.2,16,34,0
    .goto 1412,33.4,13.3,40,0
    .goto 1412,34.9,11.5,40,0
    .goto 1412,36.1,12.5,40,0
    .goto 1412,33.2,10,40,0
    .goto 1412,33.7,7.9,38,0
    .complete -96259,1 >>Mate |cMC_ENEMY_Gloomrise Hatchling|r
    .goto 1412,33.3,15.8,40,0
    .goto 1412,32.9,13.5,40,0
    .goto 1412,34.2,12,40,0
    .goto 1412,33.3,18.7,40,0
    .goto 1412,35.7,12.1,40,0
    .goto 1412,32.6,10.6,40,0
    .goto 1412,34.9,10.3,40,0
    .goto 1412,36.6,17.4,40,0
    .complete -96241,1 >>Colete |cMC_LOOT_Amostra de Toxina de Penumbrascente|r (Gnawed Corpse) |cff9a9a9a(Amostras de Toxina de Penumbrascente, dos Cadáveres Roídos (Gnawed Corpse))|r
step
    >>|cffffd100A Harmonia Telúrica|r
    >>Muln Earthfury só oferece The Broodmother depois que Defending the Dead for entregue.
    .goto 1412,32.43,20.03
    .turnin -96260 >>Entregue Stronger than Steel - |cMC_FRIENDLY_Yorn Grimtotem|r
    .goto 1412,32.49,20.64
    .turnin -96241 >>Entregue Talkin' bout Toxins, Mon - |cMC_FRIENDLY_Mazu'kon|r
    .goto 1412,33.34,22.48
    .turnin -96259 >>Entregue Defending the Dead - |cMC_FRIENDLY_Muln Earthfury|r
step
    .se group
    >>|cffffd100The Broodmother|r
    .goto 1412,33.34,22.48
    .accept 96261 >>Aceite The Broodmother - |cMC_FRIENDLY_Muln Earthfury|r
    .req nivel=23;pre=96259
step
    .se group
    >>|cffffd100Broodmother Valraxx|r
    >>Broodmother Valraxx fica na ponta norte de {area:17044=Gloomrise}; o Pergaminho Sangrento dela inicia A Darker Truth. Broodmother Valraxx é elite: é recomendado formar grupo.
    .goto 1412,33.74,6.77
    .complete -96261,1 >>Mate |cMC_ENEMY_Broodmother Valraxx|r
step
    .se group
    >>|cffffd100A Harmonia Telúrica|r
    >>De volta ao sul até o acampamento, depois suba até {zone:1456=Thunder Bluff} para o voo até o {area:378=Camp Taurajo}.
    .goto 1412,33.34,22.48
    .turnin -96261 >>Entregue The Broodmother - |cMC_FRIENDLY_Muln Earthfury|r
    .goto 1412,33.34,22.48
    .turnin -96294 >>Entregue A Darker Truth - |cMC_FRIENDLY_Muln Earthfury|r
    .req pronta=1
step << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    >>|cffffd100Instrutor de classe|r
    .goto 1456,22.46,14.87 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,25.08,14.54 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,25.41,15.63 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,22.22,19.07 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,76.28,27.59 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,57.76,85.4 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,59.18,86.49 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .trainer >>Treine suas magias de classe << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
step
    .se complete,1086
    >>|cffffd100Boticário Zaqueu|r
    >>Boticário Zaqueu fica em {area:2197=Pools of Vision}, as cavernas sob {area:1640=Spirit Rise}, a oeste de Tal.
    .goto 1456,22.94,20.88
    .turnin -1086 >>Entregue Aeroporto de máquinas voadoras - |cMC_FRIENDLY_Boticário Zaqueu|r
step
    .se onquest,1195+97538+1086
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    .goto 1456,47,49.8,20
step
    .se onquest,1195+97538+1086
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Entre em {area:1638=Thunder Bluff} por um elevador: Tal, o mestre de mantícoras, fica no platô central. Pegue a rota de voo dele se ainda não a tem.
    .goto 1456,46.99,49.66
    .fp Thunder Bluff,22 >>Aprenda a rota de voo: {area:1638=Thunder Bluff} - |cMC_FRIENDLY_Tal|r
step
    .se complete,1195
    >>|cffffd100Zangan Casco de Pedra|r
    >>Zangan Casco de Pedra fica a uma curta caminhada a leste de Tal.
    .goto 1456,55.26,51.16
    .turnin -1195 >>Entregue A Chama Sagrada - |cMC_FRIENDLY_Zangan Casco de Pedra|r
    .goto 1456,55.26,51.16
    .accept 1196 >>Aceite A Chama Sagrada - |cMC_FRIENDLY_Zangan Casco de Pedra|r |cff9a9a9a(Zangan Casco de Pedra: Rau Corta Montes em {area:484=Freewind Post}, mais adiante neste guia)|r
    .req nivel=20;pre=1195
step
    .se turnedin,1195
    .se available,1196,20,1195,,
    >>|cffffd100Zangan Casco de Pedra|r
    >>O frasco já está com Zangan Casco de Pedra: pegue A Chama Sagrada com ele, a uma curta caminhada a leste de Tal.
    .goto 1456,55.26,51.16
    .accept 1196 >>Aceite A Chama Sagrada - |cMC_FRIENDLY_Zangan Casco de Pedra|r |cff9a9a9a(Zangan Casco de Pedra: Rau Corta Montes em {area:484=Freewind Post}, mais adiante neste guia)|r
    .req nivel=20;pre=1195
step
    .se complete,97538
    >>|cffffd100Tah Casco Invernal|r
    >>Tah Casco Invernal fica ao lado de Zangan Casco de Pedra, a leste de Tal.
    .goto 1456,54.29,47.65
    .turnin -97538 >>Entregue Pigmento para tinta - |cMC_FRIENDLY_Tah Casco Invernal|r
step << Warrior
    .se money,>=,1000
    .se !skill,160,1,Two-Handed Maces
    >>|cffffd100Ansekhwa|r
    >>Já que está aqui: aprenda {spell:199=Two-Handed Maces} com Ansekhwa (10 pratas); arma de duas mãos é o jeito mais rápido de upar Guerreiro.
    .goto 1456,41.01,62.08
    .trainer >>Treine suas magias de classe
step
    >>|cffffd100Melor Casco de Pedra|r
    .goto 1456,61.16,80.28
    .accept 1131 >>Aceite Estalaço - |cMC_FRIENDLY_Melor Casco de Pedra|r
    .req nivel=20
step
    >>|cffffd100Voar para o {area:378=Camp Taurajo}|r
    .fly Camp Taurajo,378 >>Voe para {area:378=Camp Taurajo}
step
    >>|cffffd100Trapista Forjaço|r
    .goto 1413,45.06,57.68
    .accept 1153 >>Aceite Uma nova amostra de minério - |cMC_FRIENDLY_Trapista Forjaço|r
    .req nivel=25;pre=893
step << Shaman
    >>|cffffd100Salma|r
    >>A cabana de Salma fica na crista acima do bebedouro dos javatuscos, ao sul de {area:378=Camp Taurajo}, na estrada para {area:485=Great Lift}.
    .goto 1413,43.41,77.46
    .turnin -1534 >>Entregue O clamor da água - |cMC_FRIENDLY_Salma|r
    .goto 1413,43.41,77.46
    .accept 220 >>Aceite O clamor da Água - |cMC_FRIENDLY_Salma|r |cff9a9a9a(para Islen Vidente da Água, ao sul de {area:392=Ratchet}: próximo guia)|r
    .req nivel=20;pre=1534
step
    >>|cffffd100{area:485=Great Lift}|r
    >>Grish Pisa Léguas e Valente Chifre da Lua esperam no alto de {area:485=Great Lift}: a carta de Maggran é para Grish Pisa Léguas, e a mensagem de Moonhorn desce com você até {area:484=Freewind Post}.
    .goto 1441,31.92,21.97
    .turnin -5881 >>Entregue Chamando as reservas - |cMC_FRIENDLY_Grish Pisa Léguas|r
    .goto 1441,32.15,22.11
    .accept 4542 >>Aceite Mensagem para a Aldeia Vento Livre - |cMC_FRIENDLY_Valente Chifre da Lua|r |cff9a9a9a(Valente Chifre da Lua, no alto do elevador: Vigia do Rochedo Chifre Longo em {area:484=Freewind Post})|r
    .req nivel=23;fechada=4841
step
    >>|cffffd100O elevador de {area:484=Freewind Post}|r
    .goto 1441,44.9,48.9,20
step
    >>|cffffd100{area:484=Freewind Post}|r
    >>Desça de elevador e siga a estrada para leste pelos cânions até {area:484=Freewind Post}, uma aldeia tauren no alto das mesetas. O elevador dela fica no lado norte.
    .goto 1441,45,49.07
    .fp Freewind Post,30 >>Aprenda a rota de voo: {area:484=Freewind Post}
    .goto 1441,45.04,48.91
    .accept 4767 >>Aceite Mantícora - |cMC_FRIENDLY_Elu|r |cff9a9a9a(Elu, perto do mestre de mantícoras)|r
    .req nivel=25
    .goto 1441,44.63,50.2
    .accept 4821 >>Aceite Ovo alienígena - |cMC_FRIENDLY_Hagar Casco de Raio|r
    .req nivel=24
    .goto 1441,45.54,50.72
    .turnin -4542 >>Entregue Mensagem para a Aldeia Vento Livre - |cMC_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .goto 1441,45.54,50.72
    .accept 4841 >>Aceite Pacifique o Centauro - |cMC_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .req nivel=23
    .goto 1441,45.9,50.78
    .accept 5147 >>Aceite Procura-se: Arnak Temível Totem - |cMC_FRIENDLY_Pôster de Procura-se – Arnak Temível Totem|r |cff9a9a9a(O cartaz de procura-se ao lado do Vigia do Rochedo Chifre Longo do Rochedo)|r
    .req nivel=25
step
    .se onquest,1196
    >>|cffffd100Rau Corta Montes|r
    >>Rau Corta Montes fica em {area:484=Freewind Post}: o frasco cheio de Zangan Casco de Pedra é para ele.
    .goto 1441,46.06,51.6
    .turnin -1196 >>Entregue A Chama Sagrada - |cMC_FRIENDLY_Rau Corta Montes|r
    .goto 1441,46.06,51.6
    .accept 1197 >>Aceite A Chama Sagrada - |cMC_FRIENDLY_Rau Corta Montes|r |cff9a9a9a(Rau Corta Montes: o Braseiro Antigo em {area:1557=Splithoof Hold}, entre os acampamentos Galath)|r
    .req nivel=20;pre=1196
step
    >>|cffffd100Ovo alienígena|r
    >>Desça de elevador. O ovo está num ninho no fundo do cânion em um de três lugares: a sudeste das mesetas (52.3,55.2), a leste (56.4,50.4) ou a sudoeste (37.6,56.1).
    .goto 1441,37.51,56.17,8,0
    .goto 1441,52.21,55.21,8,0
    .goto 1441,56.23,50.37,8,0
    .complete -4821,1 >>Colete |cMC_LOOT_Ovo Alienígena|r (Ovo Alienígena)
step
    >>|cffffd100Centauros Galath|r
    >>Os acampamentos Galath enchem o cânion ao norte da Aldeia Vento Livre; Batedores, Cavalgantes e Ventilhãs dividem todos os acampamentos. Um Mensageiro Galath solitário percorre um longo caminho entre os acampamentos: se você o encontrar, mate-o; o bilhete dele inicia uma missão para o {area:2237=Whitereach Post}. Não espere por ele.
    .goto 1441,45.7,43.2,15,0
    .goto 1441,45.7,40.1,15,0
    .goto 1441,47.5,41.6,15,0
    .goto 1441,43.6,40.5,15,0
    .goto 1441,43.2,37.4,18,0
    .goto 1441,40.4,35.7,40,0
    .complete -4841,1 >>Mate |cMC_ENEMY_Batedor Galath|r
    .goto 1441,46.5,40.9,35,0
    .goto 1441,48.2,40.9,23,0
    .goto 1441,44.2,40,40,0
    .goto 1441,41.7,37.6,31,0
    .goto 1441,40,37.6,40,0
    .complete -4841,2 >>Mate |cMC_ENEMY_Cavalgante Galath|r
    .goto 1441,46.6,41.2,15,0
    .goto 1441,44.8,40.6,40,0
    .goto 1441,48.5,41.1,25,0
    .goto 1441,43.7,36.4,40,0
    .goto 1441,42.1,38.6,40,0
    .goto 1441,41.6,40.8,31,0
    .goto 1441,40.8,35.7,15,0
    .goto 1441,39.1,37.9,15,0
    .complete -4841,3 >>Mate |cMC_ENEMY_Ventilhã Galath|r
step
    .se onquest,1197
    >>|cffffd100{area:1557=Splithoof Hold}|r
    >>A uma curta caminhada ao norte dos acampamentos Galath, a caverna de {area:1557=Splithoof Hold} desce até a câmara mais funda, onde arde o Braseiro Antigo. Use o Frasco Cinzelado Cheio nele e saqueie o Casco Fendido na hora: a chama só fica apagada por pouco tempo e, se reacender, o frasco já era. Depois siga a leste até a meseta de Dorn Espreitaprados.
    .goto 1441,42,31.5
    .complete -1197,1 >>Use |cMC_LOOT_Frasco Cinzelado Cheio|r |cff9a9a9a(Frasco Cinzelado Cheio, no Braseiro Antigo)|r
    .use 5868
    .goto 1441,42,31.5
    .complete -1197,1 >>Colete |cMC_LOOT_Casco Fendido|r (Braseiro Antigo) |cff9a9a9a(Casco Fendido, do Braseiro Antigo)|r
step
    >>|cffffd100Dorn Espreitaprados|r
    >>Dorn Espreitaprados fica no topo de um platô a leste dos acampamentos Galath. Aceitar a Teste da Fé dele o coloca num penhasco alto bem a oeste: siga a trilha de pedra até o fim das tábuas e salte dali, e você cai em segurança. Salte de qualquer outro ponto e você cai até a morte.
    .goto 1441,53.86,41.61
    .accept 1149 >>Aceite Teste da Fé - |cMC_FRIENDLY_Dorn Espreitaprados|r |cff9a9a9a(Dorn Espreitaprados, no subterrâneo)|r
    .req nivel=25
    .goto 1441,26.43,32.93
    .complete -1149 >>Complete Teste da Fé |cff9a9a9a(o fim das tábuas)|r
    .goto 1441,53.86,41.61
    .turnin -1149 >>Entregue Teste da Fé - |cMC_FRIENDLY_Dorn Espreitaprados|r
    .goto 1441,53.86,41.61
    .accept 1150 >>Aceite Teste de resistência - |cMC_FRIENDLY_Dorn Espreitaprados|r |cff9a9a9a(Dorn Espreitaprados: Grenka Sangrunhidos, no covil das harpias a oeste do posto)|r
    .req nivel=25;pre=1149
    >>Teste de resistência (Grenka Sangrunhidos, 31) fica para a próxima visita a Ventolivre, por volta do nível 30: guarde-a.
step
    >>|cffffd100{area:484=Freewind Post}|r
    .goto 1441,45.54,50.72
    .turnin -4841 >>Entregue Pacifique o Centauro - |cMC_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .goto 1441,45.54,50.72
    .accept 5064 >>Aceite Espiando os Temível Totem - |cMC_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .req nivel=24;pre=4841
    .goto 1441,44.63,50.2
    .turnin -4821 >>Entregue Ovo alienígena - |cMC_FRIENDLY_Hagar Casco de Raio|r
    .goto 1441,44.63,50.2
    .accept 4865 >>Aceite Selva da serpente - |cMC_FRIENDLY_Hagar Casco de Raio|r
    .req nivel=24;pre=4821
    .goto 1441,45.96,51.44
    .home 484 >>Defina sua Pedra de Regresso: {area:484=Freewind Post}
    .goto 1441,46.06,51.57
    .accept 98070 >>Aceite Stop the Screeching - |cMC_FRIENDLY_Jandia|r
    .req nivel=25
    .goto 1441,46.06,51.57
    .accept 98069 >>Aceite Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r
    .req nivel=25
step
    .se complete,1197
    >>|cffffd100Rau Corta Montes|r
    .goto 1441,46.06,51.6
    .turnin -1197 >>Entregue A Chama Sagrada - |cMC_FRIENDLY_Rau Corta Montes|r
step
    >>|cffffd100{area:2097=Darkcloud Pinnacle}|r
    >>A oeste da Aldeia Vento Livre, os acampamentos Temível Totem abaixo do {area:2097=Darkcloud Pinnacle}. Os Bilhetes Secretos estão em Baús de Documentos nos acampamentos sudeste, sudoeste e noroeste.
    .goto 1441,39.3,41.5
    .complete -5064,3 >>Interaja com |cMC_PICK_Baú de Documentos|r |cff9a9a9a(Baú de Documentos, acampamento sudeste)|r
    .goto 1441,33.8,40
    .complete -5064,2 >>Interaja com |cMC_PICK_Baú de Documentos|r |cff9a9a9a(Baú de Documentos, acampamento sudoeste)|r
    .goto 1441,31.8,32.6
    .complete -5064,1 >>Interaja com |cMC_PICK_Baú de Documentos|r |cff9a9a9a(Baú de Documentos, acampamento noroeste)|r
step
    .se level,<,28
    >>|cffffd100Nível 28|r
    >>Abaixo do 28? Os Temível Totem destes acampamentos (25-28) são do nível certo: mate mais alguns antes de subir até Lakota Cantéolo. Se já passou disso, esta etapa se pula sozinha. Ou, em grupo, faça a masmorra {area:2797=Blackfathom Deeps}.
    .goto 1441,35.1,31.4,19,0
    .goto 1441,33,27.2,15,0
    .goto 1441,33.9,36.3,40,0
    .goto 1441,38.1,35.3,16,0
    .goto 1441,34.5,38.6,33,0
    .xp 28 >>Alcance o nível 28 |cff9a9a9a(mate Pisoteadora Temível Totem até subir)|r
step
    >>|cffffd100Lakota Cantéolo|r
    >>Aviso de desvio em {area:485=Great Lift}: a seta pode errar a trilha que sobe até {area:2097=Darkcloud Pinnacle}. Se estiver no fundo do cânion, siga a trilha e as pontes de corda até {area:2097=Darkcloud Pinnacle}. Arnak Temível Totem (29) fica entre os guardas: limpe os guardas e depois Arnak Temível Totem.
    .goto 1441,38.1,26.9
    .complete -5147,1 >>Colete |cMC_LOOT_Casco de Arnak|r (Arnak Temível Totem)
step
    >>|cffffd100Escolte Lakota Cantéolo|r
    >>Lakota Cantéolo está presa ao lado de onde Arnak Temível Totem estava: liberte-a e proteja-a na descida; emboscadores Temível Totem atacam no caminho.
    .goto 1441,37.95,26.45
    .accept 4904 >>Aceite Liberdade, liberdade - |cMC_FRIENDLY_Lakota Cantéolo|r
    .req nivel=25
    .complete -4904 >>Complete Liberdade, liberdade
step
    >>|cffffd100{area:482=Highperch}|r
    >>A oeste do Posto Confinalvo as mantícoras fazem ninho nos penhascos de {area:482=Highperch}; os ovos ficam nos ninhos. Cuidado: mantícoras de nível 28-29 voam por cima e podem ser puxadas sem aviso. Um grupo de três mantícoras pode emboscar você depois que passar o primeiro pilar lá embaixo. Os Patriarcas (30-31) e o raro Rasgacoração (32) também fazem ninho aqui: contorne-os.
    .goto 1441,8.52,35.03,8,0
    .goto 1441,9.28,35.4,8,0
    .goto 1441,9.47,34.49,8,0
    .goto 1441,10.01,39.5,8,0
    .goto 1441,10.13,35.22,8,0
    .goto 1441,10.14,32.88,8,0
    .goto 1441,10.55,36.68,8,0
    .goto 1441,10.55,38.35,8,0
    .complete -4767,1 >>Colete |cMC_LOOT_Ovo de Mantícora de Alcândora|r (Ovo de Mantícora de Alcândora)
step
    >>|cffffd100Escolte Pae'ka Monte Veloz|r
    >>Pae'ka Monte Veloz espera no lado leste dos ninhos: liberte-o e mantenha-o vivo no caminho de volta para {area:2237=Whitereach Post}.
    .goto 1441,17.79,40.59
    .accept 4770 >>Aceite Vínculo fraterno - |cMC_FRIENDLY_Pae'ka Monte Veloz|r
    .req nivel=25
    .complete -4770 >>Complete Vínculo fraterno
step
    >>|cffffd100{area:2237=Whitereach Post}|r
    .goto 1441,21.32,32.37
    .turnin -4770 >>Entregue Vínculo fraterno - |cMC_FRIENDLY_Motega Barba de Fogo|r
    .goto 1441,21.32,32.37
    .turnin -4865 >>Entregue Selva da serpente - |cMC_FRIENDLY_Motega Barba de Fogo|r
    .goto 1441,21.32,32.37
    .accept 5062 >>Aceite Fogo sagrado - |cMC_FRIENDLY_Motega Barba de Fogo|r
    .req nivel=24;pre=4865
step
    .se onquest,4881+4966
    >>|cffffd100Kanati Nuvem Cinzenta|r
    >>Só se Mensageiro Galath tiver soltado o plano dele para você: Kanati Nuvem Cinzenta fica em {area:2237=Whitereach Post}.
    .goto 1441,21.3,32.26
    .turnin -4881 >>Entregue Plano de assassinato - |cMC_FRIENDLY_Kanati Nuvem Cinzenta|r
    .goto 1441,21.3,32.26
    .accept 4966 >>Aceite Proteja Kanati Nuvem Cinzenta - |cMC_FRIENDLY_Kanati Nuvem Cinzenta|r
    .req nivel=23;pre=4881
step
    .se group
    >>|cffffd100Vizlo Limpajunta|r
    .goto 1441,21.32,32.49
    .accept 5151 >>Aceite Dispositivo hipercapacitador - |cMC_FRIENDLY_Vizlo Limpajunta|r
    .req nivel=24
step
    .se group
    >>|cffffd100Dispositivo hipercapacitador|r
    >>São monstros elite: vale a pena formar grupo, procure gente para ir junto. Pantera Enfurecida é elite de nível 30: a maioria das classes encara sozinha no nível 32, mas talvez você precise de ajuda. Se estiver sozinho, pule.
    .goto 1441,22.8,24.6
    .complete -5151,1 >>Colete |cMC_LOOT_Dispositivo Hipercapacitador|r (Pantera Enfurecida)
step
    .se onquest,4966
    >>|cffffd100{area:2237=Whitereach Post}|r
    .goto 1441,21.25,32.06
    .complete -4966 >>Complete Proteja Kanati Nuvem Cinzenta |cff9a9a9a(Mate o Assassino Galath que vem atrás de Kanati Nuvem Cinzenta)|r
step
    .se onquest,4966
    >>|cffffd100{area:2237=Whitereach Post}|r
    .goto 1441,21.18,31.96
    .turnin -4966 >>Entregue Proteja Kanati Nuvem Cinzenta - |cMC_FRIENDLY_Kanati Nuvem Cinzenta|r
step
    .se group
    >>|cffffd100Vizlo Limpajunta|r
    .goto 1441,21.32,32.49
    .turnin -5151 >>Entregue Dispositivo hipercapacitador - |cMC_FRIENDLY_Vizlo Limpajunta|r
step
    .goto 1441,17.24,22.17,25,0
    .goto 1441,14.98,31.92,29,0
    .complete -1131,1 >>Colete |cMC_LOOT_Costela do Estalaço|r (Estalaço)
    .goto 1441,12.2,18.2,40,0
    .goto 1441,55.7,47.3,40,0
    .goto 1441,60.9,58.8,40,0
    .goto 1441,67.5,60.1,40,0
    .goto 1441,65.2,48.2,40,0
    .complete -1153,1 >>Colete |cMC_LOOT_Amostra Não Refinada de Minério|r (Topógrafo Britanapa, Escavador Britanapa, Quiproquó)
step
    >>|cffffd100Agave Incendia|r
    .goto 1441,33.29,32.94,8,0
    .goto 1441,33.31,33.45,8,0
    .goto 1441,33.36,33.93,8,0
    .goto 1441,33.59,34.16,8,0
    .goto 1441,34.56,34.07,8,0
    .goto 1441,34.82,34.82,8,0
    .goto 1441,34.89,33.28,8,0
    .goto 1441,35.49,33.9,8,0
    .complete -5062,1 >>Colete |cMC_LOOT_Agave Incendia|r (Agave Incendia)
step
    >>|cffffd100{area:487=Roguefeather Den}|r
    .goto 1441,27.3,47.7,29,0
    .goto 1441,27.9,50.5,29,0
    .goto 1441,26.7,52.8,27,0
    .goto 1441,26.9,55.6,15,0
    .complete -98070,2 >>Mate |cMC_ENEMY_Plumerrante Guinchadora|r
    .goto 1441,26.6,53.2,40,0
    .goto 1441,26.3,56,15,0
    .complete -98070,3 >>Mate |cMC_ENEMY_Arauto do Vento Guinchador|r
    .goto 1441,26.5,52.3,15,0
    .goto 1441,26.4,55.3,20,0
    .goto 1441,28.1,48.4,28,0
    .complete -98070,1 >>Mate |cMC_ENEMY_Harpia Guinchadora|r
    .goto 1441,25.82,52.44,8,0
    .goto 1441,25.87,55.65,8,0
    .goto 1441,26.05,56,8,0
    .goto 1441,26.06,54.82,8,0
    .goto 1441,26.15,52.36,8,0
    .goto 1441,26.23,55.46,8,0
    .goto 1441,26.4,52.19,8,0
    .goto 1441,26.41,52.99,8,0
    .complete -98069,1 >>Colete |cMC_LOOT_Suprimentos de Vento Livre Roubados|r (Stolen Freewind Supplies) |cff9a9a9a(Stolen Freewind Supplies, no chão em volta do covil)|r
step
    >>|cffffd100{area:484=Freewind Post}|r
    >>De volta para o leste, até {area:484=Freewind Post}.
    .goto 1441,44.82,49.12
    .turnin -4767 >>Entregue Mantícora - |cMC_FRIENDLY_Elu|r
    .goto 1441,45.54,50.72
    .turnin -5147 >>Entregue Procura-se: Arnak Temível Totem - |cMC_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .goto 1441,45.54,50.72
    .turnin -5064 >>Entregue Espiando os Temível Totem - |cMC_FRIENDLY_Vigia do Rochedo Chifre Longo|r
    .goto 1441,45.96,51.54
    .turnin -4904 >>Entregue Liberdade, liberdade - |cMC_FRIENDLY_Thalia Couro Âmbar|r
    .goto 1441,46.06,51.57
    .turnin -98070 >>Entregue Stop the Screeching - |cMC_FRIENDLY_Jandia|r
    .goto 1441,46.06,51.57
    .turnin -98069 >>Entregue Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r
step
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step
    >>|cffffd100Melor Casco de Pedra|r
    .goto 1456,61.19,80.58
    .turnin -1131 >>Entregue Estalaço - |cMC_FRIENDLY_Melor Casco de Pedra|r
step
    >>|cffffd100Magatha Temível Totem|r
    .goto 1456,69.94,31.29
    .turnin -5062 >>Entregue Fogo sagrado - |cMC_FRIENDLY_Magatha Temível Totem|r
step
    >>|cffffd100Voar para o {area:378=Camp Taurajo}|r
    .fly Camp Taurajo,378 >>Voe para {area:378=Camp Taurajo}
step
    >>|cffffd100Trapista Forjaço|r
    .goto 1413,45.06,57.68
    .turnin -1153 >>Entregue Uma nova amostra de minério - |cMC_FRIENDLY_Trapista Forjaço|r
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/30-40/01-hillsbrad-foothills
#levels 29-31
#name 29-31 {zone:1424=Hillsbrad Foothills}
#group Magrão Community
#next P:horde/30-40/02-thousand-needles

step
    .se turnedin,1153
    >>|cffffd100Mestre de voo de {area:378=Camp Taurajo}|r
    .goto 1413,44.4,59.1,20
step << Shaman
    >>|cffffd100{area:392=Ratchet}|r
    .fly Ratchet,392 >>Voe para {area:392=Ratchet}
    .goto 1413,65.77,43.76
    .turnin -220 >>Entregue O clamor da Água - |cMC_FRIENDLY_Islen Vidente da Água|r
    .goto 1413,65.77,43.76
    .accept 63 >>Aceite Clamor da água - |cMC_FRIENDLY_Islen Vidente da Água|r
    .req nivel=20;pre=220
step << Shaman
    >>|cffffd100Voe para a Encruzilhada|r
    .fly Crossroads, >>Voe para Crossroads
step << Warrior/Paladin/Hunter/Rogue/Priest/Mage/Warlock/Druid
    >>|cffffd100Voe para a Encruzilhada|r
    .fly Crossroads, >>Voe para Crossroads
step
    .se level,>=,29
    >>|cffffd100Korran|r
    .goto 1413,51.03,29.57
    .accept 1145 >>Aceite O enxame se adensa - |cMC_FRIENDLY_Korran|r |cff9a9a9a(Korran: para Belgrom Pedramalho em {zone:1454=Orgrimmar})|r
    .req nivel=29
step
    >>|cffffd100Voe para {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step << Skyborne
    >>|cffffd100Thrall|r
    >>Thrall espera na Fortaleza Grommash, em Valley of Wisdom.
    .goto 1454,31.82,37.79
    .turnin -93739 >>Entregue Explorando a Horda - |cMC_FRIENDLY_Thrall|r
    .req pronta=1
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Treinar|r
    >>Treine seus novos feitiços.
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,42.77,51.38 << Rogue
    .goto 1454,47.91,46.15 << Warlock
    .goto 1454,38.3,85.65 << Mage
    .goto 1454,35.72,86.9 << Priest
    .goto 1454,66.25,18.6 << Hunter
    .goto 1454,79.6,31.34 << Warrior
    .trainer >>Treine suas magias de classe
step
    .se onquest,1145
    >>|cffffd100Belgrom Pedramalho|r
    >>Belgrom Pedramalho fica em Valley of Honor, no caminho para o portão principal.
    .goto 1454,74.9,34.28
    .turnin -1145 >>Entregue O enxame se adensa - |cMC_FRIENDLY_Belgrom Pedramalho|r
    .goto 1454,74.9,34.28
    .accept 1146 >>Aceite O enxame se adensa - |cMC_FRIENDLY_Belgrom Pedramalho|r |cff9a9a9a(para Moktar Krin em {area:439=Shimmering Flats}, no próximo guia)|r
    .req nivel=29;pre=1145
step
    >>|cffffd100Zepelim para {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step << Paladin
    >>|cffffd100Garen Largo|r
    >>Garen Largo treina Paladinos em {zone:1458=Undercity}.
    .goto 1458,47.36,15.24 << Paladin
    .trainer >>Treine suas magias de classe
step << Shaman
    >>|cffffd100Mestre de voo de {zone:1458=Undercity}|r
    .goto 1458,63.1,48.3,20
step << Shaman
    >>|cffffd100Braseiro da Fonteterna|r
    >>Voe para {area:228=Sepulcher}. Braseiro da Fonteterna fica no morro logo a sudoeste dela: derrote a Manifestação Corrompida da Água ao lado, coloque as braçadeiras dela no braseiro, fale com Manifestação Menor da Água e guarde o Estilhaço de Água para Islen Vidente da Água. Siga voando para {area:272=Tarren Mill} a partir de {area:228=Sepulcher}.
    .fly The Sepulcher,228 >>Voe para {area:228=The Sepulcher}
    .goto 1421,38.5,44.4
    .complete -63,1 >>Use |cMC_LOOT_Sapta da Água|r |cff9a9a9a(Sapta da Água: beba junto à pedra erguida para ver o elemental)|r
    .use 6637
    .goto 1421,38.78,44.26
    .complete -63,1 >>Colete |cMC_LOOT_Braçadeiras da Manifestação Corrupta|r (Manifestação Menor Corrompida da Água)
    .goto 1421,38.15,44.62
    .turnin -63 >>Entregue Clamor da água - |cMC_FRIENDLY_Braseiro da Fonteterna|r
    .goto 1421,38.15,44.62
    .accept 100 >>Aceite O clamor da Água - |cMC_FRIENDLY_Braseiro da Fonteterna|r
    .req nivel=20;pre=63
    .goto 1421,38.65,44.55
    .turnin -100 >>Entregue O clamor da Água - |cMC_FRIENDLY_Manifestação Menor da Água|r
    .goto 1421,38.65,44.55
    .accept 96 >>Aceite Clamor da água - |cMC_FRIENDLY_Manifestação Menor da Água|r |cff9a9a9a(para Islen Vidente da Água, próximo guia)|r
    .req nivel=20;pre=100
step << Shaman
    >>|cffffd100Voe para {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Voe para {area:272=Tarren Mill}
step << Warrior/Paladin/Hunter/Rogue/Priest/Mage/Warlock/Druid
    >>|cffffd100Voe para {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Voe para {area:272=Tarren Mill}
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>O cartaz de Perigo! fica perto da estalagem; Boticário Lindolfo fica lá dentro. Cristóvão Casaqueiro, o cozinheiro perto da estalagem, quer carne de tartaruga e vende os temperos para ela.
    .goto 1424,62.47,19.72
    .accept 567 >>Aceite Perigo! - |cMC_FRIENDLY_Perigo!|r |cff9a9a9a(Perigo!, o cartaz perto da estalagem)|r
    .req nivel=19
    .goto 1424,61.41,19.09
    .accept 509 >>Aceite Elixir da Agonia - |cMC_FRIENDLY_Boticário Lindolfo|r |cff9a9a9a(Boticário Lindolfo, lá dentro)|r
    .req nivel=24
    .goto 1424,62.16,19.17
    .accept 7321 >>Aceite Caldo reconfortante de tartaruga - |cMC_FRIENDLY_Cristóvão Casaqueiro|r |cff9a9a9a(Cristóvão Casaqueiro: Caldo reconfortante de tartaruga, as Mordedoras do rio ao sul da cidade)|r
    .req nivel=28;fechada=555;prof=185:1:Cooking
    .goto 1424,62.16,19.17
    .collect 3713,1 >>Colete |cMC_LOOT_Temperos Reconfortantes|r (1) |cff9a9a9a(Temperos Reconfortantes, de Cristóvão Casaqueiro)|r
step
    .se !turnedin,528
    >>|cffffd100Alta-executora Darthalia|r
    .goto 1424,62.34,20.11
    .accept 527 >>Aceite A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .req nivel=19
step
    .se !turnedin,498
    >>|cffffd100Krusk|r
    >>Krusk quer os dois batedores dele libertados de {area:275=Durnholde Keep}.
    .goto 1424,63.07,20.63
    .accept 498 >>Aceite O resgate - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, lá dentro)|r
    .req nivel=17
step
    .se !turnedin,528
    >>|cffffd100{area:286=Hillsbrad Fields}|r
    >>Para oeste, passando as colinas, até as fazendas a leste da cidade de {area:287=Hillsbrad}. Fazendeiro Raí cuida do campo junto à casa de fazenda do norte, Fazendeiro Pegaz do que fica mais a sudeste; Lavradores e Fazendeiros estão por toda parte. Cuidado: Guardas do Kirin Tor (55) patrulham os campos e estradas de {area:287=Hillsbrad} e atacam a Horda: fique de olho neles e saia do caminho deles.
    .goto 1424,35.3,41,40,0
    .goto 1424,35,38,15,0
    .goto 1424,34.9,45.9,38,0
    .goto 1424,33,35.2,40,0
    .goto 1424,30.9,37.6,40,0
    .complete -527,1 >>Mate |cMC_ENEMY_Fazendeiro de Eira dos Montes|r
    .goto 1424,35.1,40.7,40,0
    .goto 1424,35.2,38,15,0
    .goto 1424,32.5,35.6,28,0
    .goto 1424,30.7,37.7,40,0
    .complete -527,2 >>Mate |cMC_ENEMY_Lavrador de Eira dos Montes|r
    .goto 1424,33.22,34.76
    .complete -527,3 >>Mate |cMC_ENEMY_Fazendeiro Raí|r
    .goto 1424,35.2,38
    .complete -527,4 >>Mate |cMC_ENEMY_Fazendeiro Pegaz|r
step
    .se !turnedin,528
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Volte para leste até {area:272=Tarren Mill}.
    .goto 1424,62.12,20.32
    .turnin -527 >>Entregue A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 528 >>Aceite A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .req nivel=19;pre=527
step
    .se !turnedin,528
    >>|cffffd100Camponeses de Eira dos Montes|r
    >>De volta aos campos: os Camponeses trabalham ao sul das casas de fazenda. Cuidado: um camponês em fuga que chega à prefeitura pode trazer reforços; lentidões ou enraizamentos impedem que eles escapem.
    .goto 1424,35,46,40,0
    .goto 1424,30.2,41.7,40,0
    .complete -528,1 >>Mate |cMC_ENEMY_Camponês de Eira dos Montes|r
step
    .se !turnedin,528
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.12,20.32
    .turnin -528 >>Entregue A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
step
    .se !turnedin,529
    >>|cffffd100Alta-executora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 529 >>Aceite A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .req nivel=19;pre=528
step
    .se !turnedin,498
    >>|cffffd100{area:275=Durnholde Keep}|r
    >>A sudeste de Tarren Mill. Drull e Tog'thar estão acorrentados nas construções do pátio da fortaleza, e cada cadeado precisa da sua chave: Carcereiro Elton carrega a Chave de Ouro Desluzido para o de Drull, Carcereiro Mairo a Chave de Ouro Lustroso para o de Tog'thar, ambos na fortaleza. Mate-os primeiro e depois abra os dois cadeados.
    .goto 1424,75.29,41.73,8,0
    .goto 1424,79.6,41.83,8,0
    .collect 3467,1 >>Colete |cMC_LOOT_Chave de Ouro Desluzido|r (1) |cff9a9a9a(Chave de Ouro Desluzido, de Carcereiro Elton)|r
    .goto 1424,78,40.16
    .collect 3499,1 >>Colete |cMC_LOOT_Chave de Ouro Lustroso|r (1) |cff9a9a9a(Chave de Ouro Lustroso, de Carcereiro Mairo)|r
    .goto 1424,79.79,39.65
    .complete -498,2 >>Interaja com |cMC_PICK_Bola e Corrente Trancada|r |cff9a9a9a(Bola e corrente de Tog'thar)|r
    .goto 1424,75.33,41.5
    .complete -498,1 >>Interaja com |cMC_PICK_Bola e corrente presas|r |cff9a9a9a(Bola e corrente de Drull)|r
step
    .se !turnedin,498
    >>|cffffd100Krusk|r
    >>De volta a {area:272=Tarren Mill}.
    .goto 1424,63.35,20.75
    .turnin -498 >>Entregue O resgate - |cMC_FRIENDLY_Krusk|r
step
    >>|cffffd100O rio ao sul de {area:272=Tarren Mill}: vá matando estes pelo caminho|r
    .goto 1424,68.04,28.74,20,0
    .goto 1424,65.9,37.8,40,0
    .goto 1424,59.37,45.14,15,0
    .goto 1424,56.4,49.5,20,0
    .goto 1424,68.4,18.2,40,0
    .goto 1424,72.62,7.61,24,0
    .goto 1424,75.37,3.89,40,0
    .complete -7321,1 >>Colete |cMC_LOOT_Carne de Tartaruga|r (Mordelisca) |cff9a9a9a(Carne de Tartaruga, das Mordedoras)|r
    .req prof=185:1:Cooking
step
    >>|cffffd100Cogumelos Fuçalama|r
    >>Ao sul da curva do rio, os gnolls Focinho-de-lama (26-28) acampam nas colinas acima de {area:290=Dun Garok}; as flores crescem entre as tendas deles. Os Xamãs curam e chamam os companheiros: puxe-os primeiro.
    .goto 1424,64.2,61.4
    .complete -509,1 >>Colete |cMC_LOOT_Cogumelos Fuçalama|r (Cogumelo Fuçalama)
step
    >>|cffffd100Ao norte da Costa Sul|r
    >>Das flores, volte ao norte ao longo do rio e depois a oeste até a cidade de {area:287=Hillsbrad}, bem ao norte de {area:271=Southshore} (os guardas de lá são nível 55).
    .goto 1424,60,42,20
step
    .se !turnedin,529
    >>|cffffd100A ferraria|r
    >>Para o oeste, atravessando os contrafortes, até a vila de {area:287=Hillsbrad}: a ferraria fica no meio dela. Ferreiro Verrintão e os aprendizes dele trabalham na forja; o Carregamento de Ferro está empilhado ao lado. Cidadão Urbano anda pelo lado oeste da vila; Fazendeira Kalaba trabalha no campo a sudeste da vila.
    .goto 1424,32.11,44.42
    .complete -529,1 >>Mate |cMC_ENEMY_Ferreiro Verrintão|r
    .goto 1424,31.61,44.48
    .complete -529,2 >>Mate |cMC_ENEMY_Ferreiro Aprendiz de Eira dos Montes|r
    .goto 1424,32,45.5
    .complete -529,3 >>Colete |cMC_LOOT_Carregamento de Ferro|r (Carregamento de Ferro) |cff9a9a9a(Lá dentro)|r
    .goto 1424,30.6,40.5
    .complete -567,2 >>Mate |cMC_ENEMY_Cidadão Urbano|r |cff9a9a9a(Cidadão Urbano, no lado oeste da vila)|r
    .goto 1424,35.88,46.57
    .complete -567,4 >>Mate |cMC_ENEMY_Fazendeira Kalaba|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Volte para leste até {area:272=Tarren Mill}.
    .goto 1424,62.12,20.32
    .turnin -529 >>Entregue A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 532 >>Aceite A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .req nivel=19;pre=529
    .goto 1424,61.41,19.09
    .turnin -509 >>Entregue Elixir da Agonia - |cMC_FRIENDLY_Boticário Lindolfo|r
    .goto 1424,61.41,19.09
    .accept 513 >>Aceite O elixir da agonia - |cMC_FRIENDLY_Boticário Lindolfo|r |cff9a9a9a(para Mestre-boticário Faranello, na parada em {zone:1458=Undercity} no fim deste guia)|r
    .req nivel=24;pre=509
    .goto 1424,63.72,19.56
    .accept 552 >>Aceite Uma vingança para Helcolar - |cMC_FRIENDLY_Noviço Trevando|r |cff9a9a9a(Noviço Trevando, na vila: Bastão de Helcolar, dos yetis no caminho para a prefeitura)|r
    .req nivel=29
    .goto 1424,62,19.75
    .accept 546 >>Aceite Lembrancinhas da morte - |cMC_FRIENDLY_Necroguarda Sandoval|r
    .req nivel=20;pre=527
step
    >>|cffffd100Bastão de Helcolar|r
    >>A oeste da Serraria Tarren, os Yetis das Cavernas e Yetis Ferozes (30-32) enchem {area:277=Foothill Caverns}, nas colinas; cerca de um em cada dezesseis carrega o bastão. Fique nessas cavernas: os Yetis das Montanhas e Yetis Gigantes (32-34) da caverna mais ao norte também o carregam, mas eles batem forte e vêm em pares.
    .goto 1424,44.5,29.4
    .complete -552,1 >>Colete |cMC_LOOT_Bastão de Helcolar|r (Yeti das Cavernas, Yeti Feroz, Yeti Gigante)
step
    >>|cffffd100Prefeitura|r
    .goto 1424,32.06,42.43
    .complete -532,2 >>Mate |cMC_ENEMY_Conselheiro de Eira dos Montes|r
    .goto 1424,29.73,41.75
    .complete -532,3 >>Interaja com |cMC_PICK_Proclamação de Eira dos Montes|r |cff9a9a9a(Proclamação de Eira dos Montes, lá dentro)|r
    .goto 1424,29.52,41.53
    .complete -532,4 >>Colete |cMC_LOOT_Cartório de Eira dos Montes|r (Cartório de Eira dos Montes) |cff9a9a9a(Lá dentro)|r
    .goto 1424,29.51,42.41
    .complete -567,1 >>Mate |cMC_ENEMY_Tabelião Horácio Brancorcel|r |cff9a9a9a(Lá dentro)|r
    .goto 1424,29.67,41.64
    .complete -532,1 >>Mate |cMC_ENEMY_Magistrado Ardelado|r |cff9a9a9a(Lá dentro)|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Volte para leste até {area:272=Tarren Mill}.
    .goto 1424,62.12,20.32
    .turnin -532 >>Entregue A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 539 >>Aceite A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .req nivel=19;pre=532
    .goto 1424,63.72,19.56
    .turnin -552 >>Entregue Uma vingança para Helcolar - |cMC_FRIENDLY_Noviço Trevando|r
    >>A próxima tarefa de Trevando, as chamas, manda você para o meio dos Yetis das Montanhas e Yetis Gigantes (32-34) e até o túmulo de Helcolar dentro de {area:271=Southshore}: deixe essa de lado.
step
    >>|cffffd100{area:288=Azurelode Mine}|r
    >>Siga para sudoeste passando pela cidade de {area:287=Hillsbrad} até {area:288=Azurelode Mine}. Os mineiros trabalham dentro de {area:288=Azurelode Mine}, embaixo da colina: entre pela boca do lado oeste, para onde a seta leva primeiro. Mineiros (26-27) trabalham nos túneis; Encarregado Grilhões (30) e Minerador Talhatudo (29) ficam no fundo.
    .goto 1424,28.2,56.5,40,0
    .goto 1424,29.7,53.7,40,0
    .goto 1424,30.9,58.3,40,0
    .goto 1424,31.9,54.7,22,0
    .goto 1424,31.8,52.5,23,0
    .complete -539,2 >>Mate |cMC_ENEMY_Minerador de Eira dos Montes|r
    .goto 1424,31.8,52.7
    .complete -567,3 >>Mate |cMC_ENEMY_Minerador Talhatudo|r
    .goto 1424,31.21,56.01
    .complete -539,1 >>Mate |cMC_ENEMY_Encarregado Grilhões|r |cff9a9a9a(Dentro de {area:288=Azurelode Mine})|r
    .goto 1424,29.5,56.5,40,0
    .goto 1424,29.5,52.8,40,0
    .goto 1424,31.5,53.4,40,0
    .goto 1424,34.9,45.9,40,0
    .goto 1424,35.2,40.8,40,0
    .goto 1424,35.1,38,40,0
    .goto 1424,32.8,35.3,40,0
    .goto 1424,27.1,60.3,40,0
    .complete -546,1 >>Colete |cMC_LOOT_Crânio Humano de Eira dos Montes|r (Encarregado de Eira dos Montes, Ladino da Camarilha, Vigia da Camarilha)
step
    .se onquest,7321
    .se !has,3712,10
    >>|cffffd100Termine a Carne de Tartaruga|r
    .goto 1424,68,24,15,0
    .goto 1424,68.4,18.2,40,0
    .complete -7321,1 >>Colete |cMC_LOOT_Carne de Tartaruga|r (Mordelisca)
    .req prof=185:1:Cooking
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Volte a nordeste até {area:272=Tarren Mill}, passando bem ao norte de {area:271=Southshore} (os guardas de lá são 55).
    .goto 1424,62.16,19.17
    .turnin -7321 >>Entregue Caldo reconfortante de tartaruga - |cMC_FRIENDLY_Cristóvão Casaqueiro|r
    .req prof=185:1:Cooking
    .goto 1424,62.34,20.11
    .turnin -539 >>Entregue A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .goto 1424,62.34,20.11
    .turnin -567 >>Entregue Perigo! - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .goto 1424,62,19.75
    .turnin -546 >>Entregue Lembrancinhas da morte - |cMC_FRIENDLY_Necroguarda Sandoval|r
    .goto 1424,63.07,20.63
    .accept 533 >>Aceite Infiltração - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, lá dentro: Infiltration, feita na visita do 38-39 (o Sindicato dela é 32-35))|r
    .req nivel=29;pre=498
    >>Mantenha Infiltration no seu Registro de Missões: o Sindicato dela (32-35) está acima de você agora, e o guia 38-39 (Alterac e Arathi) a faz na primeira volta por {area:272=Tarren Mill}.
step
    .se level,<,30
    >>|cffffd100Nível 30|r
    .goto 1424,68.4,18.2,40,0
    .goto 1424,68.1,28.9,40,0
    .goto 1424,65.9,37.8,40,0
    .goto 1424,59.2,45,40,0
    .goto 1424,56.1,53.9,40,0
    .xp 30 >>Alcance o nível 30
step
    .se level,>=,30
    >>|cffffd100Olharvazio, Bel'varão e Sebo|r
    >>Magus Ordínio Olharvazio e Guardião Bel'varão estão dentro da estalagem, Sebo logo do lado de fora. As missões deles são oferecidas a partir do nível 30; abaixo disso, a primeira parada do guia 38-39 em {area:272=Tarren Mill} as pega.
    .goto 1424,61.5,20.81
    .accept 544 >>Aceite Invasão da prisão - |cMC_FRIENDLY_Magus Ordínio Olharvazio|r |cff9a9a9a(Magus Ordínio Olharvazio, lá dentro: Invasão da prisão, para a visita do 38-39 (os traidores da cratera de {area:279=Dalaran} são 33-35))|r
    .req nivel=30
    .goto 1424,61.5,20.81
    .accept 93680 >>Aceite Key to the City - |cMC_FRIENDLY_Magus Ordínio Olharvazio|r |cff9a9a9a(Magus Ordínio Olharvazio: Key to the City, junto com Invasão da prisão na visita do 38-39)|r
    .req nivel=30
    .goto 1424,61.46,20.91
    .accept 556 >>Aceite Fichas de pedra - |cMC_FRIENDLY_Guardião Bel'varão|r |cff9a9a9a(Guardião Bel'varão, lá dentro: Fichas de pedra, junto com a cratera na visita do 38-39)|r
    .req nivel=30
    .goto 1424,61.76,19.63
    .accept 676 >>Aceite O Martelo pode ruir - |cMC_FRIENDLY_Sebo|r |cff9a9a9a(Sebo, fora da estalagem: os ogros Boulderfist (32-34) na visita a Arathi do 38-39)|r
    .req nivel=30;fechada=677
    >>Mantenha estas no seu Registro de Missões: os acampamentos delas estão dois a quatro níveis acima de você agora, e o guia 38-39 as faz na primeira volta por {area:272=Tarren Mill} e em {area:321=Hammerfall}.
step
    .se group
    >>|cffffd100A batalha de Eira dos Montes com um grupo|r
    >>A última batalha de Darthalia é em {area:290=Dun Garok}, a fortaleza anã a sudeste de {area:271=Southshore}: todo anão de lá é elite (28-32), Capitão Monteferro também. Ótima XP se você tiver um grupo.
    .goto 1424,62.12,20.32
    .accept 541 >>Aceite A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .req nivel=19;pre=539
step
    .se group
    >>|cffffd100Espada do Humberto com um grupo|r
    >>A espada de Necroguarda Humberto cai dos mesmos anões de {area:290=Dun Garok} (cerca de um em doze).
    .goto 1424,62.6,20.3
    .accept 547 >>Aceite Espada do Humberto - |cMC_FRIENDLY_Necroguarda Humberto|r
    .req nivel=26
step
    .se onquest,541+547
    >>|cffffd100{area:290=Dun Garok}|r
    >>Limpe {area:290=Dun Garok} do portão para dentro; os anões correm para pedir ajuda com 30% de vida.
    .goto 1424,71.2,79,40,0
    .goto 1424,70.1,73.8,27,0
    .complete -541,1 >>Mate |cMC_ENEMY_Montanhista de Dun Garok|r
    .goto 1424,71,78.3,40,0
    .goto 1424,72,80.4,25,0
    .goto 1424,71.4,74.7,15,0
    .complete -541,2 >>Mate |cMC_ENEMY_Carabineiro de Dun Garok|r
    .goto 1424,71.6,79.2
    .complete -541,3 >>Mate |cMC_ENEMY_Sacerdote de Dun Garok|r
    .goto 1424,72.2,79.8
    .complete -541,4 >>Mate |cMC_ENEMY_Capitão Monteferro|r
    .goto 1424,71.2,79
    .complete -547,1 >>Colete |cMC_LOOT_Espada do Humberto|r (Sacerdote de Dun Garok, Carabineiro de Dun Garok, Montanhista de Dun Garok)
step
    .se onquest,541
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.36,20.52
    .turnin -541 >>Entregue A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r
    .goto 1424,62.36,20.52
    .accept 550 >>Aceite A batalha de Eira dos Montes - |cMC_FRIENDLY_Alta-executora Darthalia|r |cff9a9a9a(para Varimatras, em {zone:1458=Undercity}, no fim deste guia)|r
    .req nivel=19;pre=541
step
    .se onquest,547
    >>|cffffd100Necroguarda Humberto|r
    .goto 1424,62.6,20.3
    .turnin -547 >>Entregue Espada do Humberto - |cMC_FRIENDLY_Necroguarda Humberto|r
step
    >>|cffffd100Voe para {area:1497=Undercity}|r
    .fly Undercity,1497 >>Voe para {area:1497=Undercity}
step
    >>|cffffd100Mestre-boticário Faranello|r
    >>Mestre-boticário Faranello fica no Apothecarium, em Royal Quarter.
    .goto 1458,48.68,69.35
    .turnin -513 >>Entregue O elixir da agonia - |cMC_FRIENDLY_Mestre-boticário Faranello|r
    >>A próxima missão de Faranello, O elixir da agonia, exige um Elixir de Sangue de Troll Inferior (Alchemy) e a costa de {area:287=Hillsbrad}: deixe-a.
step
    .se onquest,550
    >>|cffffd100Varimatras|r
    >>Varimatras fica ao lado de Sylvana em Royal Quarter.
    .goto 1458,55.87,91.49
    .turnin -550 >>Entregue A batalha de Eira dos Montes - |cMC_FRIENDLY_Varimatras|r
step
    .se group
    >>|cffffd100Calder Gris|r
    >>Calder Gris fica no Apothecarium. A Corações trovejantes dele é para Stormheart, um elite de nível 30 que anda pelo cânion a leste de {area:484=Freewind Post}, no caminho do próximo guia até {area:439=Shimmering Flats}.
    .goto 1458,49.42,70.69
    .accept 97985 >>Aceite Corações trovejantes - |cMC_FRIENDLY_Calder Gris|r |cff9a9a9a(Calder Gris: de volta a ele na próxima parada em {zone:1458=Undercity}, por volta do nível 38)|r
    .req nivel=25
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Instrutores de {zone:1458=Undercity}|r
    >>Treine enquanto estiver em {zone:1458=Undercity}: os instrutores ficam no War Quarter, no Rogues' Quarter e no Magic Quarter (paladinos: Garen Largo).
    .goto 1458,47.49,19.26 << Priest
    .goto 1458,83.91,72.08 << Rogue
    .goto 1458,47.08,17.04 << Warrior
    .goto 1458,47.36,15.24 << Paladin
    .goto 1458,85.07,14.36 << Mage
    .goto 1458,85.92,15.46 << Warlock
    .trainer >>Treine suas magias de classe
]===])

MagraoRegisterGuide("pt", [===[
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
    >>|cffffd100Zepelim para {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.8,20
step
    .se level,>=,30
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Relações da Aliança|r
    >>O zepelim pousa na torre fora do portão principal de {zone:1454=Orgrimmar}. Craven Drok anda pelo Drag: se ele não estiver na seta, procure pelas ruas do Drag a sudoeste. Keldran fica em Valley of Spirits, no lado oeste da cidade.
    .goto 1454,46.19,50.35
    .accept 1431 >>Aceite Relações da Aliança - |cMC_FRIENDLY_Craven Drok|r |cff9a9a9a(Craven Drok: oferecida a partir do nível 30)|r
    .req nivel=30
    .goto 1454,22.46,54.03
    .turnin -1431 >>Entregue Relações da Aliança - |cMC_FRIENDLY_Keldran|r
    .goto 1454,22.46,54.03
    .accept 1432 >>Aceite Relações da Aliança - |cMC_FRIENDLY_Keldran|r |cff9a9a9a(para Takta Laminaço, em {zone:1443=Desolace}, mais adiante neste guia)|r
    .req nivel=30;pre=1431
step << Hunter/Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Instrutores de {zone:1454=Orgrimmar}|r
    >>Treine enquanto estiver na cidade.
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,66.25,18.6 << Hunter
    .trainer >>Treine suas magias de classe
step << Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Searn Guardafogo|r
    >>Searn Guardafogo fica no Valley of Wisdom.
    .goto 1454,37.9,37.59
    .accept 1531 >>Aceite Clamor do ar - |cMC_FRIENDLY_Searn Guardafogo|r |cff9a9a9a(Searn Guardafogo: para Pradosa Fita Nuvens perto de {area:484=Freewind Post}, mais adiante neste guia)|r
    .req nivel=30;fechada=1532+96136
step
    .se !turnedin,1145
    .se !onquest,1145
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Voe para a Encruzilhada|r
    >>O enxame se adensa, de Korran, exigia nível 29 na parada do último guia na Encruzilhada: pegue-a agora, num voo curto até a Encruzilhada e de volta.
    .fly Crossroads, >>Voe para Crossroads
step
    .se !turnedin,1145
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Korran|r
    >>Korran fica ao lado do mestre de voo da Encruzilhada.
    .goto 1413,51.03,29.57
    .accept 1145 >>Aceite O enxame se adensa - |cMC_FRIENDLY_Korran|r |cff9a9a9a(Korran: para Belgrom Pedramalho em {zone:1454=Orgrimmar})|r
    .req nivel=29
step
    .se onquest,1145
    >>|cffffd100De volta a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step
    .se onquest,1145
    >>|cffffd100Belgrom Pedramalho|r
    >>Belgrom Pedramalho fica em Valley of Honor.
    .goto 1454,75.11,34.13
    .turnin -1145 >>Entregue O enxame se adensa - |cMC_FRIENDLY_Belgrom Pedramalho|r
    .goto 1454,75.15,34.11
    .accept 1146 >>Aceite O enxame se adensa - |cMC_FRIENDLY_Belgrom Pedramalho|r |cff9a9a9a(para Moktar Krin, em {area:439=Shimmering Flats}, mais adiante neste guia)|r
    .req nivel=29;pre=1145
step
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Mestre de voo de {zone:1454=Orgrimmar}|r
    .goto 1454,45.3,63.7,20
step << Druid
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Voe de {zone:1454=Orgrimmar} para {area:1638=Thunder Bluff} e treine com Turak Runa Totem em {area:1639=Elder Rise}; de lá, siga voando até {area:484=Freewind Post}.
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
    .goto 1456,76.88,27.24 << Druid
    .trainer >>Treine suas magias de classe
step << Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Islen Vidente da Água|r
    >>Voe de {zone:1454=Orgrimmar} para {area:392=Ratchet}. Islen Vidente da Água acampa na costa, a uma curta caminhada ao sul da cidade; de {area:392=Ratchet}, siga voando até {area:484=Freewind Post}.
    .fly Ratchet,392 >>Voe para {area:392=Ratchet}
    .goto 1413,65.77,43.76
    .turnin -96 >>Entregue Clamor da água - |cMC_FRIENDLY_Islen Vidente da Água|r
step << Druid
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step << Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step << Warrior/Paladin/Hunter/Rogue/Priest/Mage/Warlock
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step << Shaman
    #label freewind-post
    >>|cffffd100Pradosa Fita Nuvens|r
    >>Pradosa Fita Nuvens se esconde numa pequena caverna na parede do cânion a nordeste do posto, no caminho para o leste.
    .goto 1441,53.52,42.66
    .turnin -1531 >>Entregue Clamor do ar - |cMC_FRIENDLY_Pradosa Fita Nuvens|r
    >>Pradosa Fita Nuvens também inicia Elemental Aid ({area:1717=Razorfen Kraul}), a série 33-40 até The Tempest's Weapons: forever/class/shaman/call-of-air-horde.
step
    .se !turnedin,1149
    >>|cffffd100Dorn Espreitaprados|r
    >>Você perdeu isto na visita anterior da rota a esta região: vem primeiro agora. É rápido e abre as missões seguintes. Dorn Espreitaprados espera na mesa logo a nordeste de {area:484=Freewind Post}, do outro lado das pontes de corda. Para o Teste da Fé, ande até o fim das tábuas ao lado dele: você cai em segurança.
    .goto 1441,53.86,41.61
    .accept 1149 >>Aceite Teste da Fé - |cMC_FRIENDLY_Dorn Espreitaprados|r
    .req nivel=25
    .complete -1149 >>Complete Teste da Fé
    .goto 1441,53.86,41.61
    .turnin -1149 >>Entregue Teste da Fé - |cMC_FRIENDLY_Dorn Espreitaprados|r
step
    >>|cffffd100Dorn Espreitaprados|r
    >>Dorn Espreitaprados espera na mesa logo a nordeste de {area:484=Freewind Post}, do outro lado das pontes de corda.
    .goto 1441,53.86,41.61
    .accept 1150 >>Aceite Teste de resistência - |cMC_FRIENDLY_Dorn Espreitaprados|r |cff9a9a9a(Dorn Espreitaprados: Grenka Sangrunhidos, no covil das harpias a oeste do posto)|r
    .req nivel=25;pre=1149
step
    .se !turnedin,98070
    >>|cffffd100Jandia|r
    .goto 1441,46.06,51.57
    .accept 98070 >>Aceite Stop the Screeching - |cMC_FRIENDLY_Jandia|r |cff9a9a9a(Jandia: as harpias Guinchadoras de {area:487=Roguefeather Den})|r
    .req nivel=25
    .goto 1441,46.06,51.57
    .accept 98069 >>Aceite Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r |cff9a9a9a(Jandia: os suprimentos roubados dela estão no mesmo covil de harpias)|r
    .req nivel=25
step
    >>|cffffd100{area:483=The Screeching Canyon}: vá matando estes pelo caminho|r
    .goto 1441,27.9,50.5,29,0
    .goto 1441,27.3,47.7,29,0
    .goto 1441,26.7,52.8,27,0
    .goto 1441,26.9,55.6,15,0
    .complete -98070,2 >>Mate |cMC_ENEMY_Plumerrante Guinchadora|r
    .goto 1441,26.6,53.2,40,0
    .goto 1441,26.3,56,15,0
    .complete -98070,3 >>Mate |cMC_ENEMY_Arauto do Vento Guinchador|r
    .goto 1441,26.5,52.3,15,0
    .goto 1441,26.4,55.3,20,0
    .goto 1441,28.1,48.4,28,0
    .complete -98070,1 >>Mate |cMC_ENEMY_Harpia Guinchadora|r
    .goto 1441,25.82,52.44,8,0
    .goto 1441,25.87,55.65,8,0
    .goto 1441,26.05,56,8,0
    .goto 1441,26.06,54.82,8,0
    .goto 1441,26.15,52.36,8,0
    .goto 1441,26.23,55.46,8,0
    .goto 1441,26.4,52.19,8,0
    .goto 1441,26.41,52.99,8,0
    .complete -98069,1 >>Colete |cMC_LOOT_Suprimentos de Vento Livre Roubados|r (Stolen Freewind Supplies) |cff9a9a9a(Stolen Freewind Supplies, no chão em volta do covil)|r
    .goto 1441,26.8,55.4
    .complete -1150,1 >>Colete |cMC_LOOT_Garra da Grenka|r (Grenka Sangrunhidos) |cff9a9a9a(Garra da Grenka, de Grenka Sangrunhidos)|r
step
    .se !turnedin,98070
    >>|cffffd100Jandia|r
    >>De volta para o leste, até {area:484=Freewind Post}.
    .goto 1441,46.06,51.57
    .turnin -98070 >>Entregue Stop the Screeching - |cMC_FRIENDLY_Jandia|r
    .goto 1441,46.06,51.57
    .turnin -98069 >>Entregue Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r
step
    >>|cffffd100Dorn Espreitaprados|r
    >>Volte à mesa de Dorn Espreitaprados, a nordeste do posto, e desça de elevador até o fundo do cânion. O próximo teste de Dorn Espreitaprados, Petra'lim, o Batedor, é um elite: deixe-o.
    .goto 1441,53.86,41.61
    .turnin -1150 >>Entregue Teste de resistência - |cMC_FRIENDLY_Dorn Espreitaprados|r
step
    .se onquest,1146
    >>|cffffd100Moktar Krin|r
    >>Desça de elevador e siga o cânion para o leste. Moktar Krin acampa na borda noroeste das planícies de sal.
    .goto 1441,67.52,63.96
    .turnin -1146 >>Entregue O enxame se adensa - |cMC_FRIENDLY_Moktar Krin|r
    .goto 1441,67.52,63.96
    .accept 1147 >>Aceite O enxame se adensa - |cMC_FRIENDLY_Moktar Krin|r
    .req nivel=29;pre=1146
step
    .se turnedin,1146
    .se available,1147,29,1146,,
    >>|cffffd100Moktar Krin|r
    >>A segunda parte de O enxame se adensa já foi entregue: pegue a terceira com Moktar Krin, na borda noroeste das salinas.
    .goto 1441,67.52,63.96
    .accept 1147 >>Aceite O enxame se adensa - |cMC_FRIENDLY_Moktar Krin|r
    .req nivel=29;pre=1146
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>Os goblins e gnomos de {area:2240=Mirage Raceway} são neutros e dão missões às duas facções.
    .goto 1441,77.67,77.21
    .accept 1110 >>Aceite Peças de carro-foguete - |cMC_FRIENDLY_Kravel Barbakarvão|r
    .req nivel=28
    .goto 1441,77.67,77.21
    .accept 5762 >>Aceite Rosarães Guima - |cMC_FRIENDLY_Kravel Barbakarvão|r |cff9a9a9a(A caixa de Kravel Barbakarvão para Rosarães Guima, na Selva do Espinhaço, mais adiante na rota)|r
    .req nivel=28
    .goto 1441,77.95,77.15
    .accept 1104 >>Aceite Peçonha do salar - |cMC_FRIENDLY_Xabu Latafuso|r
    .req nivel=28
    .goto 1441,78.03,77.06
    .accept 1105 >>Aceite Cascos endurecidos - |cMC_FRIENDLY_Capu Latafuso|r
    .req nivel=28
    .goto 1441,80.05,75.86
    .accept 1176 >>Aceite Peso pena - |cMC_FRIENDLY_Relé|r
    .req nivel=29
    .goto 1441,81.5,77.9
    .accept 1175 >>Aceite Tinha um calombo no meio do caminho - |cMC_FRIENDLY_Mestre de Pistas Zheran|r
    .req nivel=28
step
    >>|cffffd100{area:439=Shimmering Flats}: vá matando estes pelo caminho|r
    >>A nordeste do circuito, entre nas planícies. Os Basiliscos Sal-gema (30-31) tomam sol a noroeste dele, e as Tartarugas Quelobrilho (30-31) vagam entre eles nas planícies do oeste; os Catadores da Planície Salgada e os Abutres rondam as planícies do leste. Todo abutre solta um osso, e cerca de uma tartaruga em três, um casco. Cuidado: Catadores e Abutres usam Executar quando sua vida está baixa.
    .goto 1441,75.7,57.3,40,0
    .goto 1441,77.4,59.3,40,0
    .goto 1441,74.5,60.5,40,0
    .goto 1441,76.3,53.3,40,0
    .goto 1441,77.6,64.9,40,0
    .goto 1441,68.7,61.9,40,0
    .goto 1441,71.1,66.9,40,0
    .complete -1175,1 >>Mate |cMC_ENEMY_Basilisco Sal-gema|r
    .goto 1441,74.7,56.4,40,0
    .goto 1441,76.2,58.6,40,0
    .goto 1441,76.5,53.8,40,0
    .goto 1441,74.9,62.4,40,0
    .goto 1441,82.6,54.6,40,0
    .complete -1105,1 >>Colete |cMC_LOOT_Casco Endurecido de Tartaruga|r (Tartaruga Quelobrilho, Perfurador Quelobrilho) |cff9a9a9a(Casco Endurecido de Tartaruga, das Tartarugas Quelobrilho das planícies do oeste)|r
    .goto 1441,87.9,65.4
    .complete -1176,1 >>Colete |cMC_LOOT_Osso Oco de Abutre|r (Catador da Planície Salgada, Abutre da Planície Salgada)
    .goto 1441,74.7,56.4,40,0
    .goto 1441,73.4,58.9,40,0
    .goto 1441,74.1,60.7,40,0
    .goto 1441,71,57,40,0
    .goto 1441,78,53.6,40,0
    .goto 1441,72.3,62.8,40,0
    .goto 1441,74.1,63.7,40,0
    .goto 1441,79.5,59.1,40,0
    .complete -1110,1 >>Colete |cMC_LOOT_Peças de Carro-foguete|r (Destroços de Carro-foguete) |cff9a9a9a(Destroços de Carro-foguete, por todas as planícies do norte: colete nas planícies do oeste, longe das Tartaliscas)|r
    .goto 1441,74.7,56.4,15,0
    .goto 1441,74.8,59.7,40,0
    .goto 1441,72.3,57,40,0
    .goto 1441,77,52.8,40,0
    .goto 1441,78.2,55.9,40,0
    .goto 1441,75.4,68.5,40,0
    .goto 1441,78.9,67.9,40,0
    .complete -1104,1 >>Colete |cMC_LOOT_Peçonha Salgada de Escorpídeo|r (Aniquilador Escorpídeo) |cff9a9a9a(Peçonha do salar, dos Aniquiladores Escorpídeos da metade norte)|r
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>De volta ao sudoeste, até o circuito.
    .goto 1441,77.67,77.21
    .turnin -1110 >>Entregue Peças de carro-foguete - |cMC_FRIENDLY_Kravel Barbakarvão|r
    .goto 1441,77.67,77.21
    .accept 1111 >>Aceite Mestre Portuário Caruncho - |cMC_FRIENDLY_Kravel Barbakarvão|r |cff9a9a9a(Kravel Barbakarvão: o pedido de peças dele vai para Mestre Portuário Caruncho em {area:392=Ratchet}, mais adiante na rota)|r
    .req nivel=30
    .goto 1441,77.95,77.15
    .turnin -1104 >>Entregue Peçonha do salar - |cMC_FRIENDLY_Xabu Latafuso|r
    .goto 1441,78.03,77.06
    .turnin -1105 >>Entregue Cascos endurecidos - |cMC_FRIENDLY_Capu Latafuso|r
    .goto 1441,77.95,77.15
    .accept 1106 >>Aceite Martek, o Exilado - |cMC_FRIENDLY_Xabu Latafuso|r |cff9a9a9a(Xabu Latafuso: a carta dele vai para Martek, em {zone:1418=Badlands}, no nível 39)|r
    .req nivel=26;todas=1104+1105
    .goto 1441,80.05,75.86
    .turnin -1176 >>Entregue Peso pena - |cMC_FRIENDLY_Relé|r
    .goto 1441,80.05,75.86
    .accept 1178 >>Aceite Patrocínio goblínico - |cMC_FRIENDLY_Relé|r |cff9a9a9a(Relé: para Gazlowe em {area:392=Ratchet}, mais adiante na rota)|r
    .req nivel=29;pre=1176
step
    .se level,<,32
    >>|cffffd100Nível 32|r
    >>O sul das planícies e a escavação silitídea são 32-35, as missões de {zone:1443=Desolace}, 32-38. Ainda abaixo do 32 depois das entregas no circuito? Volte para o norte das planícies: os Aniquiladores Escorpídeos (31-32) vagam entre os basiliscos e as tartarugas; mate-os até o nível 32 e deixe em paz as Tartaliscas Quelobrilho (34-35) e os Terrores Escorpídeos (33-34). Ou, com um grupo, faça a masmorra {area:1717=Razorfen Kraul}.
    .goto 1441,74.8,59.7,40,0
    .goto 1441,72.3,57,40,0
    .goto 1441,69.7,64.2,40,0
    .goto 1441,70.4,68.9,40,0
    .goto 1441,71.7,73.3,40,0
    .goto 1441,75.4,68.5,40,0
    .goto 1441,78.9,67.9,40,0
    .goto 1441,82.8,67.7,40,0
    .xp 32 >>Alcance o nível 32 |cff9a9a9a(mate Aniquilador Escorpídeo até subir)|r
step
    >>|cffffd100As planícies do sul|r
    >>Ao sul do circuito, os Cristaldermes Sal-gema (32-33) e os Observadores (34-35) vagam pela outra ponta das planícies. Cuidado: os Observadores de nível 35 ainda podem estar dois níveis acima de você: puxe-os um de cada vez da borda do acampamento, nunca dois juntos.
    .goto 1441,78.4,87.9
    .complete -1175,2 >>Mate |cMC_ENEMY_Cristalderme Sal-gema|r
    .goto 1441,77.1,88.4,40,0
    .goto 1441,76.5,86.3,40,0
    .goto 1441,79.3,88.3,40,0
    .goto 1441,77.7,83.6,40,0
    .complete -1175,3 >>Mate |cMC_ENEMY_Observador Sal-gema|r
step
    .se onquest,1147
    >>|cffffd100{area:479=The Rustmaul Dig Site}|r
    >>A oeste deles, os silitídeos enxameiam o sítio de escavação. Buscadores e Zangões da Colmeia andam entre os montes; os Invasores (34-35) ficam dentro da caverna da colmeia. O primeiro silitídeo que você matar solta uma Carapaça Rachada de Silitídeo: abra-a.
    .goto 1441,69.8,83.3,39,0
    .goto 1441,71.7,83.3,15,0
    .complete -1147,1 >>Mate |cMC_ENEMY_Farejador Silitídeo|r
    .goto 1441,68,85.7,40,0
    .goto 1441,69.7,83.1,40,0
    .goto 1441,70.6,86.2,40,0
    .complete -1147,2 >>Mate |cMC_ENEMY_Zangão Silitídeo da Colmeia|r
    .goto 1441,64.8,86
    .complete -1147,3 >>Mate |cMC_ENEMY_Invasor Silitídeo|r
    .goto 1441,64.5,85.9,40,0
    .goto 1441,67.6,86,40,0
    .goto 1441,68.3,82.2,40,0
    .goto 1441,69.1,88.5,40,0
    .goto 1441,69.7,85.7,40,0
    .goto 1441,70.8,83.4,40,0
    .collect 5877,1 >>Colete |cMC_LOOT_Carapaça Rachada de Silitídeo|r (1)
    .accept 1148 >>Aceite Pedaços do enxame
    .req nivel=28;item=5877
step
    >>|cffffd100Moktar Krin|r
    >>Ao norte da escavação, até o acampamento de Moktar Krin, na borda oeste das planícies.
    .goto 1441,67.52,63.96
    .turnin -1147 >>Entregue O enxame se adensa - |cMC_FRIENDLY_Moktar Krin|r
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>A leste, até o circuito, no caminho para o sul até {area:976=Gadgetzan}.
    .goto 1441,81.5,77.9
    .turnin -1175 >>Entregue Tinha um calombo no meio do caminho - |cMC_FRIENDLY_Mestre de Pistas Zheran|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>Ao sul do circuito, passando a divisa de {zone:1446=Tanaris}, até {area:976=Gadgetzan}, a cidade goblin murada: aprenda a rota de voo de lá e voe de volta para {area:484=Freewind Post}, o que é mais rápido que a caminhada para oeste pelas planícies, e os próximos guias voam direto para {area:976=Gadgetzan}.
    .goto 1446,51.57,25.35
    .fp Gadgetzan,40 >>Aprenda a rota de voo: {area:976=Gadgetzan} - |cMC_FRIENDLY_Bulkrek Iracarpos|r
step
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step
    >>|cffffd100{area:484=Freewind Post}|r
    >>Vigia do Rochedo Chifre Longo fica no meio do posto, no caminho para o mestre de voo.
    .goto 1441,45.54,50.72
    .accept 5361 >>Aceite Árvore genealógica - |cMC_FRIENDLY_Vigia do Rochedo Chifre Longo|r |cff9a9a9a(Vigia do Rochedo Chifre Longo: para Nataoka Chifre Longo, em {zone:1443=Desolace}, em seguida)|r
    .req nivel=32
    .goto 1441,44.89,50.51
    .vendor >>Venda o lixo
step
    >>|cffffd100Voar para o {area:460=Sun Rock Retreat}|r
    .fly Sun Rock Retreat,460 >>Voe para {area:460=Sun Rock Retreat}
step
    >>|cffffd100{zone:1443=Desolace}|r
    .goto 1443,60.9,61.9,20
step
    >>|cffffd100{area:2617=Scrabblescrew's Camp}|r
    >>Siga para o sul, saindo de Torres de Pedra, até {zone:1443=Desolace}, e continue pela estrada para o sul até o acampamento de Smid Rabiscafuso.
    .goto 1443,60.76,61.84
    .accept 5561 >>Aceite Arrebanhamento de kodos - |cMC_FRIENDLY_Smid Rabiscafuso|r
    .req nivel=30
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    >>Felgur Doiscortes fica no posto, Nataoka Chifre Longo no alto da elevação; Takta Laminaço e Maurin Rachaosso esperam na elevação a oeste dela, acima de {area:596=Kodo Graveyard}.
    .goto 1443,56.17,59.49
    .accept 1365 >>Aceite Khan Dez'hepah - |cMC_FRIENDLY_Felgur Doiscortes|r
    .req nivel=30
    .goto 1443,55.34,55.71
    .turnin -5361 >>Entregue Árvore genealógica - |cMC_FRIENDLY_Nataoka Chifre Longo|r
step
    .se onquest,1432
    >>|cffffd100Takta Laminaço|r
    .goto 1443,52.5,54.31
    .turnin -1432 >>Entregue Relações da Aliança - |cMC_FRIENDLY_Takta Laminaço|r
step
    >>|cffffd100Takta Laminaço e Maurin Rachaosso|r
    .goto 1443,52.5,54.31
    .accept 1433 >>Aceite Relações da Aliança - |cMC_FRIENDLY_Takta Laminaço|r
    .req nivel=30;pre=1432
    .goto 1443,52.5,54.31
    .accept 1434 >>Aceite Mácula dos sátiros - |cMC_FRIENDLY_Takta Laminaço|r
    .req nivel=25;pre=1432
    .goto 1443,52.14,53.42
    .turnin -1433 >>Entregue Relações da Aliança - |cMC_FRIENDLY_Maurin Rachaosso|r
    .goto 1443,52.14,53.42
    .accept 1435 >>Aceite A queima dos espíritos - |cMC_FRIENDLY_Maurin Rachaosso|r
    .req nivel=25;pre=1433
step
    >>|cffffd100{area:2405=Ethel Rethor}|r
    .goto 1443,38.83,27.1
    .accept 5741 >>Aceite O Cetro de Luz - |cMC_FRIENDLY_Azore Albamorte|r
    .req nivel=30
step
    >>|cffffd100{area:599=Thunder Axe Fortress}|r
    >>Siga para leste até {area:599=Thunder Axe Fortress}. Derrube um sectário da Lâmina Ardente e use Gema Ardente nele antes que morra, para obter Gema Ardente Infusa. Vidente da Lâmina Ardente fica no último andar da fortaleza com o Cetro. Os sectários também deixam cair Pele de Demônio Esfolada de vez em quando (1-5%); quando cair, leia.
    .goto 1443,55,26.5,40,0
    .goto 1443,55.6,29.8,40,0
    .complete -1435,1 >>Colete |cMC_LOOT_Gema Ardente Infusa|r (Adepto da Lâmina Ardente, Umbramante da Lâmina Ardente, Devoto Vil da Lâmina Ardente)
    .goto 1443,55.2,30.1
    .complete -5741,1 >>Colete |cMC_LOOT_O Cetro de Luz|r (Vidente da Lâmina Ardente) |cff9a9a9a(No último andar)|r
step
    >>|cffffd100{area:603=Sargeron}|r
    .goto 1443,72.6,17.4,40,0
    .goto 1443,73.7,10.4,40,0
    .goto 1443,74.9,23.5,40,0
    .goto 1443,79.1,20,40,0
    .complete -1434,1 >>Mate |cMC_ENEMY_Errante Furiódio|r
    .goto 1443,72.3,20.6,40,0
    .goto 1443,75.7,18.5,40,0
    .goto 1443,78,14.8,40,0
    .goto 1443,80.6,16.3,40,0
    .goto 1443,74.5,13.4,40,0
    .goto 1443,73.7,10.3,40,0
    .goto 1443,75,27,40,0
    .complete -1434,2 >>Mate |cMC_ENEMY_Devoto Vil Furiódio|r
    .goto 1443,72.4,16,40,0
    .goto 1443,76,21.6,40,0
    .goto 1443,76.4,25.4,40,0
    .goto 1443,79.2,18.9,40,0
    .complete -1434,3 >>Mate |cMC_ENEMY_Traidor Furiódio|r
    .goto 1443,72.6,18,39,0
    .goto 1443,74.4,22.7,29,0
    .goto 1443,74.9,16,17,0
    .goto 1443,76,19.9,15,0
    .goto 1443,74.8,12,40,0
    .goto 1443,77.7,23.9,40,0
    .goto 1443,79.3,17.3,27,0
    .complete -1434,4 >>Mate |cMC_ENEMY_Infernarauto Furiódio|r
step
    >>|cffffd100Khan Dez'hepah|r
    .goto 1443,73.24,42.54,24,0
    .goto 1443,73.7,47.7,40,0
    .complete -1365,1 >>Colete |cMC_LOOT_Cabeça de Khan Dez'hepah|r (Khan Dez'hepah)
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    .goto 1443,52.5,54.31
    .turnin -1434 >>Entregue Mácula dos sátiros - |cMC_FRIENDLY_Takta Laminaço|r
    .goto 1443,52.14,53.42
    .turnin -1435 >>Entregue A queima dos espíritos - |cMC_FRIENDLY_Maurin Rachaosso|r
    .goto 1443,52.14,53.42
    .turnin -1480 >>Entregue O Corruptor - |cMC_FRIENDLY_Maurin Rachaosso|r
    .req pronta=1
    .goto 1443,52.5,54.31
    .accept 1436 >>Aceite Relações da Aliança - |cMC_FRIENDLY_Takta Laminaço|r |cff9a9a9a(Takta Laminaço: para Keldran, em {zone:1454=Orgrimmar}, no próximo guia)|r
    .req nivel=30;todas=1434+1435
    .goto 1443,56.17,59.49
    .turnin -1365 >>Entregue Khan Dez'hepah - |cMC_FRIENDLY_Felgur Doiscortes|r
    .goto 1443,56.17,59.49
    .accept 1366 >>Aceite Suvenir de centauro - |cMC_FRIENDLY_Felgur Doiscortes|r
    .req nivel=30;pre=1365
    .goto 1443,56.22,59.56
    .accept 93225 >>Aceite Carved Centaur Totems - |cMC_FRIENDLY_Gurda Juba Agreste|r
    .req nivel=30;fechada=93224
step
    >>|cffffd100{area:596=Kodo Graveyard}|r
    >>Use o Kodoagrupandador de Smid Rabiscafuso num Kodo Idoso, Moribundo ou Kodo Antigo no cemitério e leve o kodo domado de volta a Smid Rabiscafuso. No acampamento dele, fale com o kodo: isso o conta e deixa você domar o próximo. Cinco kodos, um de cada vez. Cuidado: não mexa nos crânios de kodo no chão: abrir um faz surgir uma Aparição Kodo (37-38) que bate forte.
    .goto 1443,60.6,61.6
    .complete -5561,1 >>Fale com |cMC_FRIENDLY_Kodo Idoso|r |cff9a9a9a(o kodo domado, no acampamento de Smid Rabiscafuso: fale com ele, cinco vezes)|r
step
    >>|cffffd100{area:2617=Scrabblescrew's Camp}|r
    .goto 1443,60.76,61.84
    .turnin -5561 >>Entregue Arrebanhamento de kodos - |cMC_FRIENDLY_Smid Rabiscafuso|r
step
    >>|cffffd100{area:604=Magram Village}|r
    .goto 1443,66,71,40,0
    .goto 1443,68.4,71.4,40,0
    .goto 1443,66.1,74.9,40,0
    .goto 1443,68.7,76.1,40,0
    .goto 1443,70,73.7,40,0
    .goto 1443,65.7,78.9,40,0
    .complete -1366,1 >>Colete |cMC_LOOT_Orelha de Centauro|r (Ventilhã Magram, Batedor Magram, Cavalgante Magram)
    .goto 1443,66,71,40,0
    .goto 1443,67.2,69.8,38,0
    .goto 1443,67,75,40,0
    .goto 1443,69.1,71.4,40,0
    .goto 1443,69.9,74.6,40,0
    .goto 1443,65.8,78.5,40,0
    .goto 1443,70.9,72.6,39,0
    .goto 1443,68.9,77.5,40,0
    .complete -93225,1 >>Colete |cMC_LOOT_Totem de Centauro Entalhado|r (Ventilhã Magram, Batedor Magram, Cavalgante Magram)
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    .goto 1443,56.17,59.49
    .turnin -1366 >>Entregue Suvenir de centauro - |cMC_FRIENDLY_Felgur Doiscortes|r
    .goto 1443,56.22,59.56
    .turnin -93225 >>Entregue Carved Centaur Totems - |cMC_FRIENDLY_Gurda Juba Agreste|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    .goto 1443,24.03,68.25
    .home 2408 >>Defina sua Pedra de Regresso: {area:2408=Shadowprey Village}
    .goto 1443,25.04,72.3
    .accept 5763 >>Aceite Caçada na Selva do Espinhaço - |cMC_FRIENDLY_Roon Juba Agreste|r |cff9a9a9a(Roon Juba Agreste: para Rosarães Guima, na Selva do Espinhaço, no próximo guia)|r
    .req nivel=28
    .goto 1443,22.61,71.92
    .accept 6142 >>Aceite Boa isca - |cMC_FRIENDLY_Mai'Lahii|r
    .req nivel=31
    .goto 1443,21.49,74.17
    .fp Shadowprey Village,38 >>Aprenda a rota de voo: {area:2408=Shadowprey Village} - |cMC_FRIENDLY_Gharra|r
step
    .se level,>=,33.5
    >>|cffffd100Druzelger Ganchomagriço|r
    >>Druzelger Ganchomagriço está na extremidade sul da aldeia, perto de Mai'Lahii. No seu nível, o Camarão que dorme a onda leva dele se encaixa na caminhada para o norte ao longo da costa: a metade sul de {area:598=Sar'theris Strand}, a partir do nível 34.
    .goto 1443,23.21,72.88
    .accept 6143 >>Aceite Camarão que dorme a onda leva - |cMC_FRIENDLY_Druzelger Ganchomagriço|r
    .req nivel=32
step
    >>|cffffd100{area:2405=Ethel Rethor}|r
    .goto 1443,38.83,27.1
    .turnin -5741 >>Entregue O Cetro de Luz - |cMC_FRIENDLY_Azore Albamorte|r
    >>A próxima tarefa de Azore Albamorte, o Livro dos Anciãos, exige Lorde Kragero (38), em {area:2406=Ranazjar Isle}: deixe para depois, ele está acima do seu nível.
step
    >>|cffffd100Diário de Rodovalho|r
    >>Diário de Rodovalho fica no chão logo a sudoeste da torre de Azore Albamorte, no caminho para a praia: leia-o. As duas chaves só caem enquanto você tiver a missão.
    .goto 1443,36.08,30.32
    .accept 6161 >>Aceite O tesouro de Rodovalho! - |cMC_FRIENDLY_Diário de Rodovalho|r
    .req nivel=30
step
    >>|cffffd100Leitos de mariscos|r
    >>A oeste, até a praia. Mariscos de Casca Mole Gigantes ficam nas águas rasas e os Tiscorais Enfurecidos andam pela praia: cada marisco que você abrir no fundo do mar, e alguns tiscorais, dão Marisco de Casca Mole. Abra cada um nas bolsas para pegar a carne. Os Rastejadores e as Pinças Estalasseca da mesma praia carregam Chave Prateada de Rodovalho, cerca de um em cada sete.
    .goto 1443,23.73,40.49,8,0
    .goto 1443,24.54,44.05,8,0
    .goto 1443,25.34,47.8,8,0
    .goto 1443,25.53,38.85,8,0
    .goto 1443,26.16,36.65,8,0
    .goto 1443,26.43,41.19,8,0
    .goto 1443,27.9,37.43,8,0
    .goto 1443,28.15,34.2,8,0
    .complete -6142,1 >>Interaja com |cMC_PICK_Marisco de Casca Mole Gigante|r |cff9a9a9a(Mariscos de Casca Mole Gigantes, no fundo do mar)|r
    .goto 1443,30.6,31.9
    .complete -6142,1 >>Use |cMC_LOOT_Marisco de Casca Mole|r |cff9a9a9a(Marisco de Casca Mole: abra nas bolsas)|r
    .use 15874
    .goto 1443,32.5,33.3,40,0
    .goto 1443,32.9,26.8,40,0
    .goto 1443,36,23.4,40,0
    .complete -6142,1 >>Colete |cMC_LOOT_Carne de Marisco de Casca Mole|r (Tiscoral Enfurecido) |cff9a9a9a(Debaixo d'água)|r
    .goto 1443,33.4,30.1,40,0
    .goto 1443,34.9,31.4,40,0
    .goto 1443,34.5,34.2,40,0
    .goto 1443,31.8,34.8,40,0
    .complete -6161,1 >>Colete |cMC_LOOT_Chave Prateada de Rodovalho|r (Rastejante Estalo-seco, Tenaz Estalo-seco) |cff9a9a9a(Chave Prateada de Rodovalho, dos caranguejos Secoestalo)|r
step
    >>|cffffd100{area:598=Sar'theris Strand}|r
    .goto 1443,28.44,7.86
    .complete -6161,2 >>Colete |cMC_LOOT_Chave Dourada de Rodovalho|r (Maledicente Lâmina Fugídia) |cff9a9a9a(Chave Dourada de Rodovalho, das nagas Sibilâmina)|r
step
    .se onquest,6143
    .se level,>=,34
    >>Fique na metade sul da praia, onde a chave de Rackmore cai: oito Mirmidões (34-35) andam ali entre as Nagas, Feiticeiras e Guerreiros (32-34). Cuidado: a metade norte pertence às Bruxas do Mar (35-36, conjuradoras) e, na sua ponta, aos Caçamarés (36-37): fique ao sul do meio da praia.
    .goto 1443,32.2,21.5
    .complete -6143,1 >>Mate |cMC_ENEMY_Mirmidão Sibilâmina|r |cff9a9a9a(Mirmidão Sibilâmina, na metade sul da praia)|r
    .goto 1443,36,23.3,40,0
    .goto 1443,35.5,27.2,24,0
    .goto 1443,36.7,21.2,26,0
    .goto 1443,38.5,23.7,15,0
    .goto 1443,38.5,21.3,18,0
    .goto 1443,41.7,19.4,20,0
    .complete -6143,2 >>Mate |cMC_ENEMY_Naga Sibilâmina|r
    .goto 1443,31.42,22.13,8,0
    .goto 1443,31.57,17.02,8,0
    .goto 1443,32.94,23.32,8,0
    .goto 1443,35.91,28.84,8,0
    .goto 1443,36.05,24.78,8,0
    .goto 1443,38.97,20.12,8,0
    .complete -6143,3 >>Mate |cMC_ENEMY_Feiticeira Sibilâmina|r
step
    >>|cffffd100Baú de Rodovalho|r
    >>Nade até {area:2406=Ranazjar Isle}, na ponta extrema norte: o Baú de Rodovalho fica na margem, ao lado da Estátua de Serpente. Abra-o com as duas chaves; não mexa na estátua.
    .goto 1443,30,8.7
    .turnin -6161 >>Entregue O tesouro de Rodovalho! - |cMC_FRIENDLY_Baú de Rodovalho|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    .goto 1443,22.61,71.92
    .turnin -6142 >>Entregue Boa isca - |cMC_FRIENDLY_Mai'Lahii|r
step
    .se complete,6143
    >>|cffffd100Druzelger Ganchomagriço|r
    .goto 1443,23.21,72.88
    .turnin -6143 >>Entregue Camarão que dorme a onda leva - |cMC_FRIENDLY_Druzelger Ganchomagriço|r
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/30-40/03-stranglethorn-vale
#levels 34-36
#name 34-36 {zone:1434=Stranglethorn Vale}
#group Magrão Community
#next P:horde/30-40/04-dustwallow-marsh

step << Warrior/Paladin/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Voe para {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step << Druid
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Voe de {area:2408=Shadowprey Village} para {area:1638=Thunder Bluff} e treine com Turak Runa Totem em {area:1639=Elder Rise}; de lá, siga voando até {zone:1454=Orgrimmar}.
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
    .goto 1456,76.89,29.93 << Druid
    .trainer >>Treine suas magias de classe
step << Druid
    >>|cffffd100De volta a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step
    >>|cffffd100Keldran|r
    >>Keldran fica em Valley of Spirits, no lado oeste da cidade.
    .goto 1454,22.23,53.33
    .turnin -1436 >>Entregue Relações da Aliança - |cMC_FRIENDLY_Keldran|r
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Instrutores de {zone:1454=Orgrimmar}|r
    >>Treine enquanto estiver na cidade.
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,42.77,51.38 << Rogue
    .goto 1454,47.91,46.15 << Warlock
    .goto 1454,35.72,86.9 << Priest
    .goto 1454,38.3,85.65 << Mage
    .goto 1454,66.25,18.6 << Hunter
    .goto 1454,79.6,31.34 << Warrior
    .trainer >>Treine suas magias de classe
step
    >>|cffffd100Voe até {area:392=Ratchet}|r
    >>Primeiro {area:35=Booty Bay}: o barco dos goblins sai de {area:392=Ratchet} para lá, e todas as missões de {area:35=Booty Bay} são para o norte do vale, até onde você depois segue a pé.
    .fly Ratchet,392 >>Voe para {area:392=Ratchet}
step
    >>|cffffd100{area:392=Ratchet}|r
    >>Gasganete espera no andar de cima da casa ao lado do mestre de voo; Mestre Portuário Caruncho fica nas docas, ao lado do barco.
    .goto 1413,62.64,36.29
    .turnin -1178 >>Entregue Patrocínio goblínico - |cMC_FRIENDLY_Gasganete|r
    .goto 1413,62.64,36.29
    .accept 1180 >>Aceite Patrocínio goblínico - |cMC_FRIENDLY_Gasganete|r |cff9a9a9a(Gasganete: para Mestre Portuário Lozgil em {area:35=Booty Bay}, para onde o barco vai)|r
    .req nivel=29;pre=1178
    .goto 1413,63.3,38.43
    .turnin -1111 >>Entregue Mestre Portuário Caruncho - |cMC_FRIENDLY_Mestre Portuário Caruncho|r
    >>As peças de Dizzywig voltam para Kravel em {area:439=Shimmering Flats}, fora da rota: deixe-as.
step
    >>|cffffd100Barco para {area:35=Booty Bay}|r
    .goto 1413,63.4,38.5,20
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Mestre Portuário Lozgil fica no píer onde o barco atraca. A loja de Drizzlik fica no prédio a leste da estalagem; Cranque Mirrabolha está no andar de baixo da estalagem, Barão Rezingada, Kebok e Krazek no andar de cima, e Gringer, o mestre de voo, no deque superior.
    .goto 1434,26.3,73.49
    .turnin -1180 >>Entregue Patrocínio goblínico - |cMC_FRIENDLY_Mestre Portuário Lozgil|r
    .goto 1434,26.3,73.49
    .accept 1181 >>Aceite Patrocínio goblínico - |cMC_FRIENDLY_Mestre Portuário Lozgil|r
    .req nivel=29;pre=1180
    .goto 1434,28.23,77.55
    .accept 575 >>Aceite Oferta e demanda - |cMC_FRIENDLY_Drizzlik|r |cff9a9a9a(Drizzlik, lá dentro)|r
    .req nivel=26
    .goto 1434,28.15,77.54
    .vendor >>Venda o lixo
    .goto 1434,27.05,77.15
    .accept 605 >>Aceite Estilhaços azuis cantantes - |cMC_FRIENDLY_Cranque Mirrabolha|r |cff9a9a9a(Cranque Mirrabolha, lá dentro, no andar de baixo)|r
    .req nivel=30
    .goto 1434,27.16,76.89
    .turnin -1181 >>Entregue Patrocínio goblínico - |cMC_FRIENDLY_Barão Rezingada|r
    .goto 1434,26.96,77.23
    .accept 213 >>Aceite Abordagem hostil - |cMC_FRIENDLY_Kebok|r |cff9a9a9a(Kebok, no andar de cima)|r
    .req nivel=31
    .goto 1434,26.96,77.23
    .accept 189 >>Aceite Orelhas de Sanguescalpo - |cMC_FRIENDLY_Kebok|r
    .req nivel=30
    .goto 1434,26.93,77.2
    .accept 201 >>Aceite Investigue o acampamento - |cMC_FRIENDLY_Krazek|r |cff9a9a9a(Krazek, no andar de cima)|r
    .req nivel=28
    .goto 1434,26.8,77.09
    .fp Booty Bay,18 >>Aprenda a rota de voo: {area:35=Booty Bay} - |cMC_FRIENDLY_Gringer|r
step
    >>|cffffd100Grom'gol|r
    >>Saia de {area:35=Booty Bay} pelo túnel e siga a estrada para o norte até Grom'gol, o acampamento orc no lado oeste do vale. Fique na estrada: a selva ao lado está acima do seu nível.
    .goto 1434,32.1,28.78
    .accept 568 >>Aceite A defesa de Grom'gol - |cMC_FRIENDLY_Comandante Aggro'gosh|r
    .req nivel=33
    .goto 1434,32.1,27.75
    .accept 638 >>Aceite Matatroll - |cMC_FRIENDLY_Nimboya|r |cff9a9a9a(Nimboya: para o Planalto Arathi, mais adiante na rota)|r
    .req nivel=32;fechada=639
    .goto 1434,32.1,27.75
    .accept 581 >>Aceite A caçada ao Yennikan - |cMC_FRIENDLY_Nimboya|r
    .req nivel=30
    .goto 1434,32.18,27.72
    .accept 629 >>Aceite O Arrecife Torpe
    .req nivel=30
    .goto 1434,32.18,27.72
    .accept 596 >>Aceite Colares de osso ensanguentado
    .req nivel=30
    .goto 1434,32.48,29.26
    .fp Grom'gol,20 >>Aprenda a rota de voo: Grom'gol
step
    >>|cffffd100Acampamento de Rosarães Guima|r
    >>Siga a estrada para o norte saindo de Grom'gol; o acampamento de caça de Rosarães Guima fica na colina a nordeste do rio. Krazek quer que ele seja investigado: ande entre as tendas. Daqui em diante, guarde toda página de Grande Espinhaço: Veredas que saquear: Eucunha de Clides as recebe na sua próxima visita à Selva do Espinhaço.
    .goto 1434,35.58,10.5
    .accept 583 >>Aceite Boas-vindas à selva - |cMC_FRIENDLY_Eucunha de Clides|r
    .req nivel=28
    .goto 1434,35.58,10.86
    .turnin -583 >>Entregue Boas-vindas à selva - |cMC_FRIENDLY_Rosarães Guima|r
    .goto 1434,35.58,10.86
    .turnin -5762 >>Entregue Rosarães Guima - |cMC_FRIENDLY_Rosarães Guima|r
    .goto 1434,35.58,10.86
    .turnin -5763 >>Entregue Caçada na Selva do Espinhaço - |cMC_FRIENDLY_Rosarães Guima|r
    .goto 1434,35.58,10.86
    .accept 194 >>Aceite Maestria em raptores - |cMC_FRIENDLY_Rosarães Guima|r
    .req nivel=28;pre=583
    .goto 1434,35.55,10.55
    .accept 185 >>Aceite Maestria em tigres - |cMC_FRIENDLY_Merília Ceireles|r
    .req nivel=28;pre=583
    .goto 1434,35.49,10.55
    .accept 190 >>Aceite Maestria em panteras - |cMC_FRIENDLY_Raciliano Gramos|r
    .req nivel=28;pre=583
    .goto 1434,35.65,10.59
    .complete -201 >>Complete Investigue o acampamento
step
    >>|cffffd100{area:100=Nesingwary's Expedition}: vá matando estes pelo caminho|r
    >>Crocoliscos do Rio ficam ao longo do rio, abaixo do acampamento. Tigres-do-espinhaço Jovens rondam a oeste do acampamento, Panteras Jovens a leste dele. Siga para oeste, passando pelo acampamento. Raptores-do-espinhaço (33-34) caçam nas clareiras, e os trolls Sanguescalpo ocupam as ruínas da costa: qualquer Sanguescalpo pode deixar cair uma presa. Pingente de Myzrael cai muito raramente deles: se cair, leia.
    .goto 1434,34.34,9.2,40,0
    .goto 1434,36.84,10.43,22,0
    .goto 1434,40.6,13.6,40,0
    .complete -575,1 >>Colete |cMC_LOOT_Pele de Crocolisco Grande do Rio|r (Crocolisco do Rio)
    .goto 1434,34.7,12.7,40,0
    .goto 1434,32.9,10.2,40,0
    .goto 1434,31,8,40,0
    .goto 1434,35.9,7.3,21,0
    .goto 1434,37.21,8.3,19,0
    .goto 1434,37.2,11.4,40,0
    .goto 1434,37,14.1,40,0
    .goto 1434,38.9,14.4,40,0
    .complete -185,1 >>Mate |cMC_ENEMY_Tigre-do-espinhaço Jovem|r
    .goto 1434,39.81,11,40,0
    .goto 1434,41.5,13.1,40,0
    .goto 1434,41.3,8.1,40,0
    .goto 1434,42.2,10.2,40,0
    .goto 1434,42.7,13,40,0
    .complete -190,1 >>Mate |cMC_ENEMY_Pantera Jovem|r
    .goto 1434,34.3,14.6,40,0
    .goto 1434,33.9,16.1,40,0
    .goto 1434,33,13.5,40,0
    .goto 1434,31.7,14,40,0
    .goto 1434,31.4,12.2,40,0
    .goto 1434,30.5,17.4,40,0
    .goto 1434,30.7,19.4,40,0
    .goto 1434,29.4,19.5,40,0
    .complete -581,1 >>Colete |cMC_LOOT_Presa de Sanguescalpo|r (Guerreiro Sanguescalpo, Catador Sanguescalpo, Atirador de Machados Sanguescalpo)
step
    >>|cffffd100Acampamento de Rosarães Guima|r
    .goto 1434,35.55,10.55
    .turnin -185 >>Entregue Maestria em tigres - |cMC_FRIENDLY_Merília Ceireles|r
    .goto 1434,35.55,10.55
    .accept 186 >>Aceite Maestria em tigres - |cMC_FRIENDLY_Merília Ceireles|r
    .req nivel=28;pre=185
    .goto 1434,35.49,10.55
    .turnin -190 >>Entregue Maestria em panteras - |cMC_FRIENDLY_Raciliano Gramos|r
    .goto 1434,35.49,10.55
    .accept 191 >>Aceite Maestria em panteras - |cMC_FRIENDLY_Raciliano Gramos|r
    .req nivel=28;pre=190
step
    >>|cffffd100{zone:1434=Stranglethorn Vale}: vá matando estes pelo caminho|r
    >>Os Tigres-do-espinhaço (32) vagam pelas colinas a oeste do acampamento e a leste dele rumo ao lago: a seta leva você aos do leste, no caminho para os geólogos. As Panteras (32) vagam pelas clareiras a oeste e sudoeste do acampamento. Os Geólogos da Empreendimentos S.A. (34-36), que carregam os Cristais Rolados, trabalham nos acampamentos perto de {area:37=Lake Nazferiti}, a sudeste do acampamento. Cuidado: Agentes da Empreendimentos S.A.
    .goto 1434,45,15,40,0
    .goto 1434,44,13.4,40,0
    .goto 1434,46.4,12.8,40,0
    .goto 1434,46.7,17.7,40,0
    .goto 1434,47.7,12.4,40,0
    .complete -186,1 >>Mate |cMC_ENEMY_Tigre-do-espinhaço|r
    .goto 1434,46.3,21.4,40,0
    .goto 1434,46.5,19.2,40,0
    .goto 1434,44.8,22.8,40,0
    .goto 1434,44,20.7,40,0
    .goto 1434,43.6,23,40,0
    .goto 1434,44.2,17.9,40,0
    .goto 1434,44.8,16.4,40,0
    .goto 1434,42.7,18.9,40,0
    .complete -213,1 >>Colete |cMC_LOOT_Cristal Rolado|r (Geólogo da Empreendimentos S.A.) |cff9a9a9a(Cristais Rolados, dos geólogos dos acampamentos do leste)|r
    .goto 1434,30.4,11.3,40,0
    .goto 1434,30.5,13.4,40,0
    .goto 1434,30.3,9,40,0
    .goto 1434,28.9,9.8,40,0
    .goto 1434,28.4,12.6,40,0
    .goto 1434,28.9,14.5,40,0
    .goto 1434,30.2,15.7,40,0
    .goto 1434,28.5,16.3,40,0
    .complete -191,1 >>Mate |cMC_ENEMY_Pantera|r
step
    >>|cffffd100Acampamento de Rosarães Guima|r
    .goto 1434,35.49,10.55
    .turnin -191 >>Entregue Maestria em panteras - |cMC_FRIENDLY_Raciliano Gramos|r
    .goto 1434,35.49,10.55
    .accept 192 >>Aceite Maestria em panteras - |cMC_FRIENDLY_Raciliano Gramos|r |cff9a9a9a(As Panteras Umbragorja vêm bem mais tarde, perto de Grom'gol)|r
    .req nivel=28;pre=191
    .goto 1434,35.55,10.55
    .turnin -186 >>Entregue Maestria em tigres - |cMC_FRIENDLY_Merília Ceireles|r
    .goto 1434,35.55,10.55
    .accept 187 >>Aceite Maestria em tigres - |cMC_FRIENDLY_Merília Ceireles|r
    .req nivel=28;pre=186
step
    >>|cffffd100Tigres-do-espinhaço Anciões|r
    >>Os Tigres-do-espinhaço Anciões (34-35) vagam pelas colinas a sudoeste do acampamento. Cuidado: acampamentos de trolls ficam perto da área dos tigres, e os trolls podem entrar na briga se você puxar sem cuidado.
    .goto 1434,33.8,18.4,40,0
    .goto 1434,35.5,19.1,36,0
    .goto 1434,32.2,19.1,40,0
    .goto 1434,31.5,17,40,0
    .complete -187,1 >>Mate |cMC_ENEMY_Tigre-do-espinhaço Ancião|r
step
    >>|cffffd100Acampamento de Rosarães Guima|r
    >>De volta ao norte, até o acampamento.
    .goto 1434,35.55,10.55
    .turnin -187 >>Entregue Maestria em tigres - |cMC_FRIENDLY_Merília Ceireles|r
    .goto 1434,35.55,10.55
    .accept 188 >>Aceite Maestria em tigres - |cMC_FRIENDLY_Merília Ceireles|r
    .req nivel=28;pre=187
step
    >>|cffffd100Thoroughly Scavenged Supplies|r
    >>Na caminhada para oeste a partir do acampamento de Nesingwary, uma pilha de Thoroughly Scavenged Supplies está à beira da trilha: ela inicia Anything of Value, cujos Carregamentos Roubados estão em {area:102=Ruins of Zul'Kunda}, na costa à frente.
    .goto 1434,31.5,12.85
    .accept 97328 >>Aceite Anything of Value - |cMC_FRIENDLY_Thoroughly Scavenged Supplies|r
    .req nivel=30
step
    >>|cffffd100{area:301=The Savage Coast}: vá matando estes pelo caminho|r
    .goto 1434,34.2,6.6,40,0
    .goto 1434,36.1,7.5,40,0
    .goto 1434,30.7,3.27,39,0
    .goto 1434,26.7,18.3,40,0
    .goto 1434,24.2,17.5,40,0
    .goto 1434,47.3,6.1,40,0
    .goto 1434,48.7,9.3,40,0
    .complete -605,1 >>Colete |cMC_LOOT_Estilhaço de Cristal Cantante|r (Basilisco Petragorja, Basilisco da Serra dos Cristais)
    .goto 1434,31.4,12.2,40,0
    .goto 1434,31.7,14,40,0
    .goto 1434,33,13.5,40,0
    .goto 1434,34.3,14.6,40,0
    .goto 1434,33.9,16.1,40,0
    .goto 1434,30.5,17.4,40,0
    .goto 1434,30.7,19.4,40,0
    .goto 1434,30,21.2,40,0
    .complete -189,1 >>Colete |cMC_LOOT_Orelha de Sanguescalpo|r (Catador Sanguescalpo, Guerreiro Sanguescalpo, Atirador de Machados Sanguescalpo)
    .goto 1434,27.6,14.9,28,0
    .goto 1434,26.6,16.8,40,0
    .goto 1434,24.2,15.8,35,0
    .complete -194,1 >>Mate |cMC_ENEMY_Raptor-do-espinhaço|r
step
    >>|cffffd100Zimmix Sputterspark|r
    >>Zimmix Sputterspark está preso na borda leste de {area:102=Ruins of Zul'Kunda}; as cargas roubadas ficam entre as ruínas ao redor dele. Os batedores, caçadores e místicos Escalpo Sangrento (34-35) de lá carregam a Chave Primitiva dele: Mestre Portuário Lozgil em {area:35=Booty Bay} recebe as cargas.
    .goto 1434,23.46,12.79
    .accept 97329 >>Aceite Where's the Key? - |cMC_FRIENDLY_Zimmix Sputterspark|r
    .req nivel=30
    .goto 1434,24.25,12.24,8,0
    .goto 1434,24.94,9.59,8,0
    .complete -97328,1 >>Colete |cMC_LOOT_Carregamento Roubado|r (Stolen Shipment) |cff9a9a9a(Carregamentos Roubados, nas ruínas)|r
    .goto 1434,23.4,12.9,40,0
    .goto 1434,23.4,10.7,40,0
    .goto 1434,25.6,11.7,40,0
    .goto 1434,25,9.7,40,0
    .goto 1434,23.2,9,40,0
    .goto 1434,26.2,13.4,15,0
    .complete -97329,1 >>Colete |cMC_LOOT_Chave Primitiva|r (Místico Sanguescalpo, Senhor das Feras Sanguescalpo, Caçador de Cabeças Sanguescalpo) |cff9a9a9a(Chave Primitiva, dos Batedores, Caçadores e Místicos Sanguescalpo)|r
    .goto 1434,23.38,12.75
    .turnin -97329 >>Entregue Where's the Key? - |cMC_FRIENDLY_Zimmix Sputterspark|r
step
    >>|cffffd100Escolte Zimmix Sputterspark|r
    >>Leve Zimmix Sputterspark para fora das ruínas e mantenha-o vivo: Lozgil recebe a notícia quando ele estiver a salvo.
    .goto 1434,23.38,12.75
    .accept 97331 >>Aceite Zimmix's Great Escape - |cMC_FRIENDLY_Zimmix Sputterspark|r
    .req nivel=30;pre=97329
    .goto 1434,26.8,11.4
    .complete -97331 >>Complete Zimmix's Great Escape
    >>Escolte Zimmix Sputterspark para fora das ruínas e mantenha-o vivo: Lozgil recebe a notícia quando ele estiver a salvo.
step
    >>|cffffd100Acampamento de Rosarães Guima|r
    .goto 1434,35.58,10.86
    .turnin -194 >>Entregue Maestria em raptores - |cMC_FRIENDLY_Rosarães Guima|r
    .goto 1434,35.58,10.86
    .accept 195 >>Aceite Maestria em raptores - |cMC_FRIENDLY_Rosarães Guima|r
    .req nivel=28;pre=194
step
    >>|cffffd100Raptores Batecauda|r
    >>Na volta para o sul, até Grom'gol, os Raptores Batecauda (35-36) caçam na selva entre o acampamento e Grom'gol: eles contam para Rosarães e para Comandante Aggro'gosh. Cuidado: os de nível 36 podem estar dois níveis acima de você: puxe um de cada vez. Ervas Carnívoras (36-38) estão enraizadas na selva ao sul dos raptores: contorne-as.
    .goto 1434,32.5,23.9,40,0
    .goto 1434,33.7,25,40,0
    .goto 1434,35.8,26.7,40,0
    .goto 1434,37.8,27.5,40,0
    .goto 1434,38.7,25.3,40,0
    .goto 1434,39,21.9,40,0
    .goto 1434,38.1,20.1,40,0
    .goto 1434,39.3,19.1,40,0
    .complete -568,1 >>Mate |cMC_ENEMY_Raptor Batecauda|r
step
    >>|cffffd100Grom'gol|r
    >>Comandante Aggro'gosh fica no meio de Grom'gol, Nimboya perto da torre do zepelim, e Clarividente Mok'thardin, ao lado do mestre de voo.
    .goto 1434,32.1,28.78
    .turnin -568 >>Entregue A defesa de Grom'gol - |cMC_FRIENDLY_Comandante Aggro'gosh|r
    .goto 1434,32.1,28.78
    .accept 569 >>Aceite A defesa de Grom'gol - |cMC_FRIENDLY_Comandante Aggro'gosh|r
    .req nivel=33;pre=568
    .goto 1434,32.1,27.75
    .turnin -581 >>Entregue A caçada ao Yennikan - |cMC_FRIENDLY_Nimboya|r
    .goto 1434,32.1,27.75
    .accept 582 >>Aceite Caçando cabeças - |cMC_FRIENDLY_Nimboya|r
    .req nivel=30;pre=581
    .goto 1434,32.08,29.15
    .accept 570 >>Aceite O encantamento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r |cff9a9a9a(Clarividente Mok'thardin: as garras das panteras Umbragorja e a presa da tigresa ficam para o fim deste guia)|r
    .req nivel=33
step
    >>|cffffd100Voe até {area:35=Booty Bay}|r
    .fly Booty Bay,35 >>Voe para {area:35=Booty Bay}
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>A loja de Drizzlik fica no prédio a leste da estalagem; Cranque Mirrabolha está no andar de baixo da estalagem, e Barão Rezingada, Kebok e Krazek, no andar de cima, ao lado do mestre de voo. Mestre Portuário Lozgil fica no píer.
    .goto 1434,28.23,77.55
    .turnin -575 >>Entregue Oferta e demanda - |cMC_FRIENDLY_Drizzlik|r
    .goto 1434,28.23,77.55
    .accept 577 >>Aceite Algumas partes faltando - |cMC_FRIENDLY_Drizzlik|r
    .req nivel=31;pre=575
    .goto 1434,27.05,77.15
    .turnin -605 >>Entregue Estilhaços azuis cantantes - |cMC_FRIENDLY_Cranque Mirrabolha|r
    .goto 1434,26.96,77.23
    .turnin -213 >>Entregue Abordagem hostil - |cMC_FRIENDLY_Kebok|r
    .goto 1434,26.96,77.23
    .turnin -189 >>Entregue Orelhas de Sanguescalpo - |cMC_FRIENDLY_Kebok|r
    .goto 1434,26.93,77.2
    .turnin -201 >>Entregue Investigue o acampamento - |cMC_FRIENDLY_Krazek|r
    .goto 1434,26.3,73.49
    .turnin -97328 >>Entregue Anything of Value - |cMC_FRIENDLY_Mestre Portuário Lozgil|r
    .goto 1434,26.3,73.49
    .turnin -97331 >>Entregue Zimmix's Great Escape - |cMC_FRIENDLY_Mestre Portuário Lozgil|r
step
    >>|cffffd100Voe até Grom'gol|r
    .fly Grom'gol, >>Voe para Grom'gol
step
    .se level,<,35
    >>|cffffd100Nível 35|r
    >>Em seguida vêm as missões de O Arrecife Torpe e de Zul'Kunda, com Caçadores de Cabeças Sanguescalpo de nível 36-37. Ainda abaixo do 35 depois das entregas em {area:35=Booty Bay}? Os Tigres-do-espinhaço Anciões (34-35) vagam pelas colinas ao norte de Grom'gol, abaixo do acampamento de Rosarães: mate-os até o nível 35. Os Raptores Batecauda (35-36) ao lado deles são um nível acima.
    .goto 1434,32.2,19.1,40,0
    .goto 1434,31.5,17,40,0
    .goto 1434,33.8,18.4,40,0
    .goto 1434,35.5,19.1,36,0
    .xp 35 >>Alcance o nível 35 |cff9a9a9a(mate Tigre-do-espinhaço Ancião até subir)|r
step
    >>|cffffd100O Arrecife Torpe|r
    >>A noroeste do Acampamento Grom'gol, {area:104=Vile Reef} fica sob a água, perto do litoral. O Estilhaço de Tabuleta está no fundo do mar, junto às ruínas submersas; cuidado com o fôlego e com os murlocs.
    .goto 1434,24.65,22.86,8,0
    .goto 1434,24.73,23.06,8,0
    .complete -629,1 >>Colete |cMC_LOOT_Estilhaço de Tabuleta|r (Gri'lek, o Errante) |cff9a9a9a(Debaixo d'água)|r
step
    >>|cffffd100{area:102=Ruins of Zul'Kunda}: vá matando estes pelo caminho|r
    >>Os Caçadores de Cabeças Sanguescalpo (36-37) da aldeia da costa carregam as cabeças encolhidas. Cuidado: os de nível 37 podem estar dois acima de você: puxe um de cada vez pela borda da aldeia, nunca para o meio, junto com os Mandingueiros. Os trolls Sanguescalpo ocupam as ruínas costa acima, ao norte do recife, e a aldeia mais adiante; qualquer um pode deixar cair um Colar de Osso Ensanguentado.
    .goto 1434,29.4,19.5,40,0
    .goto 1434,30,21.2,40,0
    .goto 1434,30.7,19.4,40,0
    .goto 1434,30.5,17.4,40,0
    .goto 1434,33.9,16.1,40,0
    .goto 1434,34.3,14.6,40,0
    .goto 1434,33,13.5,40,0
    .goto 1434,31.4,12.2,40,0
    .complete -596,1 >>Colete |cMC_LOOT_Colar de Osso Ensanguentado|r (Atirador de Machados Sanguescalpo, Xamã Sanguescalpo, Guerreiro Sanguescalpo)
    .goto 1434,24.3,10.4,40,0
    .goto 1434,23,10.2,38,0
    .goto 1434,23.3,8.5,37,0
    .goto 1434,21.3,10.2,15,0
    .complete -582,1 >>Colete |cMC_LOOT_Cabeça Encolhida|r (Caçador de Cabeças Sanguescalpo)
step
    >>|cffffd100Grom'gol|r
    .goto 1434,32.1,27.75
    .turnin -582 >>Entregue Caçando cabeças - |cMC_FRIENDLY_Nimboya|r
    .goto 1434,32.18,27.72
    .turnin -596 >>Entregue Colares de osso ensanguentado
    .goto 1434,32.18,27.72
    .turnin -629 >>Entregue O Arrecife Torpe
    .goto 1434,32.29,27.92
    .vendor >>Venda o lixo
step
    >>|cffffd100{zone:1434=Stranglethorn Vale}: vá matando estes pelo caminho|r
    >>A leste das colinas de Mosh'Ogg, as Panteras Umbragorja (37-38) espreitam a selva rumo ao lago; as Tigresas-do-espinhaço andam pela mesma área e de vez em quando deixam cair uma presa imaculada. Crocoliscos Arapuca tomam o rio logo a oeste da selva; guarde as peles para Drizzlik.
    .goto 1434,36.5,35.2,40,0
    .goto 1434,38.5,33.5,40,0
    .goto 1434,39.1,35.4,40,0
    .goto 1434,38.5,37.4,40,0
    .goto 1434,37.3,39.1,40,0
    .goto 1434,37.78,41.74,25,0
    .goto 1434,39.7,40.5,40,0
    .goto 1434,41.1,40.3,40,0
    .complete -570,1 >>Colete |cMC_LOOT_Garra de Umbragorja|r (Pantera Umbragorja)
    .goto 1434,36.46,35.05,40,0
    .goto 1434,38.5,33.5,40,0
    .goto 1434,39.1,35.4,40,0
    .goto 1434,38.5,37.4,40,0
    .goto 1434,37.3,39.1,40,0
    .goto 1434,39.7,40.5,40,0
    .goto 1434,41.1,40.3,40,0
    .goto 1434,41.9,38.4,40,0
    .complete -570,2 >>Colete |cMC_LOOT_Presa Imaculada de Tigresa|r (Tigresa-do-espinhaço)
step
    >>|cffffd100Acampamento Mosh'Ogg|r
    >>Os ogros Mosh'Ogg acampam nas colinas logo a leste de Grom'gol, no seu caminho de volta. Mate 10 Brutamontes e 5 Mandingueiros (36-37); puxe um de cada vez. Cuidado: os de nível 37 podem estar dois acima de você: pegue-os pela borda oeste do acampamento, nunca dois juntos.
    .goto 1434,37.3,31,40,0
    .goto 1434,35.6,30.9,15,0
    .complete -569,1 >>Mate |cMC_ENEMY_Brutamontes Mosh'Ogg|r
    .goto 1434,38.2,30.1,15,0
    .goto 1434,37,28.7,15,0
    .goto 1434,36.9,31.3,40,0
    .complete -569,2 >>Mate |cMC_ENEMY_Mandingueiro Mosh'Ogg|r
step
    >>|cffffd100Grom'gol|r
    >>De volta a Grom'gol.
    .goto 1434,32.1,28.78
    .turnin -569 >>Entregue A defesa de Grom'gol - |cMC_FRIENDLY_Comandante Aggro'gosh|r
    .goto 1434,32.08,29.15
    .turnin -570 >>Entregue O encantamento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .goto 1434,32.08,29.15
    .accept 572 >>Aceite O encantamento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .req nivel=33;pre=570
    .goto 1434,32.1,27.75
    .accept 584 >>Aceite Cabeças do Clã Sanguescalpo - |cMC_FRIENDLY_Nimboya|r
    .req nivel=30;pre=582
step
    .se level,<,36
    >>|cffffd100Nível 36|r
    .goto 1434,38.8,31.3,40,0
    .goto 1434,39.7,28.5,40,0
    .goto 1434,40.3,23.7,40,0
    .goto 1434,41.1,20.6,40,0
    .goto 1434,40.2,17,40,0
    .goto 1434,41.9,16.3,40,0
    .xp 36 >>Alcance o nível 36 |cff9a9a9a(mate Crocolisco Arapuca até subir)|r
step
    .se onquest,188
    .se level,>=,36
    >>|cffffd100Sin'Dall|r
    .goto 1434,31.47,15.5,8,0
    .goto 1434,32.21,17.39,8,0
    .complete -188,1 >>Colete |cMC_LOOT_Pata de Sin'Dall|r (Sin'Dall)
step
    .se complete,188
    >>|cffffd100Acampamento de Rosarães Guima|r
    .goto 1434,35.55,10.55
    .turnin -188 >>Entregue Maestria em tigres - |cMC_FRIENDLY_Merília Ceireles|r
]===])

MagraoRegisterGuide("pt", [===[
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
    >>|cffffd100Zepelim para {zone:1454=Orgrimmar}|r
    .goto 1434,31.4,29.9,20
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>As paradas de {zone:1454=Orgrimmar} e da Encruzilhada ficam no caminho para quem vem do guia anterior; aberto sem nenhuma das missões dele no registro, o guia começa em {zone:1445=Dustwallow Marsh}.
    .goto 1454,51.5,45.6,20
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,57.57,53.13
    .collect 3713,3 >>Colete |cMC_LOOT_Temperos Reconfortantes|r (3) |cff9a9a9a(Temperos Reconfortantes, para Zé "Olho de Lama")|r
    .goto 1454,80.09,32.31 << Warrior
    .accept 1718 >>Aceite O ilhéu - |cMC_FRIENDLY_Sorek|r |cff9a9a9a(Sorek, Valley of Honor: para {area:720=Fray Island}, mais adiante neste guia (oferecida a partir do nível 30))|r << Warrior
    .req nivel=30 << Warrior
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100Voe para a Encruzilhada|r
    .fly Crossroads, >>Voe para Crossroads
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100Korran|r
    >>Korran fica ao lado do mestre de voo da Encruzilhada.
    .goto 1413,51.03,29.57
    .turnin -1148 >>Entregue Pedaços do enxame - |cMC_FRIENDLY_Korran|r
    .goto 1413,51.03,29.57
    .accept 1184 >>Aceite Pedaços do enxame - |cMC_FRIENDLY_Korran|r |cff9a9a9a(para Belgrom Pedramalho, em {zone:1454=Orgrimmar}, no fim deste guia)|r
    .req nivel=28;pre=1148
step
    >>|cffffd100Voar para o {area:378=Camp Taurajo}|r
    .fly Camp Taurajo,378 >>Voe para {area:378=Camp Taurajo}
step
    #label dustwallow
    >>|cffffd100{zone:1445=Dustwallow Marsh}|r
    .goto 1445,29.7,47.6,20
step
    >>|cffffd100{area:403=Shady Rest Inn}|r
    >>Siga para leste de {area:378=Camp Taurajo} pela estrada que entra no pântano. {area:403=Shady Rest Inn}, toda queimada, fica ao lado da estrada logo depois da divisa; o escudo, o distintivo e as pegadas de casco estão dentro e em volta da ruína.
    .goto 1445,29.64,47.63
    .accept 1268 >>Aceite Pegadas em forma de casco - |cMC_FRIENDLY_Pegadas de casco|r
    .req nivel=30
    .goto 1445,29.57,48.53
    .accept 1251 >>Aceite O escudo negro - |cMC_FRIENDLY_Escudo Negro|r
    .req nivel=30
    .goto 1445,29.74,48.21
    .accept 1269 >>Aceite Tenente Paval Reethe - |cMC_FRIENDLY_Insígnia da Guarda de Theramore|r
    .req nivel=30
step
    >>|cffffd100{zone:1445=Dustwallow Marsh}|r
    .goto 1445,35.1,38.3,20
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Pegue a estrada para o norte na bifurcação até a aldeia ogra de Muralha Verde.
    .goto 1445,35.06,38.25
    .accept 1177 >>Aceite Fome! - |cMC_FRIENDLY_Esmagabarro Pé-sujo|r |cff9a9a9a(Esmagabarro Pé-sujo, na borda sul da aldeia, onde chega a estrada)|r
    .req nivel=32
    .goto 1445,36.34,31.81
    .turnin -1269 >>Entregue Tenente Paval Reethe - |cMC_FRIENDLY_Krog|r
    .goto 1445,36.34,31.81
    .turnin -1251 >>Entregue O escudo negro - |cMC_FRIENDLY_Krog|r
    .goto 1445,36.34,31.81
    .accept 1321 >>Aceite O escudo negro - |cMC_FRIENDLY_Krog|r
    .req nivel=30;pre=1251
    .goto 1445,36.34,31.81
    .turnin -1268 >>Entregue Pegadas em forma de casco - |cMC_FRIENDLY_Krog|r
    .goto 1445,35.51,31.89
    .fp Brackenwall Village,55 >>Aprenda a rota de voo: {area:496=Brackenwall Village}
    .goto 1445,35.21,30.55
    .accept 1201 >>Aceite Os espiões de Theramore - |cMC_FRIENDLY_Nazir Piquessangue|r
    .req nivel=30
    .goto 1445,36.45,30.85
    .turnin -1321 >>Entregue O escudo negro
    .goto 1445,36.45,30.85
    .accept 1322 >>Aceite O escudo negro
    .req nivel=30;pre=1321
step
    .se level,>=,36
    >>|cffffd100Inácio "Cascão"|r
    >>Siga para o norte até {area:502=Witch Hill}. O Cascão fica no pé do morro; escolte-o enquanto ele colhe as folhas logo ao sul dali.
    .goto 1445,46.82,17.53
    .accept 1270 >>Aceite A fuga do Cascão - |cMC_FRIENDLY_Inácio "Cascão"|r
    .req nivel=36
    .complete -1270 >>Complete A fuga do Cascão
step
    >>|cffffd100Murlocs Lamapina|r
    >>Os murlocs Lamapina lotam a costa a leste e a nordeste do {area:502=Witch Hill}; todo tipo deixa cair cabeças.
    .goto 1445,54.5,15.4,40,0
    .goto 1445,56.8,17,40,0
    .goto 1445,57.6,15.6,40,0
    .goto 1445,58.6,15.7,40,0
    .goto 1445,58.19,10.65,40,0
    .goto 1445,59.8,7.7,40,0
    .goto 1445,63,7.5,40,0
    .goto 1445,62.4,18.58,40,0
    .complete -1177,1 >>Colete |cMC_LOOT_Cabeça de Lamapina|r (Murloc Lamapina, Oráculo Lamapina, Correcosta Lamapina)
step
    >>|cffffd100Zé "Olho de Lama"|r
    >>Zé mora no {area:497=Swamplight Manor} a sudeste do {area:502=Witch Hill}.
    .goto 1445,55.35,25.86
    .accept 1238 >>Aceite O relatório perdido - |cMC_FRIENDLY_Terra Solta|r |cff9a9a9a(Terra Solta, ao lado do solar)|r
    .req nivel=30
    .goto 1445,55.37,26.16
    .accept 1218 >>Aceite Temperos Reconfortantes - |cMC_FRIENDLY_Zé "Olho de Lama"|r
    .req nivel=30
    .goto 1413,55.1,32.09
    .collect 3713,3 >>Colete |cMC_LOOT_Temperos Reconfortantes|r (3) |cff9a9a9a(Temperos Reconfortantes, se você não comprou em {zone:1454=Orgrimmar})|r
    .goto 1445,55.37,26.16
    .turnin -1218 >>Entregue Temperos Reconfortantes - |cMC_FRIENDLY_Zé "Olho de Lama"|r
    .goto 1445,55.37,26.16
    .accept 1206 >>Aceite Zé "olho em falta" - |cMC_FRIENDLY_Zé "Olho de Lama"|r
    .req nivel=30;pre=1218
step
    >>|cffffd100{area:496=Brackenwall Village}: vá matando estes pelo caminho|r
    >>Atravesse o pântano de volta para oeste. As Tocaieiras Presanegra (36-37) e as Cospeçonhas (37-38) nas cristas ao norte da Muralha Verde deixam cair as bolsas de veneno. Infiltradores de Theramore (35-36) se esgueiram pela mesma mata: estão furtivos, então olhe com atenção. As aranhas Névoa Negra infestam a entrada da caverna a noroeste da Muralha Verde; todo tipo deixa cair olhos.
    .goto 1445,56.2,23.5,40,0
    .goto 1445,58.82,21.65,40,0
    .goto 1445,53,23.4,40,0
    .goto 1445,49.75,23.11,26,0
    .goto 1445,49,26.4,40,0
    .goto 1445,45.04,27.58,15,0
    .goto 1445,44.12,30.36,25,0
    .goto 1445,43.61,35.15,23,0
    .complete -1322,1 >>Colete |cMC_LOOT_Vesícula de Peçonha Ácida|r (Tocaieira Presanegra, Aranha Presanegra, Cospeçonha Presanegra) |cff9a9a9a(Toda aranha Presanegra os solta: Rondadores, Aranhas, Cuspidores de Veneno e as Aranhas Presanegra Gigantes)|r
    .goto 1445,34.6,24.7,34,0
    .goto 1445,34.9,21.4,40,0
    .goto 1445,32.8,22.5,40,0
    .goto 1445,30.8,21.4,40,0
    .complete -1206,1 >>Colete |cMC_LOOT_Olho Névoa Negra Inteiro|r (Aranha Névoa Negra, Reclusa Névoa Negra, Tocaieira Névoa Negra)
    .goto 1445,38.9,22.9,40,0
    .goto 1445,38.2,26.3,40,0
    .goto 1445,41.79,25.77,36,0
    .goto 1445,44.05,27.34,15,0
    .goto 1445,43.03,30.39,30,0
    .goto 1445,40.61,34.95,40,0
    .goto 1445,38.06,33.95,15,0
    .goto 1445,36.68,35.58,15,0
    .complete -1201,1 >>Mate |cMC_ENEMY_Infiltrador de Theramore|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    .goto 1445,35.21,30.55
    .turnin -1238 >>Entregue O relatório perdido - |cMC_FRIENDLY_Nazir Piquessangue|r
    .goto 1445,35.21,30.55
    .turnin -1201 >>Entregue Os espiões de Theramore - |cMC_FRIENDLY_Nazir Piquessangue|r
    .goto 1445,35.21,30.55
    .accept 1202 >>Aceite As docas de Theramore - |cMC_FRIENDLY_Nazir Piquessangue|r
    .req nivel=30;pre=1201
    .goto 1445,36.45,30.85
    .turnin -1322 >>Entregue O escudo negro
    .goto 1445,36.45,30.85
    .accept 1323 >>Aceite O escudo negro
    .req nivel=30;pre=1322
    .goto 1445,36.34,31.81
    .turnin -1323 >>Entregue O escudo negro - |cMC_FRIENDLY_Krog|r
step
    >>|cffffd100O interrogatório de Reethe|r
    >>No caminho para leste, Ogron espera no {area:2302=Quagmire} a leste da aldeia. Siga-o até Reethe e mantenha-o vivo na luta que começa: Recruta Hallan e Escaramuçadores de Theramore (36) entram nela.
    .goto 1445,40.9,36.61
    .accept 1273 >>Aceite O interrogatório de Reethe - |cMC_FRIENDLY_Ogron|r
    .req nivel=30;pre=1269
    .goto 1445,42.6,38.1
    .complete -1273 >>Complete O interrogatório de Reethe
step
    >>|cffffd100Zé "Olho de Lama"|r
    >>Siga para leste até {area:497=Swamplight Manor}.
    .goto 1445,55.35,25.86
    .accept 1239 >>Aceite A cabeça decepada - |cMC_FRIENDLY_Terra Solta|r |cff9a9a9a(Terra Solta, agora que Nazir Piquessangue leu o relatório)|r
    .req nivel=30;pre=1238
    .goto 1445,55.37,26.16
    .turnin -1206 >>Entregue Zé "olho em falta" - |cMC_FRIENDLY_Zé "Olho de Lama"|r
    .goto 1445,55.37,26.16
    .turnin -1203 >>Entregue Zé precisa de uma lâmina - |cMC_FRIENDLY_Zé "Olho de Lama"|r
    .req pronta=1
step
    >>|cffffd100As docas de Theramore|r
    >>Para o sudeste do solar até {area:513=Theramore Isle}: a Maleta do Capitão está no fundo do mar diante das docas, no lado leste da ilha. Entre e saia nadando e fique longe dos píeres e da cidade: os guardas de Theramore são de nível 53-57, e morrer aqui significa uma longa corrida de volta desde o curandeiro espiritual. Mangualamas Jovens (40-41) circulam na água em volta das docas: pegue a maleta e saia nadando direto.
    .goto 1445,71.5,51.2
    .complete -1202,1 >>Colete |cMC_LOOT_Documentos do Capitão|r (Maleta do Capitão) |cff9a9a9a(Debaixo d'água)|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Volte para o oeste, até a Aldeia Muralha Verde, com a cabeça: Esmagabarro Pé-sujo fica na borda sul da aldeia, onde a estrada chega, e Nazir Piquessangue e Krog, na aldeia.
    .goto 1445,35.06,38.25
    .turnin -1177 >>Entregue Fome! - |cMC_FRIENDLY_Esmagabarro Pé-sujo|r
    .goto 1445,35.21,30.55
    .turnin -1202 >>Entregue As docas de Theramore - |cMC_FRIENDLY_Nazir Piquessangue|r
    .goto 1445,35.21,30.55
    .turnin -1239 >>Entregue A cabeça decepada - |cMC_FRIENDLY_Nazir Piquessangue|r
    .goto 1445,35.21,30.55
    .accept 1240 >>Aceite O troll mandingueiro - |cMC_FRIENDLY_Nazir Piquessangue|r
    .req nivel=30;pre=1239
    .goto 1445,36.34,31.81
    .turnin -1273 >>Entregue O interrogatório de Reethe - |cMC_FRIENDLY_Krog|r
step
    .se level,<,36
    >>|cffffd100Nível 36|r
    >>As últimas missões de {zone:1443=Desolace} são de nível 36-39. Ainda abaixo do 36 depois das entregas na Muralha Verde? Os Crocolíscos Secâmoro (35-36) ao longo do rio a leste da aldeia são os mais próximos do seu nível: mate-os até o nível 36.
    .goto 1445,46.1,21.1,40,0
    .goto 1445,44.8,19.3,40,0
    .goto 1445,48.9,22.1,40,0
    .goto 1445,51.4,20.2,40,0
    .goto 1445,40.6,26.8,40,0
    .goto 1445,38.1,28.9,40,0
    .goto 1445,36.7,26.6,40,0
    .xp 36 >>Alcance o nível 36 |cff9a9a9a(mate Crocolísco Secâmoro até subir)|r
step
    >>|cffffd100Voe para {area:392=Ratchet}|r
    .fly Ratchet,392 >>Voe para {area:392=Ratchet}
step
    >>|cffffd100{area:392=Ratchet}|r
    >>Cáliper Porcatraca fica no andar de baixo da casa de Gazlowe, junto ao mestre de voo, rumo às docas.
    .goto 1413,62.33,37.65
    .turnin -1270 >>Entregue A fuga do Cascão - |cMC_FRIENDLY_Cáliper Porcatraca|r
step << Warrior
    >>|cffffd100A contenda|r
    >>Siga para o sul pela costa de {area:392=Ratchet} até {area:720=Fray Island}. Klannoc Macleod fica junto à arena: pise na grade para começar a luta; os desafiantes vêm um de cada vez e, por fim, Grande Gui (33).
    .goto 1413,68.6,49.11
    .turnin -1718 >>Entregue O ilhéu - |cMC_FRIENDLY_Klannoc Macleod|r
    .goto 1413,68.6,49.11
    .accept 1719 >>Aceite A contenda - |cMC_FRIENDLY_Klannoc Macleod|r
    .req nivel=30;pre=1718
    .goto 1413,68.6,48.7
    .complete -1719 >>Complete A contenda
    .goto 1413,68.6,49.11
    .turnin -1719 >>Entregue A contenda - |cMC_FRIENDLY_Klannoc Macleod|r
step << Warrior
    >>|cffffd100Mestre de voo de {area:392=Ratchet}|r
    >>Volte para o norte pela costa até o Mestre de voo de {area:392=Ratchet}.
    .goto 1413,63.1,37.1,20
step
    >>|cffffd100Voe para {area:2408=Shadowprey Village}|r
    >>Voe para {area:2408=Shadowprey Village} a partir do Mestre de voo onde você está: o de {area:392=Ratchet}, ou o da Muralha Verde se não tinha nada a fazer em {area:392=Ratchet}.
    .fly Shadowprey Village,2408 >>Voe para {area:2408=Shadowprey Village}
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    >>Taiga Crina Sábia e Druzelger Ganchomagriço ficam na aldeia.
    .goto 1443,23.21,72.88
    .accept 6143 >>Aceite Camarão que dorme a onda leva - |cMC_FRIENDLY_Druzelger Ganchomagriço|r |cff9a9a9a(Druzelger Ganchomagriço: os Lâminas Serpeantes da Praia de Sar'theris, na volta da {area:599=Thunder Axe Fortress})|r
    .req nivel=32
    .goto 1443,25.69,68.16
    .accept 5381 >>Aceite Mão da Iruxos - |cMC_FRIENDLY_Taiga Crina Sábia|r |cff9a9a9a(Taiga Crina Sábia: Mão da Iruxos, na {area:599=Thunder Axe Fortress}, mais adiante nesta visita)|r
    .req nivel=32
step
    >>|cffffd100Aka'rai|r
    .goto 1443,25.31,67.17
    .accept 97265 >>Aceite Hate the Hatefury - |cMC_FRIENDLY_Aka'rai|r
    .req nivel=28
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    >>Siga a estrada para leste até {area:597=Ghost Walker Post}; Gurda Juba Agreste fica ao lado de Felgur Doiscortes.
    .goto 1443,56.22,59.56
    .accept 93225 >>Aceite Carved Centaur Totems - |cMC_FRIENDLY_Gurda Juba Agreste|r
    .req nivel=30;fechada=93224
    .goto 1443,56.17,59.49
    .accept 1366 >>Aceite Suvenir de centauro - |cMC_FRIENDLY_Felgur Doiscortes|r |cff9a9a9a(Felgur Doiscortes: a Suvenir de centauro dele, dos mesmos Maraudinos dos totens de Gurda)|r
    .req nivel=30;pre=1365
step
    >>|cffffd100{area:607=Valley of Spears}|r
    >>A oeste do posto, os centauros Maraudinos dominam {area:607=Valley of Spears}; todo Maraudino pode deixar cair um Totem de Centauro Entalhado e uma orelha para a Suvenir de centauro de Felgur Doiscortes. Fique com os Batedores e Laçadores (36-38) na borda leste do vale; os Espancadores e Persegue-ventos (38-39) um pouco mais para dentro estão até dois níveis acima de você no 37: puxe um de cada vez.
    .goto 1443,33,54
    .complete -93225,1 >>Colete |cMC_LOOT_Totem de Centauro Entalhado|r (Espancador Maraudino, Cavalgante Maraudino, Ventilhã Maraudina)
    .goto 1443,35.11,82.45,40,0
    .goto 1443,35.3,89.7,40,0
    .goto 1443,40.3,89,40,0
    .goto 1443,38.7,96.2,40,0
    .goto 1443,65.4,76.5,40,0
    .goto 1443,67,74.4,40,0
    .goto 1443,66.4,70.9,40,0
    .goto 1443,68.6,70.9,40,0
    .complete -1366,1 >>Colete |cMC_LOOT_Orelha de Centauro|r (Ventilhã Gelkis, Vanguardeiro Gelkis, Centauro Kolkar)
step
    >>|cffffd100Melizza Zumbidorla|r
    >>Melizza Zumbidorla está presa no acampamento Maraudino na ponta oeste do vale; liberte-a e escolte-a para fora do vale a leste. Cuidado: seis centauros atacam durante a escolta, e não dá para limpá-los antes: eles só aparecem durante a escolta e vêm juntos. Nas gravações dos jogadores, 14 das 30 pessoas que a pegaram falharam pelo menos uma vez. Traga um amigo, ou pule se estiver sozinho.
    .goto 1443,33.9,53.5
    .accept 6132 >>Aceite Me tira daqui! - |cMC_FRIENDLY_Melizza Zumbidorla|r
    .req nivel=34
    .complete -6132 >>Complete Me tira daqui!
step
    .se complete,6132
    >>|cffffd100Guido Zumbidorla|r
    >>Guido Zumbidorla espera no acampamento goblin no lado oeste do {area:596=Kodo Graveyard}.
    .goto 1443,47.72,61.76
    .turnin -6132 >>Entregue Me tira daqui! - |cMC_FRIENDLY_Guido Zumbidorla|r
    .goto 1443,47.72,61.76
    .accept 6134 >>Aceite Vá catar fantasmoplasma! - |cMC_FRIENDLY_Guido Zumbidorla|r |cff9a9a9a(Guido Zumbidorla: o fantasmoplasma, depois de {area:602=Mannoroc Coven}, no fim desta visita)|r
    .req nivel=34
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    .goto 1443,56.22,59.56
    .turnin -93225 >>Entregue Carved Centaur Totems - |cMC_FRIENDLY_Gurda Juba Agreste|r
    .goto 1443,56.17,59.49
    .turnin -1366 >>Entregue Suvenir de centauro - |cMC_FRIENDLY_Felgur Doiscortes|r
step
    >>|cffffd100{area:599=Thunder Axe Fortress}|r
    >>Siga a estrada ao norte até {area:599=Thunder Axe Fortress}. Limpe o meio do maior prédio e use Picareta do Diabo no Cristal da Mão de Iruxos vermelho que fica lá. Sai um Espírito Demoníaco (37): mate-o para pegar a Caixa Demoníaca. A Lâmina Ardente em volta já está bem abaixo do seu nível.
    .goto 1443,55,26.7
    .complete -5381,1 >>Use |cMC_LOOT_Picareta do Diabo|r |cff9a9a9a(Picareta do Diabo, no Cristal da Mão de Iruxos)|r
    .use 14523
    .goto 1443,55,26.6
    .complete -5381,1 >>Colete |cMC_LOOT_Caixa Demoníaca|r (Espírito Demoníaco)
step
    >>|cffffd100{area:603=Sargeron}|r
    .goto 1443,72.81,19.83,40,0
    .goto 1443,73.3,23.4,40,0
    .goto 1443,77,28.5,40,0
    .goto 1443,78.9,23.5,40,0
    .goto 1443,78.69,19.8,36,0
    .goto 1443,79.86,17.66,36,0
    .goto 1443,73.7,12.2,40,0
    .complete -97265,1 >>Mate |cMC_ENEMY_Trapaceiro Furiódio|r
    .goto 1443,72.6,18,39,0
    .goto 1443,74.4,22.7,29,0
    .goto 1443,74.9,16,17,0
    .goto 1443,76,19.9,15,0
    .goto 1443,77,16.75,15,0
    .goto 1443,74.8,12,40,0
    .goto 1443,77.7,23.9,40,0
    .goto 1443,79.02,15.81,24,0
    .complete -97265,2 >>Mate |cMC_ENEMY_Infernarauto Furiódio|r
    .goto 1443,70.1,15.6,40,0
    .goto 1443,72.65,17.06,25,0
    .goto 1443,72.7,13.2,40,0
    .goto 1443,76.5,16.9,40,0
    .goto 1443,79.3,16,40,0
    .goto 1443,78.47,21.9,40,0
    .goto 1443,76.5,23.2,40,0
    .goto 1443,76.1,27.1,40,0
    .complete -97265,3 >>Mate |cMC_ENEMY_Assombrante Furiódio|r
    .goto 1443,72.3,20.6,40,0
    .goto 1443,75.7,18.5,40,0
    .goto 1443,78,14.8,40,0
    .goto 1443,80.6,16.3,40,0
    .goto 1443,78.79,21.66,34,0
    .goto 1443,76.86,25.12,40,0
    .goto 1443,75,27,40,0
    .goto 1443,74.5,13.4,40,0
    .complete -97265,4 >>Mate |cMC_ENEMY_Devoto Vil Furiódio|r
    .goto 1443,72.6,17.4,40,0
    .goto 1443,74.9,23.5,40,0
    .goto 1443,76.19,29.33,36,0
    .goto 1443,79.1,20,40,0
    .goto 1443,78.31,16.51,40,0
    .goto 1443,73.7,10.4,40,0
    .complete -97265,5 >>Mate |cMC_ENEMY_Errante Furiódio|r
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
    .complete -6143,1 >>Mate |cMC_ENEMY_Mirmidão Sibilâmina|r
    .goto 1443,36.7,21.2,26,0
    .goto 1443,36,23.3,40,0
    .goto 1443,38.5,21.3,18,0
    .goto 1443,38.5,23.7,15,0
    .goto 1443,35.5,27.2,24,0
    .goto 1443,41.7,19.4,20,0
    .complete -6143,2 >>Mate |cMC_ENEMY_Naga Sibilâmina|r
    .goto 1443,31.42,22.13,8,0
    .goto 1443,31.57,17.02,8,0
    .goto 1443,32.94,23.32,8,0
    .goto 1443,35.91,28.84,8,0
    .goto 1443,36.05,24.78,8,0
    .goto 1443,38.97,20.12,8,0
    .complete -6143,3 >>Mate |cMC_ENEMY_Feiticeira Sibilâmina|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    .goto 1443,25.31,67.17
    .turnin -97265 >>Entregue Hate the Hatefury - |cMC_FRIENDLY_Aka'rai|r
    .goto 1443,25.69,68.16
    .turnin -5381 >>Entregue Mão da Iruxos - |cMC_FRIENDLY_Taiga Crina Sábia|r
    .goto 1443,25.69,68.16
    .accept 5581 >>Aceite Portais para a Legião - |cMC_FRIENDLY_Taiga Crina Sábia|r
    .req nivel=32;pre=5381
    .goto 1443,23.21,72.88
    .turnin -6143 >>Entregue Camarão que dorme a onda leva - |cMC_FRIENDLY_Druzelger Ganchomagriço|r
step
    >>|cffffd100Portais para a Legião|r
    >>Siga para leste até {area:602=Mannoroc Coven}. Com Mão da Iruxos, de Taiga Crina Sábia, nas bolsas, abra o anel de um portal demoníaco: sai um Guardião do Portal Demoníaco (38-39); mate-o para fechar esse portal. São seis portais.
    .complete -5581 >>Complete Portais para a Legião
step
    >>|cffffd100{area:2657=Valley of Bones}|r
    >>A sudeste do covil, os campos de ossos de {area:2657=Valley of Bones}, onde Assoladores Mortos-vivos vagam, na borda sul de {zone:1443=Desolace}: no caminho, fique ao sul da aldeia dos Magram. Use Caixote de Ímãs Fantasmais na seta para atrair os Espectros Magrami (38-39): eles vêm em bando, então lute de costas para a borda do vale. Eles deixam cair o fantasmoplasma.
    .goto 1443,64.4,91.7
    .complete -6134,1 >>Use |cMC_LOOT_Caixote de Ímãs Fantasmais|r
    .use 15848
    .goto 1443,64.4,91.7
    .complete -6134,1 >>Colete |cMC_LOOT_Fantasmoplasma|r (Espectro Magrami)
step
    >>|cffffd100Guido Zumbidorla|r
    >>Siga para noroeste até o acampamento goblin no lado oeste do {area:596=Kodo Graveyard}, passando de novo por {area:602=Mannoroc Coven}: fique a oeste da aldeia dos Magram.
    .goto 1443,47.72,61.76
    .turnin -6134 >>Entregue Vá catar fantasmoplasma! - |cMC_FRIENDLY_Guido Zumbidorla|r
step
    >>|cffffd100Pescassombra|r
    >>Use a Pedra de Regresso para a Vila Predassombra: ela ainda está vinculada lá.
    .goto 1443,25.69,68.16
    .turnin -5581 >>Entregue Portais para a Legião - |cMC_FRIENDLY_Taiga Crina Sábia|r
step << Druid
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Voe de {area:2408=Shadowprey Village} para {area:1638=Thunder Bluff} e treine com Turak Runa Totem em {area:1639=Elder Rise}; de lá, siga voando até {zone:1454=Orgrimmar}.
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Treine suas magias de classe
step << Warrior/Paladin/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Voe para {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step << Druid
    >>|cffffd100De volta a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step
    >>|cffffd100Belgrom Pedramalho|r
    >>Belgrom Pedramalho fica em Valley of Honor.
    .goto 1454,75.11,34.13
    .turnin -1184 >>Entregue Pedaços do enxame - |cMC_FRIENDLY_Belgrom Pedramalho|r
step
    .se complete,2841
    >>|cffffd100Nogg|r
    >>A oficina de Nogg fica em Valley of Honor, ao lado de Belgrom Pedramalho: entregue Guerra dos robôs se você fez {area:133=Gnomeregan}.
    .goto 1454,75.85,25.49
    .turnin -2841 >>Entregue Guerra dos robôs - |cMC_FRIENDLY_Nogg|r
    .req pronta=1
step << Hunter/Shaman
    >>|cffffd100Instrutores de {zone:1454=Orgrimmar}|r
    >>Treine enquanto estiver na cidade; todos os outros treinam em {zone:1458=Undercity}, em seguida.
    .goto 1454,67.65,18.06 << Hunter
    .goto 1454,38.61,35.9 << Shaman
    .trainer >>Treine suas magias de classe
    >>O próximo guia pega o zepelim de {zone:1458=Undercity} na torre fora do portão principal.
]===])

MagraoRegisterGuide("pt", [===[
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
    >>|cffffd100Zepelim para {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Instrutores de {zone:1458=Undercity}|r
    >>Treine enquanto estiver em {zone:1458=Undercity}: os instrutores ficam no War Quarter, no Rogues' Quarter e no Magic Quarter (paladinos: Garen Largo).
    .goto 1458,85.92,15.46 << Warlock
    .goto 1458,85.07,14.36 << Mage
    .goto 1458,83.91,72.08 << Rogue
    .goto 1458,46.98,15.5 << Warrior
    .goto 1458,49.03,18.27 << Priest
    .goto 1458,47.36,15.24 << Paladin
    .trainer >>Treine suas magias de classe
step
    .se complete,97985
    >>|cffffd100Calder Gris|r
    >>Calder Gris fica no Apothecarium.
    .goto 1458,49.03,70.18
    .turnin -97985 >>Entregue Corações trovejantes - |cMC_FRIENDLY_Calder Gris|r
step
    >>|cffffd100Voe para {area:272=Tarren Mill}|r
    .goto 1458,63.85,49.85 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .accept 1164 >>Aceite Ladrão que rouba ladrão - |cMC_FRIENDLY_Geneva Celara|r << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .req nivel=27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .fly Tarren Mill,272 >>Voe para {area:272=Tarren Mill}
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Krusk, Magus Ordínio Olharvazio e Guardião Bel'varão estão dentro da estalagem; Sebo fica do lado de fora.
    .goto 1424,63.21,20.69
    .accept 533 >>Aceite Infiltração - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, lá dentro)|r
    .req nivel=29;pre=498
    .goto 1424,61.5,20.81
    .accept 544 >>Aceite Invasão da prisão - |cMC_FRIENDLY_Magus Ordínio Olharvazio|r |cff9a9a9a(Magus Ordínio Olharvazio, lá dentro)|r
    .req nivel=30
    .goto 1424,61.5,20.81
    .accept 93680 >>Aceite Key to the City - |cMC_FRIENDLY_Magus Ordínio Olharvazio|r |cff9a9a9a(Magus Ordínio Olharvazio: Key to the City; Chave Suja fica perto dos traidores)|r
    .req nivel=30
    .goto 1424,61.46,20.91
    .accept 556 >>Aceite Fichas de pedra - |cMC_FRIENDLY_Guardião Bel'varão|r |cff9a9a9a(Guardião Bel'varão, lá dentro)|r
    .req nivel=30
    .goto 1424,61.76,19.63
    .accept 676 >>Aceite O Martelo pode ruir - |cMC_FRIENDLY_Sebo|r |cff9a9a9a(Sebo: para Drum Fel em {area:321=Hammerfall}, mais adiante neste guia)|r
    .req nivel=30;fechada=677
    .goto 1424,62.63,19.09
    .home 272 >>Defina sua Pedra de Regresso: {area:272=Tarren Mill}
step
    .se onquest,533
    .se !complete,533
    >>|cffffd100Stout da Costa Sul|r
    .goto 1424,62.63,19.09
    .collect 3703,1 >>Colete |cMC_LOOT_Stout da Costa Sul|r (1) |cff9a9a9a(Stout da Costa Sul, para Capanga Vito)|r
step
    .se onquest,533
    .se !complete,533
    >>|cffffd100Capanga Vito|r
    >>Siga a estrada ao norte saindo de {area:272=Tarren Mill} até o sopé de Alterac: Vito espera junto ao acampamento da Camarilha. Ele só oferece a tarefa enquanto você tiver a Infiltração de Krusk: entregue a cerveja logo, e a recompensa dele é a Missiva da Camarilha que Krusk quer. Uma missiva da Camarilha daqui serve também: com uma nas bolsas, o guia pula Vito.
    .goto 1416,57.1,69.41
    .accept 535 >>Aceite Vito - |cMC_FRIENDLY_Capanga Vito|r
    .req nivel=29;pai=533
    .goto 1416,57.21,69.28
    .turnin -535 >>Entregue Vito - |cMC_FRIENDLY_Capanga Vito|r
step
    >>|cffffd100Missivas da Camarilha|r
    >>Só se a missiva de Vito não veio: os Salteadores e Ladrões da Camarilha (32-34) nos acampamentos a oeste da estrada também carregam missivas; cerca de um em cada três deixa cair uma.
    .goto 1416,57.07,69.43,15,0
    .goto 1416,47.8,81.7,40,0
    .complete -533,1 >>Colete |cMC_LOOT_Missiva da Camarilha|r (Ladrão da Camarilha, Salteador da Camarilha)
step
    >>|cffffd100{zone:1416=Alterac Mountains}|r
    >>Siga a oeste pelo pé dos morros, ao sul da estrada: um Guarda do Kirin Tor (55) percorre essa estrada vindo do nordeste até o acampamento dos traidores.
    .goto 1416,22,93.5,20
step
    >>|cffffd100A cratera de {area:279=Dalaran}|r
    >>Vindo do sul, suba até o acampamento abaixo da cúpula violeta de {area:279=Dalaran}. Ricter, Alina e Dermot (33-34) ficam juntos no acampamento, e Kegan Trevaneiro (35) um pouco a oeste deles; cada um carrega um pedaço da Pedra de Sangue. Os Guardas-escudo e Teurgos (31-33) em volta deixam cair as Fichas de Pedra Gasta: os do lado oeste do acampamento são os mais longe da estrada do Guarda.
    .goto 1416,19.3,91.5
    .complete -544,1 >>Colete |cMC_LOOT_Cunha de Pedra-sangrenta|r (Dermot)
    .goto 1416,19.5,90
    .complete -544,2 >>Colete |cMC_LOOT_Bola de Gude de Pedra-sangrenta|r (Ricter)
    .goto 1416,19.6,90.9
    .complete -544,3 >>Colete |cMC_LOOT_Lasca de Pedra-sangrenta|r (Alina)
    .goto 1416,16.8,89.4
    .complete -544,4 >>Colete |cMC_LOOT_Oval de Pedra-sangrenta|r (Kegan Trevaneiro)
    .goto 1416,16.4,89.3
    .complete -93680,1 >>Colete |cMC_LOOT_Chave Suja|r (Warden's Footlocker) |cff9a9a9a(Chave Suja: um objeto para saquear, perto dos traidores)|r
    .goto 1416,17.7,83.6,40,0
    .goto 1416,20.1,88.4,40,0
    .goto 1416,20.5,91.4,40,0
    .complete -556,1 >>Colete |cMC_LOOT_Ficha de Pedra Gasta|r (Escudeiro de Dalaran, Vigia Belamore, Teurgo de Dalaran) |cff9a9a9a(Fichas de Pedra Gasta, dos Guardas-escudo e Teurgos no lado oeste do acampamento)|r
step
    >>|cffffd100{zone:1424=Hillsbrad Foothills}|r
    .goto 1424,61.5,20.9,20
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Volte a leste pelo sopé até {area:272=Tarren Mill}: tudo da primeira volta é entregue dentro da estalagem.
    .goto 1424,63.07,20.63
    .turnin -533 >>Entregue Infiltração - |cMC_FRIENDLY_Krusk|r
    .goto 1424,63.07,20.63
    .accept 503 >>Aceite Gol'dir - |cMC_FRIENDLY_Krusk|r
    .req nivel=29;pre=533
    .goto 1424,61.46,20.91
    .turnin -556 >>Entregue Fichas de pedra - |cMC_FRIENDLY_Guardião Bel'varão|r
    .goto 1424,61.46,20.91
    .accept 557 >>Aceite Braçadeiras da vinculação - |cMC_FRIENDLY_Guardião Bel'varão|r
    .req nivel=30;pre=556
    .goto 1424,61.5,20.81
    .turnin -544 >>Entregue Invasão da prisão - |cMC_FRIENDLY_Magus Ordínio Olharvazio|r
    .goto 1424,61.5,20.81
    .turnin -93680 >>Entregue Key to the City - |cMC_FRIENDLY_Magus Ordínio Olharvazio|r
    .goto 1424,61.5,20.81
    .accept 545 >>Aceite Patrulhas de Dalaran - |cMC_FRIENDLY_Magus Ordínio Olharvazio|r
    .req nivel=30;todas=544+93680
step
    .se onquest,503
    >>|cffffd100{zone:1416=Alterac Mountains}|r
    .goto 1416,60,43.7,20
step
    >>|cffffd100Gol'dir|r
    >>Siga a estrada ao norte, passando pelo acampamento de Vito, até {area:280=Strahnbrad}, a vila dominada pela Camarilha (35-37). Carcereiro Borhuin carrega Chave de Ferro Enferrujada; Gol'dir está numa jaula na casa do lado norte. Cuidado: espiões furtivos da Camarilha rondam {area:280=Strahnbrad}, e os prédios têm muitos monstros da Camarilha, entre eles magos.
    .goto 1416,60.4,43.8
    .complete -503,1 >>Colete |cMC_LOOT_Chave de Ferro Enferrujada|r (Carcereiro Borhuin) |cff9a9a9a(Lá dentro)|r
    .goto 1416,60.6,43.8
    .complete -503 >>Complete Gol'dir |cff9a9a9a(Descubra onde Gol'dir está preso, no último andar)|r
    .goto 1416,59.95,43.87
    .turnin -503 >>Entregue Gol'dir
    .goto 1416,59.95,43.87
    .accept 506 >>Aceite O legado de Pantanegro
    .req nivel=29;pre=503
    >>Krusk vai oferecer Lorde Aliden Perenolde (41, na mansão dele bem ao norte de {area:1339=Lordamere Lake}) depois desta: deixe para lá, ele está acima do seu nível.
step
    >>|cffffd100{area:17707=Old Dalaran Ruins}: vá matando estes pelo caminho|r
    >>De {area:280=Strahnbrad}, siga a estrada para sudoeste até {area:1357=Gallows' Corner} e continue para oeste até as ruínas ao norte da cratera de {area:279=Dalaran}, pela margem do lago. Os Evocadores de Dalaran comandam Escravos Elementais; as braçadeiras caem dos escravos. Cuidado: Sentinelas Arcanas (55, elite) e Guardas do Kirin Tor (55) guardam a própria cúpula e atacam a Horda: fique na borda externa das ruínas e não suba até a cúpula.
    .goto 1416,22.4,58.6
    .complete -545,2 >>Mate |cMC_ENEMY_Escravo Elemental|r
    .goto 1416,21.6,61.9,15,0
    .goto 1416,24.1,57.7,40,0
    .goto 1416,21.6,53.7,40,0
    .goto 1416,24.5,52.4,40,0
    .complete -557,1 >>Colete |cMC_LOOT_Braçadeiras do Vínculo à Terra|r (Escravo Elemental)
    .goto 1416,22,57.9,15,0
    .goto 1416,24.3,56.7,40,0
    .goto 1416,25.5,60.5,34,0
    .complete -545,1 >>Mate |cMC_ENEMY_Evocador de Dalaran|r
step
    >>|cffffd100De volta a {area:272=Tarren Mill}|r
    >>Use a Pedra de Regresso para voltar a {area:272=Tarren Mill} (ela está vinculada lá) ou volte a pé para sudeste pela estrada que sai de Alterac.
    .goto 1424,61.5,20.9,20
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Use a Pedra de Regresso para voltar a {area:272=Tarren Mill}: ela está vinculada lá.
    .goto 1424,63.07,20.63
    .turnin -506 >>Entregue O legado de Pantanegro - |cMC_FRIENDLY_Krusk|r
    .goto 1424,61.46,20.91
    .turnin -557 >>Entregue Braçadeiras da vinculação - |cMC_FRIENDLY_Guardião Bel'varão|r
    .goto 1424,61.5,20.81
    .turnin -545 >>Entregue Patrulhas de Dalaran - |cMC_FRIENDLY_Magus Ordínio Olharvazio|r
    >>O mago oferece em seguida um serviço de masmorra: deixe de lado.
step
    >>|cffffd100{area:1057=Thoradin's Wall}|r
    .goto 1417,32.6,40.4,20
step
    >>|cffffd100Acampamento Punho de Pedra|r
    >>Saia de {area:272=Tarren Mill} para leste, passando por {area:1057=Thoradin's Wall}, e siga a estrada para leste. Os Ogros e Impositores Punho de Pedra (32-34) acampam ao sul da estrada, ao sul de {area:313=Northfold Manor}; os Impositores ficam na caverna de lá.
    .goto 1417,32.6,40.4,31,0
    .goto 1417,35.9,43.3,40,0
    .goto 1417,31.1,46.7,35,0
    .goto 1417,36.7,46.8,37,0
    .goto 1417,33.6,48.8,40,0
    .complete -676,1 >>Mate |cMC_ENEMY_Ogro Punho de Pedra|r
    .goto 1417,32.82,43.14
    .complete -676,2 >>Mate |cMC_ENEMY_Impositor Punho de Pedra|r |cff9a9a9a(No subterrâneo)|r
step
    >>|cffffd100Estilhaços de Myzrael|r
    >>Siga a estrada para leste. Os cacos violeta brilham um pouco fora da estrada, a uma curta distância a oeste de {area:321=Hammerfall}.
    .goto 1417,62.32,33.75
    .turnin -635 >>Entregue Um cristal nas montanhas - |cMC_FRIENDLY_Estilhaços de Myzrael|r
    .req pronta=1
    .goto 1417,62.32,33.75
    .accept 642 >>Aceite A princesa aprisionada - |cMC_FRIENDLY_Estilhaços de Myzrael|r
    .req nivel=30
step
    >>|cffffd100{area:321=Hammerfall}|r
    >>A fortaleza orc na ponta leste da estrada. Urda, o mestre de mantícoras, fica junto ao portão. Rutherford Twing só oferece Kit de sobrevivência básico de Profanador quando você está Amigável com os Profanadores ({zone:1461=Arathi Basin}): pule se ele não oferecer.
    .goto 1417,72.57,33.91
    .accept 655 >>Aceite Ruína do Martelo - |cMC_FRIENDLY_Gor'mul|r |cff9a9a9a(Gor'mul, junto ao portão)|r
    .req nivel=29
    .goto 1417,72.94,32.64
    .fp Hammerfall,17 >>Aprenda a rota de voo: {area:321=Hammerfall} - |cMC_FRIENDLY_Urda|r
    .goto 1417,73.27,29.73
    .turnin -8263 >>Entregue Kit de sobrevivência básico de Profanador - |cMC_FRIENDLY_Rutherford Twing|r
    .req pronta=1
    .goto 1417,73.73,33.82
    .turnin -638 >>Entregue Matatroll - |cMC_FRIENDLY_Zengu|r
    .goto 1417,74.13,33.8
    .turnin -676 >>Entregue O Martelo pode ruir - |cMC_FRIENDLY_Drum Fel|r
    .goto 1417,74.13,33.8
    .accept 677 >>Aceite Chamado às armas - |cMC_FRIENDLY_Drum Fel|r
    .req nivel=30
    .goto 1417,74.57,36.27
    .turnin -655 >>Entregue Ruína do Martelo
    .goto 1417,74.57,36.27
    .accept 672 >>Aceite Espíritos elevados
    .req nivel=29;pre=655
    .goto 1417,73.27,36.88
    .accept 97539 >>Aceite Silky Sutures - |cMC_FRIENDLY_Doutor Victor Zerbini|r
    .req nivel=30
step
    .se group
    >>|cffffd100Missões de Stromgarde para um grupo|r
    >>O Signo de Strom de Zengu cai dos elites da Camarilha (35-38) nas ruínas de Stromgarde, no oeste do planalto. Ótima XP se você tiver um grupo: a rota passa por Stromgarde a caminho do círculo interno.
    .goto 1417,73.73,33.82
    .accept 639 >>Aceite Signo de Strom - |cMC_FRIENDLY_Zengu|r
    .req nivel=32
step
    >>|cffffd100{area:318=Drywhisker Gorge}|r
    >>A nordeste da Ruína do Martelo, os kobolds Bigodesseco mineram o desfiladeiro; os Kobolds da entrada e os Escavadores e Topógrafos lá do fundo deixam cair as Partículas de Myzrael. Cuidado: todo tipo de kobold sai correndo atrás de ajuda com pouca vida (Kobolds com 30%, Topógrafos e Escavadores com 15%), o que pode trazer mais deles.
    .goto 1417,78.4,35.6,40,0
    .goto 1417,79.5,33.1,15,0
    .goto 1417,82.4,36.8,40,0
    .goto 1417,84.3,33.3,40,0
    .goto 1417,84.8,30.5,40,0
    .goto 1417,86.5,30.9,26,0
    .goto 1417,78.9,40.6,40,0
    .goto 1417,76.6,43.7,33,0
    .complete -642,1 >>Colete |cMC_LOOT_Partícula de Myzrael|r (Kobold Bigodesseco, Escavador Bigodesseco, Topógrafo Bigodesseco)
step
    >>|cffffd100Fragmentos Iridescentes|r
    >>Os Fragmentos Iridescentes ficam no fundo do desfiladeiro.
    .goto 1417,84.19,31.02
    .turnin -642 >>Entregue A princesa aprisionada - |cMC_FRIENDLY_Fragmentos Iridescentes|r
    .goto 1417,84.19,31.02
    .accept 651 >>Aceite Pedras de união - |cMC_FRIENDLY_Fragmentos Iridescentes|r
    .req nivel=30;pre=642
step
    >>|cffffd100Pedra da União Oriental|r
    >>Cada Círculo do Vínculo é um anel de monólitos; a chave fica na pedra do centro. O círculo do leste fica nas colinas a noroeste de {area:321=Hammerfall}. Cuidado: cada pedra central é guardada por uns três elementais perto do nível 39, que atacam juntos se você clicar na pedra sem limpá-los antes: Exilados em Chamas no Oeste, Exilados Trovejantes no Externo, Exilados Vagalhantes no Leste.
    .goto 1417,66.56,29.65,8,0
    .goto 1417,66.72,29.93,8,0
    .goto 1417,66.87,29.65,8,0
    .complete -651,2 >>Colete |cMC_LOOT_Chave Troante|r (Pedra da União Oriental)
step
    >>|cffffd100{area:317=Witherbark Village}|r
    >>Ao sul de Ruína do Martelo, os trolls Cascasseca ocupam a aldeia nas colinas. Arremessadores de Machado guardam as cabanas de fora; os Mandingueiros e Caçadores de Cabeças ficam no coração da aldeia. Cuidado: os três tipos de troll fogem atrás de ajuda com 15% de vida, o que pode trazer mais trolls dos acampamentos vizinhos.
    .goto 1417,72.3,63.7,23,0
    .goto 1417,70.8,68.3,40,0
    .goto 1417,69.3,72.4,32,0
    .goto 1417,67.1,70.2,15,0
    .goto 1417,64.3,69,15,0
    .goto 1417,63,72.4,26,0
    .goto 1417,59.9,71.6,15,0
    .goto 1417,68.9,78,40,0
    .complete -677,2 >>Mate |cMC_ENEMY_Caçador de Cabeças Cascasseca|r
    .goto 1417,71.2,60.1,40,0
    .goto 1417,73.2,60.3,40,0
    .goto 1417,73.19,64.77,27,0
    .goto 1417,68.2,60.7,40,0
    .goto 1417,66.3,63.5,40,0
    .goto 1417,65.3,67.6,40,0
    .goto 1417,63.3,67.9,40,0
    .goto 1417,61.14,72.26,40,0
    .complete -677,1 >>Mate |cMC_ENEMY_Arremessador Cascasseca|r
    .goto 1417,72.2,64,40,0
    .goto 1417,70.4,68.4,40,0
    .goto 1417,66.4,63.8,40,0
    .goto 1417,64.2,68.4,40,0
    .goto 1417,65.3,72.5,40,0
    .goto 1417,61.31,71.41,31,0
    .goto 1417,68.5,79.2,40,0
    .goto 1417,31.6,44.6,40,0
    .complete -677,3 >>Mate |cMC_ENEMY_Mandingueiro Cascasseca|r
step
    >>|cffffd100Raptores do Planalto e Rastejantes das Planícies|r
    >>No caminho de volta ao norte, Andarilhos do Planalto vagam pelas colinas em volta de {area:321=Hammerfall} e deixam cair os olhos, e ao sul dela os Rastejantes das Planícies (32-33) tecem suas teias no capim; eles carregam a seda de aranha.
    .goto 1417,67.1,56.3,40,0
    .goto 1417,69.4,50.7,40,0
    .goto 1417,64,50.5,40,0
    .goto 1417,62.5,45.6,40,0
    .goto 1417,65.2,45.1,40,0
    .goto 1417,64.9,41.2,40,0
    .goto 1417,65.7,37.2,40,0
    .goto 1417,67.2,34.1,40,0
    .complete -672,1 >>Colete |cMC_LOOT_Olho de Raptor do Planalto|r (Andarilho do Planalto, Espancador do Planalto)
    .goto 1417,69.84,48.62,40,0
    .goto 1417,69,55.08,40,0
    .complete -97539,1 >>Colete |cMC_LOOT_Sedaracna Cirúrgica|r (Rastejante das Planícies, Rastejante Gigante das Planícies) |cff9a9a9a(Sedaracna Cirúrgica, dos Rastejantes das Planícies)|r
step
    >>|cffffd100{area:321=Hammerfall}|r
    >>Volte ao norte para {area:321=Hammerfall}: o doutor fica no portão sul.
    .goto 1417,73.27,36.88
    .turnin -97539 >>Entregue Silky Sutures - |cMC_FRIENDLY_Doutor Victor Zerbini|r
    .goto 1417,73.27,36.88
    .accept 92519 >>Aceite Ward Restocking - |cMC_FRIENDLY_Doutor Victor Zerbini|r |cff9a9a9a(Doutor Victor Zerbini, no portão sul)|r
    .req nivel=30;pre=97539
    .goto 1417,74.57,36.27
    .turnin -672 >>Entregue Espíritos elevados
    .goto 1417,74.57,36.27
    .accept 674 >>Aceite Espíritos elevados
    .req nivel=29;pre=672
    .goto 1417,72.57,33.91
    .turnin -674 >>Entregue Espíritos elevados - |cMC_FRIENDLY_Gor'mul|r
    .goto 1417,72.57,33.91
    .accept 675 >>Aceite Espíritos elevados - |cMC_FRIENDLY_Gor'mul|r
    .req nivel=29;pre=674
    .goto 1417,74.57,36.27
    .turnin -675 >>Entregue Espíritos elevados
    .goto 1417,74.57,36.27
    .accept 701 >>Aceite A astúcia dos raptores
    .req nivel=29;pre=675
    .goto 1417,74.13,33.8
    .turnin -677 >>Entregue Chamado às armas - |cMC_FRIENDLY_Drum Fel|r
    .goto 1417,74.13,33.8
    .accept 678 >>Aceite Chamado às armas - |cMC_FRIENDLY_Drum Fel|r
    .req nivel=30;pre=677
step
    >>|cffffd100{area:316=Boulderfist Hall}|r
    >>Os Brutamontes Punho de Pedra acampam fora do salão dos ogros, bem a sudoeste de {area:321=Hammerfall}; os Magus Punho de Pedra ficam entre eles. Puxe um de cada vez.
    .goto 1417,54.8,73.3,19,0
    .goto 1417,53,74.2,40,0
    .goto 1417,54.6,79.6,36,0
    .goto 1417,50.7,77.9,40,0
    .complete -678,1 >>Mate |cMC_ENEMY_Brutamontes Punho de Pedra|r
    .goto 1417,54.1,71.8,15,0
    .goto 1417,52.1,75.8,40,0
    .goto 1417,54.2,79.7,40,0
    .complete -678,2 >>Mate |cMC_ENEMY_Magus Punho de Pedra|r
step
    >>|cffffd100Raptores Fareja-carne|r
    >>Farejas-carne do Planalto (36-37) caçam no planalto sul, um bando ao norte de {area:316=Boulderfist Hall} e outro na planície a oeste. Puxe um de cada vez.
    .goto 1417,54,68,40,0
    .goto 1417,54,64.6,40,0
    .goto 1417,51,64.3,40,0
    .goto 1417,50.7,68.8,40,0
    .goto 1417,47.6,75.2,40,0
    .goto 1417,46.1,77.7,40,0
    .goto 1417,47.8,81.6,40,0
    .complete -701,1 >>Colete |cMC_LOOT_Coração de Raptor|r (Fareja-carne do Planalto)
step
    >>|cffffd100Fazenda Go'Shek|r
    >>O barraco de laboratório de Boticário Jorel fica na Fazenda Go'shek, a nordeste da planície dos raptores, na volta para {area:321=Hammerfall}; a caixa de Tônicos Embalados está lá dentro.
    .goto 1417,60.04,59.05,8,0
    .goto 1417,60.06,58.56,8,0
    .goto 1417,60.28,58.87,8,0
    .complete -92519,1 >>Colete |cMC_LOOT_Tônicos Embalados|r (Packaged Tonics)
step
    >>|cffffd100De volta a {area:321=Hammerfall}|r
    >>Volte para o nordeste até {area:321=Hammerfall}.
    .goto 1417,73.27,36.88
    .turnin -92519 >>Entregue Ward Restocking - |cMC_FRIENDLY_Doutor Victor Zerbini|r
    .goto 1417,74.57,36.27
    .turnin -701 >>Entregue A astúcia dos raptores
    .goto 1417,74.57,36.27
    .accept 702 >>Aceite A astúcia dos raptores
    .req nivel=29;pre=701
    .goto 1417,74.13,33.8
    .turnin -678 >>Entregue Chamado às armas - |cMC_FRIENDLY_Drum Fel|r
    .goto 1417,72.57,33.91
    .turnin -702 >>Entregue A astúcia dos raptores - |cMC_FRIENDLY_Gor'mul|r
    .goto 1417,72.57,33.91
    .accept 847 >>Aceite A astúcia dos raptores - |cMC_FRIENDLY_Gor'mul|r
    .req nivel=29;pre=702
    .goto 1417,74.57,36.27
    .turnin -847 >>Entregue A astúcia dos raptores
    .goto 1417,72.47,33.48
    .vendor >>Venda o lixo
step
    .se group
    >>|cffffd100Missões Punho de Pedra para um grupo|r
    >>A próxima Chamado às armas de Drum Fel e a A ameaça real de Korin Fel são os ogros elite (38-40) do bairro dos ogros de Stromgarde, na mesma viagem em grupo do Signo.
    .goto 1417,74.13,33.8
    .accept 679 >>Aceite Chamado às armas - |cMC_FRIENDLY_Drum Fel|r
    .req nivel=30;pre=678
    .goto 1417,73.96,33.05
    .accept 680 >>Aceite A ameaça real - |cMC_FRIENDLY_Korin Fel|r |cff9a9a9a(Korin Fel, ao lado dele)|r
    .req nivel=30;pre=678
step
    >>|cffffd100Pedra de Vínculo Exterior|r
    >>Siga para o oeste; o círculo externo fica no meio do planalto.
    .goto 1417,51.89,50.68,8,0
    .goto 1417,52.1,50.93,8,0
    .goto 1417,52.18,50.59,8,0
    .complete -651,3 >>Colete |cMC_LOOT_Chave Trovejante|r (Pedra de Vínculo Exterior)
step
    >>|cffffd100{area:334=Circle of West Binding}|r
    >>O círculo oeste fica perto de {area:1057=Thoradin's Wall}, a noroeste do círculo externo.
    .goto 1417,25.29,30.19,8,0
    .goto 1417,25.47,29.88,8,0
    .goto 1417,25.6,30.17,8,0
    .complete -651,1 >>Colete |cMC_LOOT_Chave Ardente|r (Pedra da União Ocidental)
step
    >>|cffffd100Pedra de Vínculo Interior|r
    >>O círculo interno fica ao sul do círculo oeste, a leste de Stromgarde.
    .goto 1417,36.24,57.16
    .turnin -651 >>Entregue Pedras de união - |cMC_FRIENDLY_Pedra de Vínculo Interior|r
    >>A próxima tarefa da pedra exige Fozruk, um elite de nível 42 que vaga a oeste de {area:321=Hammerfall}: deixe de lado.
step
    .se onquest,639+679+680
    >>|cffffd100Stromgarde|r
    >>A oeste do círculo interno, as ruínas de Stromgarde: a Camarilha ocupa a metade leste (o Sigilo cai dos Conjuradores, Predadores e Magus deles), os Punho de Pedra a metade oeste, junto a {area:325=Tower of Arathor} (Or'Kalar espera numa das casas sem teto ao lado dela).
    .goto 1417,27.3,63.8
    .complete -639,1 >>Colete |cMC_LOOT_Signo de Strom|r (Predador da Camarilha, Magus da Camarilha, Conjurador da Camarilha)
    .goto 1417,20,67.4
    .complete -679,1 >>Mate |cMC_ENEMY_Xamã Punho de Pedra|r
    .goto 1417,19,67.8
    .complete -679,2 >>Mate |cMC_ENEMY_Senhor dos Punho de Pedra|r
    .goto 1417,19.5,67.2
    .complete -680,1 >>Colete |cMC_LOOT_Cabeça de Or'Kalar|r (Or'Kalar)
step
    >>|cffffd100{area:327=Faldir's Cove}|r
    >>Siga para o sul até a enseada dos goblins, na costa sul. Lolo, o Olheiro vigia do penhasco acima dela.
    .goto 1417,31.64,82.66
    .accept 663 >>Aceite Terra à vista! - |cMC_FRIENDLY_Lolo, o Olheiro|r
    .req nivel=35
    .goto 1417,32.15,81.45
    .turnin -663 >>Entregue Terra à vista! - |cMC_FRIENDLY_Juanka Nabrava|r
    .goto 1417,32.68,81.41
    .accept 662 >>Aceite Resgate no mar profundo - |cMC_FRIENDLY_Primeiro Oficial Nadaliso|r
    .req nivel=35;pre=663
    .goto 1417,33.86,80.74
    .accept 664 >>Aceite Afogando as mágoas - |cMC_FRIENDLY_Capitão Tripaço|r
    .req nivel=35;pre=663
    .goto 1417,33.78,80.62
    .accept 665 >>Aceite Tesouro submerso - |cMC_FRIENDLY_Professor Bruzundanga|r
    .req nivel=35;pre=663
step
    >>|cffffd100Professor Bruzundanga|r
    >>Escolte o professor colina acima até a caverna sobre a enseada e proteja-o enquanto ele trabalha. Dois elementais da água de nível 40 o emboscam ali, e são imunes a gelo. Segure-os na boca da caverna, longe dele: se a luta acontecer dentro da caverna, ele entra na briga em vez de trabalhar, e continuam vindo mais elementais.
    .complete -665 >>Complete Tesouro submerso
step
    >>|cffffd100Doutor Medeixo|r
    .goto 1417,33.74,80.51
    .turnin -665 >>Entregue Tesouro submerso - |cMC_FRIENDLY_Doutor Medeixo|r
    .goto 1417,33.74,80.51
    .accept 666 >>Aceite Tesouro submerso - |cMC_FRIENDLY_Doutor Medeixo|r
    .req nivel=35;pre=665
step
    >>|cffffd100{area:328=The Drowned Reef}: vá matando estes pelo caminho|r
    .goto 1417,23.8,85.7,40,0
    .goto 1417,25.1,89.2,40,0
    .goto 1417,22.4,89.6,40,0
    .goto 1417,20.6,85.6,40,0
    .goto 1417,17.6,89.3,31,0
    .complete -664,1 >>Mate |cMC_ENEMY_Saqueador Espinhadaga|r |cff9a9a9a(Debaixo d'água)|r
    .goto 1417,23.7,85.1,40,0
    .goto 1417,24.3,88.9,40,0
    .goto 1417,22.1,90.6,40,0
    .goto 1417,20.07,85.96,39,0
    .goto 1417,17.69,88.83,15,0
    .complete -666,1 >>Colete |cMC_LOOT_Gema Élfica|r (Gema Élfica Calcificada) |cff9a9a9a(Debaixo d'água)|r
    .goto 1417,22.2,84.5,40,0
    .goto 1417,22.8,89.8,36,0
    .goto 1417,18.2,87,15,0
    .complete -664,2 >>Mate |cMC_ENEMY_Feiticeira Espinhadaga|r |cff9a9a9a(Debaixo d'água)|r
    .goto 1417,23.35,85.16,8,0
    .goto 1417,23.53,84.9,8,0
    .complete -662,2 >>Colete |cMC_LOOT_Diário de Bordo da Extravagância da Donzela|r (Diário de Bordo da Extravagância da Donzela) |cff9a9a9a(Debaixo d'água)|r
    .goto 1417,22.89,84.6,8,0
    .goto 1417,23.01,84.27,8,0
    .complete -662,1 >>Colete |cMC_LOOT_Mapas da Extravagância da Donzela|r (Mapas da Extravagância da Donzela) |cff9a9a9a(Debaixo d'água)|r
    .goto 1417,20.57,84.97
    .complete -662,4 >>Colete |cMC_LOOT_Diário de Bordo do Espírito de Pinhaprata|r (Diário de Bordo do Espírito de Pinhaprata) |cff9a9a9a(Debaixo d'água)|r
    .goto 1417,20.3,85.52
    .complete -662,3 >>Colete |cMC_LOOT_Mapas do Espírito de Pinhaprata|r (Mapas do Espírito de Pinhaprata) |cff9a9a9a(Debaixo d'água)|r
step
    >>|cffffd100{area:327=Faldir's Cove}|r
    .goto 1417,32.68,81.41
    .turnin -662 >>Entregue Resgate no mar profundo - |cMC_FRIENDLY_Primeiro Oficial Nadaliso|r
    .goto 1417,33.86,80.74
    .turnin -664 >>Entregue Afogando as mágoas - |cMC_FRIENDLY_Capitão Tripaço|r
    .goto 1417,33.74,80.51
    .turnin -666 >>Entregue Tesouro submerso - |cMC_FRIENDLY_Doutor Medeixo|r
    .goto 1417,33.74,80.51
    .accept 668 >>Aceite Tesouro submerso - |cMC_FRIENDLY_Doutor Medeixo|r
    .req nivel=35;pre=666
    .goto 1417,32.15,81.45
    .turnin -668 >>Entregue Tesouro submerso - |cMC_FRIENDLY_Juanka Nabrava|r
    .goto 1417,32.15,81.45
    .accept 669 >>Aceite Tesouro submerso - |cMC_FRIENDLY_Juanka Nabrava|r |cff9a9a9a(para Mestre de Frota Chifre do Mar em {area:35=Booty Bay}, por volta do nível 41)|r
    .req nivel=35;pre=668
    >>O próximo guia atravessa {area:880=Thandol Span} para {zone:1437=Wetlands} e segue rumo a {zone:1418=Badlands}.
step
    .se onquest,639+679+680
    >>|cffffd100De volta a {area:321=Hammerfall}|r
    >>Só se você fez Stromgarde em grupo: volte a {area:321=Hammerfall} para as entregas e siga para {area:880=Thandol Span}.
    .goto 1417,73.73,33.82
    .turnin -639 >>Entregue Signo de Strom - |cMC_FRIENDLY_Zengu|r
    .goto 1417,74.13,33.8
    .turnin -679 >>Entregue Chamado às armas - |cMC_FRIENDLY_Drum Fel|r
    .goto 1417,73.96,33.05
    .turnin -680 >>Entregue A ameaça real - |cMC_FRIENDLY_Korin Fel|r
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/30-40/06-badlands
#levels 38-39
#name 38-39 {zone:1418=Badlands}
#group Magrão Community
#next P:horde/40-50/01-stranglethorn-vale

step
    >>|cffffd100Rumo a {zone:1418=Badlands}|r
    >>Vá até Thandol Span, a grande ponte no limite sul de Arathi, atravesse-a e siga a estrada para o sul por {zone:1437=Wetlands} até o túnel de Dun Algaz para {zone:1432=Loch Modan}. {area:144=Thelsamar}, a cidade anã na estrada, no meio de {zone:1432=Loch Modan}, tem guardas que atacam a Horda: saia da estrada antes dela e passe pela cidade pelas colinas a oeste.
    .goto 1418,42.3,52.8,20
step
    >>|cffffd100{area:1877=Valley of Fangs}|r
    .goto 1418,42.4,52.68
    .turnin -1106 >>Entregue Martek, o Exilado - |cMC_FRIENDLY_Martek, o Exilado|r
    .goto 1418,42.4,52.68
    .accept 1108 >>Aceite Indúrio - |cMC_FRIENDLY_Martek, o Exilado|r
    .req nivel=28;pre=1106
    .goto 1418,42.37,52.62
    .accept 703 >>Aceite Churrasquinho de urubu - |cMC_FRIENDLY_Bertolezo|r
    .req nivel=33
step
    .se has,4611,9
    .goto 1418,42.17,52.87
    .turnin -705 >>Entregue Pescando pérolas - |cMC_FRIENDLY_Bertolezo|r
    .req pronta=1
step
    >>|cffffd100{area:1878=The Dustbowl}|r
    >>Siga para oeste pela estrada rumo a {area:340=Kargath}; o acampamento de Lotwil Viriato fica em {area:1878=The Dustbowl}, no meio do caminho.
    .goto 1418,26.05,45.76
    .accept 710 >>Aceite Um estudo dos elementos: rocha - |cMC_FRIENDLY_Lotwil Viriato|r
    .req nivel=35
step
    .se has,3829,1
    .goto 1418,25.67,44.88
    .turnin -713 >>Entregue Cuca fresca - |cMC_FRIENDLY_Lotwil Viriato|r
    .req pronta=1
step
    .se turnedin,713
    .se has,4389,1
    .goto 1418,25.67,44.88
    .turnin -714 >>Entregue Girosc... é o quê? - |cMC_FRIENDLY_Lotwil Viriato|r
    .req pronta=1
step
    .se turnedin,714
    .se has,929,1
    .se has,3823,1
    .goto 1418,25.79,44.33
    .turnin -715 >>Entregue Pedra líquida - |cMC_FRIENDLY_Lucien Tacachave|r
    .req pronta=1
step
    >>|cffffd100{area:340=Kargath}|r
    >>{area:340=Kargath} é a fortaleza da Horda construída nos penhascos, na ponta oeste da zona. Nika Cicatriz-de-sangue fica no andar de cima de {area:340=Kargath}, bem acima do mestre de voo: suba pelas rampas, a seta não distingue os andares.
    .goto 1418,4.08,44.59
    .fp Kargath,21 >>Aprenda a rota de voo: {area:340=Kargath}
    .goto 1418,6.41,47.05
    .accept 1419 >>Aceite Coiotes ladrões - |cMC_FRIENDLY_Nika Cicatriz-de-sangue|r
    .req nivel=30
    .goto 1418,6.41,47.05
    .accept 1420 >>Aceite Relatório para Helgrum - |cMC_FRIENDLY_Nika Cicatriz-de-sangue|r |cff9a9a9a(para Helgrum, em {area:75=Stonard}, por volta do nível 42)|r
    .req nivel=30
    .goto 1418,2.43,46.19
    .accept 2258 >>Aceite Busca pelos reagentes dos Ermos - |cMC_FRIENDLY_Jarkal Limuno|r |cff9a9a9a(Jarkal Limuno, lá dentro)|r
    .req nivel=36
    .goto 1418,4.9,94.7
    .vendor >>Venda o lixo
step
    >>|cffffd100Elementais Inferiores da Rocha|r
    >>Os elementais pequenos vagam pelas planícies entre {area:340=Kargath} e o acampamento de Lotwil Viriato, na estrada de volta ao leste. Todo elemental de rocha da zona pode deixar cair os Estilhaços de Elemental da Rocha de Jarkal Limuno.
    .goto 1418,14.5,38.8,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,21.9,46.1,40,0
    .complete -710,1 >>Colete |cMC_LOOT_Estilhaço Pequeno de Pedra|r (Elemental Inferior da Rocha)
    .goto 1418,13.7,39.7,40,0
    .goto 1418,14.7,35.2,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,21.9,46.1,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,40.9,77.8,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,43.3,86.8,40,0
    .complete -2258,3 >>Colete |cMC_LOOT_Estilhaço de Elemental da Rocha|r (Elemental Inferior da Rocha, Elemental da Rocha)
step
    >>|cffffd100Lotwil Viriato|r
    .goto 1418,25.67,44.88
    .turnin -710 >>Entregue Um estudo dos elementos: rocha - |cMC_FRIENDLY_Lotwil Viriato|r
    .goto 1418,25.67,44.88
    .accept 711 >>Aceite Um estudo dos elementos: rocha - |cMC_FRIENDLY_Lotwil Viriato|r
    .req nivel=35;pre=710
step
    >>|cffffd100{zone:1418=Badlands}: vá matando estes pelo caminho|r
    .goto 1418,28.3,47.6,40,0
    .goto 1418,25.9,54.5,40,0
    .goto 1418,23.3,51.6,40,0
    .goto 1418,22.4,57.5,40,0
    .goto 1418,18.8,53.9,40,0
    .goto 1418,16.9,65.7,40,0
    .goto 1418,13.3,67.1,40,0
    .goto 1418,11.4,64.4,40,0
    .complete -1419,1 >>Colete |cMC_LOOT_Mandíbula de Coiote|r (Coiote Ancião do Rochedo, Coiote do Rochedo, Coiote Feroz do Rochedo)
    .goto 1418,28.3,47.6,40,0
    .goto 1418,25.9,54.5,40,0
    .goto 1418,23.3,51.6,40,0
    .goto 1418,22.4,57.5,40,0
    .goto 1418,18.8,53.9,40,0
    .goto 1418,16.9,65.7,40,0
    .goto 1418,13.3,67.1,40,0
    .goto 1418,11.4,64.4,40,0
    .complete -2258,2 >>Colete |cMC_LOOT_Presa de Coiote do Rochedo|r (Coiote Ancião do Rochedo, Coiote do Rochedo, Coiote Feroz do Rochedo)
    .goto 1418,35.2,63.18,40,0
    .goto 1418,30.43,66.21,40,0
    .goto 1418,23.99,72.97,40,0
    .goto 1418,19.88,78.39,40,0
    .goto 1418,12.78,68.85,40,0
    .goto 1418,16.09,60.06,33,0
    .goto 1418,18.08,49.3,40,0
    .complete -2258,1 >>Colete |cMC_LOOT_Moela de Urubu|r (Urubu Errante)
step
    >>|cffffd100Elementais da Rocha|r
    >>A sudeste, atravessando a bacia, os Elementais da Rocha maiores (39) ficam nas encostas a oeste de {area:345=Agmond's End}; cada um deixa cair uma laje. Todo elemental da rocha pode deixar cair os Estilhaços de Elemental da Rocha de Jarkal Limuno. Cuidado: Miragens Malévolas (42, elite) também flutuam por essas encostas.
    .goto 1418,40.4,77.1,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,46.1,77.6,40,0
    .complete -711,1 >>Colete |cMC_LOOT_Laje Grande|r (Elemental da Rocha)
    .goto 1418,40.9,77.8,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,43.3,86.8,40,0
    .goto 1418,46.1,77.6,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,21.9,46.1,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,13.7,39.7,40,0
    .complete -2258,3 >>Colete |cMC_LOOT_Estilhaço de Elemental da Rocha|r (Elemental da Rocha, Elemental Inferior da Rocha)
step
    .se group
    >>|cffffd100{area:345=Agmond's End}|r
    >>Theldurin fica entre as ruínas anãs em {area:345=Agmond's End}, logo a leste dos elementais. A tábua dele fica logo na entrada da caverna de {area:1517=Uldaman}, ao lado de elites de nível 38: uma missão para grupo.
    .goto 1418,51.05,76.88
    .accept 709 >>Aceite A solução para o fim - |cMC_FRIENDLY_Theldurin, o Perdido|r
    .req nivel=30
step
    >>|cffffd100Troggs da Abóbada de Pedra|r
    >>Os troggs da Abóbada de Pedra cavam em volta das bocas das cavernas ao sul de {area:1877=Valley of Fangs}, no caminho para o norte, saindo de {area:345=Agmond's End}; os Quebraossos e Xamãs deixam cair as lascas. Os Urubus para as asas de Bertolezo sobrevoam as colinas entre {area:1877=Valley of Fangs} e {area:345=Agmond's End}.
    .goto 1418,49.8,69.6,40,0
    .goto 1418,51,66.1,40,0
    .complete -1108,1 >>Colete |cMC_LOOT_Lâmina de Indúrio|r (Quebraossos da Abóbada de Pedra, Xamã da Abóbada de Pedra)
    .goto 1418,50.1,77.9,40,0
    .goto 1418,58,73.8,40,0
    .goto 1418,55.25,62.74,40,0
    .goto 1418,62.5,54.9,40,0
    .goto 1418,62.21,45.01,40,0
    .goto 1418,55.89,46.43,32,0
    .goto 1418,58.8,27.7,40,0
    .goto 1418,48.9,27.4,40,0
    .complete -703,1 >>Colete |cMC_LOOT_Asa de Urubu|r (Urubu, Urubu Gigante, Urubu Faminto)
step
    >>|cffffd100{area:1877=Valley of Fangs}|r
    >>A estrada ao norte para {area:1517=Uldaman} atravessa {area:1877=Valley of Fangs}: Bertolezo e Martek, o Exilado recebem as asas e as lascas no caminho.
    .goto 1418,42.34,53.13
    .turnin -703 >>Entregue Churrasquinho de urubu - |cMC_FRIENDLY_Bertolezo|r
    .goto 1418,42.2,53.01
    .turnin -1108 >>Entregue Indúrio - |cMC_FRIENDLY_Martek, o Exilado|r
    .goto 1418,42.2,53.01
    .accept 1137 >>Aceite Um bizu para o xabu - |cMC_FRIENDLY_Martek, o Exilado|r |cff9a9a9a(para Xabu em {area:2240=Mirage Raceway}, no caminho de {area:484=Freewind Post} para {zone:1446=Tanaris}, por volta do nível 43)|r
    .req nivel=28;pre=1108
step
    .se group
    >>|cffffd100Baú Antigo|r
    >>Continue para o norte pela estrada até a entrada de {area:1517=Uldaman}, no norte de {zone:1418=Badlands}: o baú fica logo na entrada da caverna. Magregan Sombrafunda e os Golens de Obsidiana (38) ficam ao lado dele, e Escavadores Umbraforja (35-36) trabalham no túnel, todos elite: mantenha o grupo unido.
    .goto 1418,39.12,18.6,8,0
    .goto 1418,39.2,19.11,8,0
    .goto 1418,39.34,18.82,8,0
    .goto 1418,39.37,18.39,8,0
    .complete -709,1 >>Colete |cMC_LOOT_Tabuleta de Ryun'eh|r (Baú Antigo) |cff9a9a9a(No subterrâneo)|r
step
    .se group
    >>|cffffd100{area:345=Agmond's End}|r
    >>Volte para o sul pela estrada, passando por {area:1877=Valley of Fangs}.
    .goto 1418,51.08,76.56
    .turnin -709 >>Entregue A solução para o fim - |cMC_FRIENDLY_Theldurin, o Perdido|r
    .goto 1418,51.08,76.56
    .accept 728 >>Aceite Em busca do compêndio de Yagyin na Cidade Baixa - |cMC_FRIENDLY_Theldurin, o Perdido|r
    .req nivel=30;pre=709
step
    >>|cffffd100{area:1878=The Dustbowl}|r
    >>A noroeste, atravessando a bacia, até o acampamento de Lotwil Viriato. Faltam estilhaços para Jarkal? Os Elementais Inferiores da Rocha (37) nas planícies a oeste do acampamento os deixam cair em cerca de uma morte a cada cinco.
    .goto 1418,26.05,45.76
    .turnin -711 >>Entregue Um estudo dos elementos: rocha - |cMC_FRIENDLY_Lotwil Viriato|r
    >>O próximo estudo de Lotwil Viriato pede braçadeiras dos Elementais Maiores da Rocha (42-44) nas ravinas do sudoeste, bem acima do seu nível: deixe para lá.
    .goto 1418,21.9,46.1,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,13.7,39.7,40,0
    .goto 1418,14.7,35.2,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,40.9,77.8,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,43.3,86.8,40,0
    .complete -2258,3 >>Colete |cMC_LOOT_Estilhaço de Elemental da Rocha|r (Elemental Inferior da Rocha, Elemental da Rocha)
step
    >>|cffffd100{area:340=Kargath}|r
    >>Siga a oeste, de volta a {area:340=Kargath}. Nika Cicatriz-de-sangue fica no andar de cima de {area:340=Kargath}, bem acima do mestre de voo: suba pelas rampas, a seta não distingue os andares.
    .goto 1418,6.45,47.35
    .turnin -1419 >>Entregue Coiotes ladrões - |cMC_FRIENDLY_Nika Cicatriz-de-sangue|r
    .goto 1418,2.43,46.19
    .turnin -2258 >>Entregue Busca pelos reagentes dos Ermos - |cMC_FRIENDLY_Jarkal Limuno|r
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/40-50/01-stranglethorn-vale
#levels 39-42
#name 39-42 {zone:1434=Stranglethorn Vale} & {zone:1435=Swamp of Sorrows}
#group Magrão Community
#next P:horde/40-50/01b-riverglades

step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Voe para a {area:1497=Undercity}|r
    >>Seu treinamento do nível 40 é na {area:1497=Undercity}: voe para lá a partir de {area:340=Kargath}, treine e pegue o zepelim nas torres do lado de fora da cidade até Grom'gol.
    .fly Undercity,1497 >>Voe para {area:1497=Undercity}
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .se complete,1164
    >>|cffffd100Geneva Celara|r
    .goto 1458,63.85,49.39
    .turnin -1164 >>Entregue Ladrão que rouba ladrão - |cMC_FRIENDLY_Geneva Celara|r
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Instrutores de {zone:1458=Undercity}|r
    .goto 1458,83.91,72.08 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,49.03,18.27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.08,17.04 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Paladin/Rogue/Priest/Mage/Warlock
step << Undead Warrior/Undead Paladin/Undead Rogue/Undead Priest/Undead Mage
    #completewith next
    .se level,>=,40
    >>|cffffd100Montaria no nível 40|r
    >>Montaria exige nível 40 e custa 100 de ouro; aprender lhe dá uma montaria. Cada raça aprende com o instrutor da própria raça: o seu é Vilma Warnam, em {area:159=Brill}, a uma cavalgada curta ao norte das torres de zepelim, com os cavalos esqueléticos de Zacarias Pústulo (20 de ouro cada) ao lado dela. Cavalgue de volta até as torres para pegar o zepelim de Grom'gol.
    >>Cavalos esqueléticos: Zacarias Pústulo, ao lado de Vilma Warnam, em {area:159=Brill}.
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Zepelim para Grom'gol|r
    .goto 1420,61.8,59.2,20
step << Hunter/Shaman/Druid
    >>|cffffd100Voe para Grom'gol|r
    .fly Grom'gol, >>Voe para Grom'gol
step
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,31.42,29.71
    .home 117 >>Defina sua Pedra de Regresso: {area:117=Grom'gol Base Camp}
    .goto 1434,32.18,27.72
    .turnin -1240 >>Entregue O troll mandingueiro - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .accept 95748 >>Aceite The Gurubashi Legends of Old - |cMC_FRIENDLY_Kin'weelay|r |cff9a9a9a(Kin'weelay: a lenda está em Zul'Kanda, onde este guia vai atrás de Gan'zulah)|r
    .req nivel=30;pre=629
    .goto 1434,32.15,27.54
    .accept 1261 >>Aceite Assim falou Marg - |cMC_FRIENDLY_Caldeirão Borbulhante|r
    .req nivel=30;pre=1240
    .goto 1434,32.18,27.72
    .accept 598 >>Aceite Colar de Osso Partido - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;todas=596+629
    .goto 1434,32.1,27.75
    .accept 2932 >>Aceite Recado sinistro - |cMC_FRIENDLY_Nimboya|r
    .req nivel=35
step
    >>|cffffd100Espreitadores da Selva|r
    >>Os Espreitadores da Selva (40-41) caçam no litoral ao sul de Grom'gol. Eles estão bem acima de você: puxe um de cada vez e descanse entre as lutas. Cuidado: Tethis, um raptor elite de nível 43, anda entre os espreitadores: deixe-o para a etapa em grupo de Maestria em raptores.
    .goto 1434,33,37,40,0
    .goto 1434,32.7,39.2,40,0
    .goto 1434,34.6,39.5,40,0
    .goto 1434,31.7,41.8,40,0
    .goto 1434,30.7,43.7,40,0
    .goto 1434,28.6,43.4,40,0
    .goto 1434,28.4,45.7,40,0
    .goto 1434,27.5,48.2,40,0
    .complete -572,1 >>Colete |cMC_LOOT_Pena de Espreitador da Selva|r (Espreitador da Selva)
step
    >>|cffffd100Clarividente Mok'thardin|r
    .goto 1434,32.08,29.15
    .turnin -572 >>Entregue O encantamento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .goto 1434,32.08,29.15
    .accept 571 >>Aceite O encantamento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .req nivel=33;pre=572
step
    >>|cffffd100Voe até {area:35=Booty Bay}|r
    .fly Booty Bay,35 >>Voe para {area:35=Booty Bay}
step
    .se complete,577
    >>|cffffd100Drizzlik|r
    >>A loja de Drizzlik fica no prédio a leste da estalagem.
    .goto 1434,28.23,77.55
    .turnin -577 >>Entregue Algumas partes faltando - |cMC_FRIENDLY_Drizzlik|r
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Gringer, o mestre de voo, espera no convés superior de {area:35=Booty Bay}. As pessoas que dão missões ficam nos passadiços ao redor do porto e na estalagem.
    .goto 1434,28.23,77.55
    .accept 628 >>Aceite Excelsior - |cMC_FRIENDLY_Drizzlik|r |cff9a9a9a(Drizzlik: o Crocolisco de Água Salgada Ancião toma sol na costa entre Zul'Kanda e Grom'gol, mais adiante neste circuito)|r
    .req nivel=31;pre=577
step
    .se complete,213
    >>|cffffd100Kebok|r
    >>Kebok fica no andar de cima, ao lado do mestre de voo.
    .goto 1434,26.96,77.23
    .turnin -213 >>Entregue Abordagem hostil - |cMC_FRIENDLY_Kebok|r
step
    .se turnedin,189
    >>|cffffd100Kebok|r
    >>Kebok, no andar de cima, já tem o próximo serviço: as presas Rachacrânio vêm dos trolls de Zul'Mamwe, mais adiante neste circuito.
    .goto 1434,26.96,77.23
    .accept 209 >>Aceite Presas Rachacrânio - |cMC_FRIENDLY_Kebok|r |cff9a9a9a(Kebok, no andar de cima)|r
    .req nivel=37;pre=189
step
    >>|cffffd100{area:35=Booty Bay}|r
    .goto 1434,26.3,73.49
    .turnin -1180 >>Entregue Patrocínio goblínico - |cMC_FRIENDLY_Mestre Portuário Lozgil|r
    .goto 1434,26.3,73.49
    .accept 1181 >>Aceite Patrocínio goblínico - |cMC_FRIENDLY_Mestre Portuário Lozgil|r
    .req nivel=29;pre=1180
    .goto 1434,26.3,73.49
    .accept 97332 >>Aceite Twice Misplaced Trust - |cMC_FRIENDLY_Mestre Portuário Lozgil|r
    .req nivel=36;todas=97328+97331
    .goto 1434,27.71,77.1
    .accept 606 >>Aceite Fazendo o Sacode tremer - |cMC_FRIENDLY_MacKinley "Lobo do Mar"|r |cff9a9a9a(MacKinley "Lobo do Mar", no último andar)|r
    .req nivel=30
    .goto 1434,27.16,76.89
    .turnin -1181 >>Entregue Patrocínio goblínico - |cMC_FRIENDLY_Barão Rezingada|r
    .goto 1434,27.16,76.89
    .accept 1182 >>Aceite Patrocínio goblínico - |cMC_FRIENDLY_Barão Rezingada|r
    .req nivel=29;pre=1181
    .goto 1434,27.1,76.89
    .turnin -669 >>Entregue Tesouro submerso - |cMC_FRIENDLY_Mestre de Frota Chifre do Mar|r
    .goto 1434,27.05,77.15
    .accept 621 >>Aceite O segredo de Zanzil - |cMC_FRIENDLY_Cranque Mirrabolha|r |cff9a9a9a(Lá dentro)|r
    .req nivel=35
    .goto 1434,27.05,77.15
    .accept 600 >>Aceite Mineração da Empreendimentos S.A. - |cMC_FRIENDLY_Cranque Mirrabolha|r
    .req nivel=30;pre=605
    .goto 1434,27.05,76.84
    .accept 617 >>Aceite Akiris aos montes - |cMC_FRIENDLY_Corsário Bloads|r
    .req nivel=38
    .goto 1434,27.41,77.45
    .vendor >>Venda o lixo
    .goto 1434,28.03,76.22
    .accept 595 >>Aceite Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Imediato Crazz|r
    .req nivel=37
step
    >>|cffffd100Correspondência dos Vela Sangrenta|r
    >>Saia da cidade pelo túnel; o bilhete fica na enseada dos piratas, logo ao norte de {area:35=Booty Bay}.
    .goto 1434,27.19,69.48
    .turnin -595 >>Entregue Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Correspondência dos Vela Sangrenta|r
    .goto 1434,27.19,69.48
    .accept 597 >>Aceite Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Correspondência dos Vela Sangrenta|r
    .req nivel=37;pre=595
step
    >>|cffffd100{area:35=Booty Bay}|r
    .goto 1434,28.03,76.22
    .turnin -597 >>Entregue Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Imediato Crazz|r
    .goto 1434,28.03,76.22
    .accept 599 >>Aceite Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Imediato Crazz|r
    .req nivel=37;pre=597
    .goto 1434,27.1,76.89
    .turnin -599 >>Entregue Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Mestre de Frota Chifre do Mar|r
step
    .se level,>=,40
    .se onquest,571
    .se !complete,571
    >>|cffffd100Gorilas do Vale da Névoa|r
    >>Os gorilas vagam pelo vale ao redor de Unbagwa. Os anciões soltam os miúdos; qualquer um pode soltar uma presa: se for pegar Febre da Selva do Espinhaço com um grupo, guarde dez para Unbagwa, cujo Mokk (44) espera a sua parada na Selva do Espinhaço por volta do nível 45. Cuidado: os Gorilas Anciões do Vale da Névoa (40-41) ficam bem juntos no vale: puxe um de cada vez.
    .goto 1434,33,66.1
    .complete -571,1 >>Colete |cMC_LOOT_Tendão de Gorila Velho|r (Gorila Ancião do Vale da Névoa)
    .goto 1434,33.03,66.12
    .complete -606,1 >>Colete |cMC_LOOT_Miúdos de Gorila do Vale da Névoa|r (Gorila Ancião do Vale da Névoa)
step
    .se level,>=,40
    .se onquest,606
    .se !complete,606
    .goto 1434,33.03,66.12,40,0
    .goto 1434,34.5,64.8,35,0
    .goto 1434,31.6,67.7,40,0
    .complete -606,1 >>Colete |cMC_LOOT_Miúdos de Gorila do Vale da Névoa|r
step
    .se level,>=,39
    .se level,<,40
    .se onquest,571+606
    .goto 1434,33.03,66.12,22,0
    .goto 1434,32.57,66.64,22,0
    .complete -571,1 >>Colete |cMC_LOOT_Tendão de Gorila Velho|r
    .goto 1434,33.03,66.12,22,0
    .goto 1434,32.57,66.64,22,0
    .complete -606,1 >>Colete |cMC_LOOT_Miúdos de Gorila do Vale da Névoa|r
step
    >>|cffffd100Mina da Empreendimentos S.A.|r
    >>Mais ao norte, os goblins da Empreendimentos S.A. cavam na mina a leste da estrada; mineradores, encarregados, topógrafos e engenhoqueiros deixam cair os cristais. Cuidado: Panteras Umbragorja furtivas e Tigresas-do-espinhaço andam em volta do acampamento.
    .goto 1434,42,45.1,40,0
    .goto 1434,41.1,43.5,40,0
    .goto 1434,41.8,42.1,40,0
    .complete -600,1 >>Colete |cMC_LOOT_Cristal Azul Canoro|r (Pedreiro da Empreendimentos S.A., Encarregado Cosella, Engenhoqueiro da Empreendimentos S.A.)
step
    .se onquest,192
    >>|cffffd100Panteras Umbragorja|r
    >>Maestria em panteras ainda está aberta: as Panteras Umbragorja (37-38) espreitam a selva ao norte da mina, em direção às colinas de Mosh'Ogg. Elas ficam furtivas, então só aparecem quando você chega perto: puxe uma de cada vez e deixe as Panteras Umbragorja Anciãs (42-43) em paz.
    .goto 1434,41.3,34.8,40,0
    .goto 1434,40.2,37.7,40,0
    .goto 1434,39.1,35.4,40,0
    .goto 1434,41.9,38.4,40,0
    .goto 1434,38.5,33.5,40,0
    .goto 1434,38.5,37.4,40,0
    .goto 1434,41.1,40.3,40,0
    .goto 1434,39.7,40.5,40,0
    .complete -192,1 >>Mate |cMC_ENEMY_Pantera Umbragorja|r
step
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,32.08,29.15
    .turnin -571 >>Entregue O encantamento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .goto 1434,32.08,29.15
    .accept 573 >>Aceite O encantamento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .req nivel=33;pre=571
step
    .se onquest,195
    >>|cffffd100Raptores Batecauda|r
    >>Maestria em raptores ainda está aberta: os Raptores Batecauda (35-36) caçam a selva entre Grom'gol e o acampamento de Nesingwary, no caminho para o norte.
    .goto 1434,32.4,23.2,40,0
    .goto 1434,32.2,21.1,40,0
    .goto 1434,33.7,25,40,0
    .goto 1434,35.8,26.7,40,0
    .goto 1434,38.1,20.1,40,0
    .goto 1434,37.8,27.5,40,0
    .goto 1434,38.7,25.3,40,0
    .goto 1434,39,21.9,40,0
    .complete -195,1 >>Mate |cMC_ENEMY_Raptor Batecauda|r
step
    .se onquest,1182
    .goto 1434,42.6,18.4
    .collect 5851,1 >>Colete |cMC_LOOT_Chave do Cosella|r (1)
    .goto 1434,43.3,20.4
    .complete -1182,1 >>Colete |cMC_LOOT_Esquemas do Regulador de Combustível|r (Maleta do Cosella)
step
    >>|cffffd100Acampamento de Rosarães Guima|r
    >>Siga a estrada para o norte; os caçadores acampam no morro acima do rio.
    .goto 1434,35.58,10.86
    .turnin -195 >>Entregue Maestria em raptores - |cMC_FRIENDLY_Rosarães Guima|r
    .goto 1434,35.58,10.86
    .accept 196 >>Aceite Maestria em raptores - |cMC_FRIENDLY_Rosarães Guima|r
    .req nivel=28;pre=195
    .goto 1434,35.49,10.55
    .turnin -192 >>Entregue Maestria em panteras - |cMC_FRIENDLY_Raciliano Gramos|r
step
    .se onquest,188
    >>|cffffd100Sin'Dall|r
    >>Sin'Dall, o tigre atrás do qual Merília Ceireles mandou você na última visita, ronda o topo do morro logo a sudoeste do acampamento.
    .goto 1434,31.47,15.5,8,0
    .goto 1434,32.21,17.39,8,0
    .complete -188,1 >>Colete |cMC_LOOT_Pata de Sin'Dall|r (Sin'Dall)
step
    .se onquest,188
    >>|cffffd100Acampamento de Rosarães Guima|r
    .goto 1434,35.55,10.55
    .turnin -188 >>Entregue Maestria em tigres - |cMC_FRIENDLY_Merília Ceireles|r
step
    .se group
    >>|cffffd100Acampamento de Rosarães Guima|r
    .goto 1434,35.49,10.55
    .accept 193 >>Aceite Maestria em panteras - |cMC_FRIENDLY_Raciliano Gramos|r
    .req nivel=28;pre=192
step
    .se !turnedin,583
    >>|cffffd100Acampamento de Rosarães Guima|r
    >>Você perdeu isto na visita anterior da rota a esta região: vem primeiro agora. É rápido e abre as missões seguintes.
    .goto 1434,35.58,10.5
    .accept 583 >>Aceite Boas-vindas à selva - |cMC_FRIENDLY_Eucunha de Clides|r
    .req nivel=28
    .goto 1434,35.58,10.86
    .turnin -583 >>Entregue Boas-vindas à selva - |cMC_FRIENDLY_Rosarães Guima|r
step
    .se onquest,338
    .se has,2725,1
    .se has,2728,1
    .se has,2730,1
    .se has,2732,1
    >>|cffffd100Capítulo I|r
    .goto 1434,35.58,10.5
    .accept 339 >>Aceite Capítulo I - |cMC_FRIENDLY_Eucunha de Clides|r |cff9a9a9a(Eucunha de Clides: todas as páginas do capítulo I estão nas suas bolsas)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -339 >>Entregue Capítulo I - |cMC_FRIENDLY_Eucunha de Clides|r
step
    .se onquest,338
    .se has,2734,1
    .se has,2735,1
    .se has,2738,1
    .se has,2740,1
    >>|cffffd100Capítulo II|r
    .goto 1434,35.58,10.5
    .accept 340 >>Aceite Capítulo II - |cMC_FRIENDLY_Eucunha de Clides|r |cff9a9a9a(Eucunha de Clides: todas as páginas do capítulo II estão nas suas bolsas)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -340 >>Entregue Capítulo II - |cMC_FRIENDLY_Eucunha de Clides|r
step
    .se onquest,338
    .se has,2742,1
    .se has,2744,1
    .se has,2745,1
    .se has,2748,1
    >>|cffffd100Capítulo III|r
    .goto 1434,35.58,10.5
    .accept 341 >>Aceite Capítulo III - |cMC_FRIENDLY_Eucunha de Clides|r |cff9a9a9a(Eucunha de Clides: todas as páginas do capítulo III estão nas suas bolsas)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -341 >>Entregue Capítulo III - |cMC_FRIENDLY_Eucunha de Clides|r
step
    .se onquest,338
    .se has,2749,1
    .se has,2750,1
    .se has,2751,1
    >>|cffffd100Capítulo IV|r
    .goto 1434,35.58,10.5
    .accept 342 >>Aceite Capítulo IV - |cMC_FRIENDLY_Eucunha de Clides|r |cff9a9a9a(Eucunha de Clides: todas as páginas do capítulo IV estão nas suas bolsas)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -342 >>Entregue Capítulo IV - |cMC_FRIENDLY_Eucunha de Clides|r
step
    .se onquest,338
    .se has,2756,1
    .se has,2757,1
    .se has,2758,1
    .se has,2759,1
    >>|cffffd100Grande Espinhaço: Veredas|r
    .goto 1434,35.58,10.5
    .turnin -338 >>Entregue Grande Espinhaço: Veredas - |cMC_FRIENDLY_Eucunha de Clides|r
step
    >>|cffffd100Ruínas de Zul'Kanda|r
    >>A oeste da expedição, os chefes Sanguescalpo Gan'zulah e Nezzliok, o Ríspido ficam juntos nas ruínas de Zul'Kunda. Limpe os guardas primeiro, depois puxe-os. Na costa entre Zul'Kunda e Grom'gol, um Crocolisco de Água Salgada Ancião (elite de nível 38) compartilha os pontos de surgimento dos crocoliscos comuns: mate-o se ele estiver lá e pegue a pele dele para Drizzlik.
    .goto 1434,23.44,8.12
    .complete -584,1 >>Colete |cMC_LOOT_Cabeça de Gan'zulah|r (Gan'zulah)
    .goto 1434,23,12
    .complete -95748,1 >>Colete |cMC_LOOT_A Terceira Lenda Troll|r (A Queda de Gurubashi) |cff9a9a9a(de A Queda de Gurubashi, nas ruínas)|r
    .goto 1434,23.52,9.53
    .complete -584,2 >>Colete |cMC_LOOT_Cabeça de Nezzliok|r (Nezzliok, o Ríspido)
step
    >>|cffffd100Grom'gol|r
    .goto 1434,32.15,27.54
    .turnin -584 >>Entregue Cabeças do Clã Sanguescalpo - |cMC_FRIENDLY_Caldeirão Borbulhante|r
    .goto 1434,32.18,27.72
    .turnin -95748 >>Entregue The Gurubashi Legends of Old - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.15,27.54
    .accept 585 >>Aceite Falando com Nezzliok - |cMC_FRIENDLY_Caldeirão Borbulhante|r
    .req nivel=30;pre=584
    .goto 1434,32.18,27.72
    .accept 598 >>Aceite Colar de Osso Partido - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;todas=596+629
    .goto 1434,32.18,27.72
    .accept 95770 >>Aceite Locating the Lost City - |cMC_FRIENDLY_Kin'weelay|r |cff9a9a9a(Kin'weelay: a entrada da caverna sob {area:104=Vile Reef}, a oeste do acampamento)|r
    .req nivel=30;pre=95748
step << Orc Warrior/Orc Paladin/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Montaria no nível 40|r
    .goto 1454,69.22,13.09
    .trainer >>Treine suas magias de classe |cff9a9a9a(Kildar, instrutor de montaria)|r
step << Troll Warrior/Troll Paladin/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Montaria no nível 40|r
    .goto 1411,55.17,75.5
    .trainer >>Treine suas magias de classe |cff9a9a9a(Xar'Ti, instrutor de montaria)|r
step << Tauren
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Montaria no nível 40|r
    .goto 1412,46.75,61.92
    .trainer >>Treine suas magias de classe |cff9a9a9a(Kar Tormenta Cantante, instrutor de montaria)|r
step << Skyborne Warrior/Skyborne Paladin/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage/Skyborne Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Montaria no nível 40|r
    .goto 2521,53.75,81.29
    .trainer >>Treine suas magias de classe |cff9a9a9a(Genn Bontempo, Instrutor de montaria, em {area:17684=Fairweather Stables}, em {area:16638=Valanaar})|r
step << Undead Warrior/Undead Paladin/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Montaria no nível 40|r
    .goto 1420,60.02,52.49
    .trainer >>Treine suas magias de classe |cff9a9a9a(Vilma Warnam, instrutora de montaria)|r
step << Warlock
    #completewith next
    .se level,>=,40
    >>|cffffd100Sua montaria no nível 40|r
    >>Bruxos não compram montaria: a sua é o Corcel Vil, da missão de classe. Zevrost, no Cleft of Shadow de {zone:1454=Orgrimmar}, a inicia, e Strahad Farsan, em {area:392=Ratchet}, a ensina, ambos na parada em {zone:1454=Orgrimmar} do guia de {zone:1444=Feralas}, por volta do nível 45.
    >>Corcel Vil: Zevrost em {zone:1454=Orgrimmar}, depois Strahad Farsan em {area:392=Ratchet}, na parada em {zone:1454=Orgrimmar} do guia de {zone:1444=Feralas}.
step
    .se onquest,95770
    .se !complete,95770
    >>|cffffd100O Arrecife Torpe|r
    >>Locating the Lost City: a oeste de Grom'gol, nade sobre {area:104=Vile Reef} e mergulhe até a entrada da caverna no recife; a missão é concluída quando você a encontra. Deixe a caverna para depois: os espreitadores da selva estão ao sul, ao longo da costa.
    .goto 1434,21.8,27.6
    .complete -95770 >>Complete Locating the Lost City |cff9a9a9a(a entrada de {area:16550=Drowned City}, debaixo d'água)|r
step
    >>|cffffd100Espreitadores da selva|r
    >>Os raptores espreitadores caçam na selva ao sul de Grom'gol, rumo à costa oeste. Cuidado: há muitos Espreitadores da Selva (40-41) aqui: puxe um de cada vez e descanse entre as lutas.
    .goto 1434,28.6,43.4,40,0
    .goto 1434,28.4,45.7,40,0
    .goto 1434,27.5,48.2,40,0
    .goto 1434,26.7,50.4,40,0
    .goto 1434,24.9,51.2,40,0
    .goto 1434,23.4,50.3,40,0
    .goto 1434,23.5,48.6,40,0
    .goto 1434,30.7,43.7,40,0
    .complete -196,1 >>Mate |cMC_ENEMY_Espreitador da Selva|r
    >>Os exploradores nagas na costa ao sul daqui (43-44) são para Bloads e Mok'thardin: guarde as duas missões para sua parada em Selva do Espinhaço, por volta do nível 45.
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Siga para o sul até {area:35=Booty Bay}. Shaky Phillipe espera no cais.
    .goto 1434,26.84,73.57
    .turnin -606 >>Entregue Fazendo o Sacode tremer - |cMC_FRIENDLY_Phillipe "Sacode"|r
    .goto 1434,26.84,73.57
    .accept 607 >>Aceite Fale novamente com MacKinley - |cMC_FRIENDLY_Phillipe "Sacode"|r
    .req nivel=30;pre=606
    .goto 1434,27.05,77.15
    .turnin -600 >>Entregue Mineração da Empreendimentos S.A. - |cMC_FRIENDLY_Cranque Mirrabolha|r
    .goto 1434,27.16,76.89
    .turnin -1182 >>Entregue Patrocínio goblínico - |cMC_FRIENDLY_Barão Rezingada|r
    .goto 1434,27.16,76.89
    .accept 1183 >>Aceite Patrocínio goblínico - |cMC_FRIENDLY_Barão Rezingada|r
    .req nivel=29;pre=1182
    .goto 1434,26.96,77.23
    .accept 209 >>Aceite Presas Rachacrânio - |cMC_FRIENDLY_Kebok|r |cff9a9a9a(Kebok, no andar de cima: as presas vêm dos Rachacrânio, mais adiante neste circuito)|r
    .req nivel=37;pre=189
    .goto 1434,27.71,77.1
    .turnin -607 >>Entregue Fale novamente com MacKinley - |cMC_FRIENDLY_MacKinley "Lobo do Mar"|r
    .goto 1434,27.71,77.1
    .accept 609 >>Aceite Vodu devido - |cMC_FRIENDLY_MacKinley "Lobo do Mar"|r |cff9a9a9a(MacKinley: guarde-a, os piratas fantasmas (43-44) esperam sua parada em Selva do Espinhaço, por volta do nível 45)|r
    .req nivel=30;pre=607
    .goto 1434,28.23,77.55
    .turnin -628 >>Entregue Excelsior - |cMC_FRIENDLY_Drizzlik|r
    .req pronta=1
    .goto 1434,28.52,75.87
    .accept 576 >>Aceite Fique de olho - |cMC_FRIENDLY_Dizzy Caolho|r |cff9a9a9a(Dizzy Caolho: guarde-a para {area:43=Wild Shore}, por volta do nível 45)|r
    .req nivel=37;pre=597
    .goto 1434,27.1,76.89
    .accept 604 >>Aceite Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Mestre de Frota Chifre do Mar|r |cff9a9a9a(Mestre de Frota Chifre do Mar: guarde-a para {area:43=Wild Shore}, por volta do nível 45)|r
    .req nivel=37;pre=599
    .goto 1434,26.93,77.34
    .accept 587 >>Aceite Levaram o rapé - |cMC_FRIENDLY_Dígui|r |cff9a9a9a(Dígui, no último andar: guarde-a para {area:43=Wild Shore}, por volta do nível 45)|r
    .req nivel=37;pre=597
    .goto 1434,27.41,77.45
    .vendor >>Venda o lixo
step
    .se level,>=,40
    >>Aldo Isque, na estalagem, e MacKinley "Lobo do Mar", no último andar, oferecem estas missões a partir do nível 40: pegue-as agora. Abaixo do 40, a parada de {area:35=Booty Bay} do guia de {zone:1444=Feralas} e {zone:1446=Tanaris} as oferece de novo.
    .goto 1434,27.07,77.36
    .accept 580 >>Aceite O grogue perdido do Aldo Isque - |cMC_FRIENDLY_Aldo Isque|r |cff9a9a9a(Aldo Isque, na estalagem: as garrafas dele dão na costa de {zone:1425=Hinterlands}, por volta do nível 48)|r
    .req nivel=40
    .goto 1434,27.71,77.1
    .accept 2872 >>Aceite A dívida de Esmirno - |cMC_FRIENDLY_MacKinley "Lobo do Mar"|r
    .req nivel=40;fechada=2873
step
    .se level,>=,40
    .se group
    >>|cffffd100Fino Algazarro|r
    >>Missão de grupo: Febre da Selva do Espinhaço termina com Mandingueiro Unbagwa no Vale da Névoa. Entregue a ele dez presas de gorila e ele chama três ondas de gorilas (41-42), uma depois da outra, e depois Mokk, o Selvagem (44). Nas gravações dos jogadores, 12 das 27 pessoas que a começaram morreram lá. Pegue se tiver um ou dois amigos junto.
    .goto 1434,27.62,76.71
    .accept 348 >>Aceite Febre da Selva do Espinhaço - |cMC_FRIENDLY_Fino Algazarro|r |cff9a9a9a(Fino Algazarro, ao lado da estalagem: a parte de Unbagwa, na parada de Grom'gol do guia de {zone:1444=Feralas})|r
    .req nivel=40
step
    .se group
    >>|cffffd100Os navios da Vela Sangrenta|r
    >>O pergaminho, Charada do Cortello, fica nos conveses dos três navios ao largo de {area:43=Wild Shore}, tripulados por piratas de nível 42-45 que vêm em pares, com capitães de 45-48: vá em grupo. A cadeia dele segue por {zone:1435=Swamp of Sorrows}, {zone:1445=Dustwallow Marsh} e {zone:1425=Hinterlands}.
    .goto 1434,29.19,88.6,8,0
    .goto 1434,29.22,88.29,8,0
    .goto 1434,29.52,89.25,8,0
    .goto 1434,30.59,90.13,8,0
    .goto 1434,30.65,90.67,8,0
    .goto 1434,30.68,89.55,8,0
    .goto 1434,33.41,88.11,8,0
    .goto 1434,33.64,88.37,8,0
    .collect 4056,1 >>Colete |cMC_LOOT_Charada do Cortello|r (1)
    .accept 624 >>Aceite Charada do Cortello |cff9a9a9a(para uma parada posterior em {zone:1435=Swamp of Sorrows})|r
    .req nivel=35;item=4056
step
    >>|cffffd100Voe para Grom'gol|r
    >>Voe de volta para Grom'gol: os Racha-crânios de Zul'Mamwe ficam logo a leste.
    .fly Grom'gol, >>Voe para Grom'gol
step
    .se level,>=,39
    .se onquest,209+598
    >>|cffffd100Ruínas de Zul'Mamwe|r
    .goto 1434,45.06,34.07,40,0
    .goto 1434,45.65,32.25,40,0
    .goto 1434,43.6,35.5,40,0
    .goto 1434,43,33.1,40,0
    .goto 1434,45.5,38,40,0
    .goto 1434,43.7,37.5,40,0
    .goto 1434,42.2,35.7,40,0
    .goto 1434,43.8,39.7,40,0
    .complete -598,1 >>Colete |cMC_LOOT_Colar de Osso Partido|r
step
    .goto 1434,47.57,39.51
    .complete -585,3 >>Colete |cMC_LOOT_Troféu Zul'Mamwe|r (Crânios-troféu de Zul'Mamwe)
    .goto 1434,46.07,32.29
    .complete -585,1 >>Colete |cMC_LOOT_Troféu de Balia'mah|r (Crânios-troféu de Balia'mah)
    .goto 1434,42.13,36.17
    .complete -585,2 >>Colete |cMC_LOOT_Troféu de Ziata'jai|r (Crânios-troféu de Ziata'jai)
step
    .se complete,598
    .se complete,95770
    >>|cffffd100Kin'weelay|r
    >>Siga para oeste até Grom'gol.
    .goto 1434,32.18,27.72
    .turnin -598 >>Entregue Colar de Osso Partido - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -95770 >>Entregue Locating the Lost City - |cMC_FRIENDLY_Kin'weelay|r
step
    .se complete,598
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -598 >>Entregue Colar de Osso Partido - |cMC_FRIENDLY_Kin'weelay|r
step
    .se complete,95770
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -95770 >>Entregue Locating the Lost City - |cMC_FRIENDLY_Kin'weelay|r
step
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,32.15,27.54
    .turnin -585 >>Entregue Falando com Nezzliok - |cMC_FRIENDLY_Caldeirão Borbulhante|r
    .goto 1434,32.1,28.78
    .accept 95141 >>Aceite Report to Rog'mar - |cMC_FRIENDLY_Comandante Aggro'gosh|r |cff9a9a9a(Comandante Aggro'gosh: para Krom'rosh em {area:16743=Rog'mar}, o forte da Horda em {zone:2548=Riverglades}, no próximo guia)|r
    .req nivel=36
    >>Guarde O encantamento de Mok'thardin, O segredo de Zanzil e as presas de Kebok: o chefe Racha-crânio, os acampamentos de Zanzil, a costa dos nagas e {area:35=Booty Bay} ficam para sua parada em Selva do Espinhaço, por volta do nível 45, depois de {zone:2548=Riverglades}.
step
    >>|cffffd100{zone:1434=Stranglethorn Vale}|r
    .goto 1434,35.7,10.8,20
step
    >>|cffffd100{area:100=Nesingwary's Expedition}|r
    >>Siga a estrada para o norte até o acampamento dos caçadores.
    .goto 1434,35.58,10.86
    .turnin -196 >>Entregue Maestria em raptores - |cMC_FRIENDLY_Rosarães Guima|r
step
    .se group
    >>|cffffd100{area:100=Nesingwary's Expedition}|r
    .goto 1434,35.58,10.86
    .accept 197 >>Aceite Maestria em raptores - |cMC_FRIENDLY_Rosarães Guima|r
    .req nivel=28;pre=196
step
    .se group
    >>|cffffd100Maestria em raptores|r
    >>São monstros elite: vale a pena formar grupo, procure gente para ir junto. Tethis é elite de nível 43: a maioria das classes encara sozinha no nível 45, mas talvez você precise de ajuda. Se estiver sozinho, pule.
    .goto 1434,31.5,41.2,15,0
    .goto 1434,32.2,42.8,15,0
    .complete -197,1 >>Colete |cMC_LOOT_Gadanho de Tethis|r (Tethis)
step
    .se group
    >>|cffffd100Maestria em panteras|r
    >>São monstros elite: vale a pena formar grupo, procure gente para ir junto. Bhag'thera é elite de nível 40: a maioria das classes encara sozinha no nível 42, mas talvez você precise de ajuda. Se estiver sozinho, pule.
    .goto 1434,49.4,24
    .complete -193,1 >>Colete |cMC_LOOT_Presa de Bhag'thera|r (Bhag'thera)
step
    .se group
    >>|cffffd100Raciliano Gramos|r
    .goto 1434,35.49,10.55
    .turnin -193 >>Entregue Maestria em panteras - |cMC_FRIENDLY_Raciliano Gramos|r
step
    .se group
    >>|cffffd100Rosarães Guima|r
    .goto 1434,35.58,10.86
    .turnin -197 >>Entregue Maestria em raptores - |cMC_FRIENDLY_Rosarães Guima|r
step
    .se group
    >>|cffffd100Rosarães Guima|r
    .goto 1434,35.58,10.86
    .accept 208 >>Aceite A grande caçada - |cMC_FRIENDLY_Rosarães Guima|r
    .req nivel=28;todas=188+193+197
step
    .se group
    >>|cffffd100A grande caçada|r
    >>São monstros elite: vale a pena formar grupo, procure gente para ir junto. Rei Bangalash é elite de nível 43: a maioria das classes encara sozinha no nível 45, mas talvez você precise de ajuda. Se estiver sozinho, pule. Cuidado: tigres e panteras umbragorja furtivas andam perto dele. Limpe tudo antes de puxá-lo. Quando é puxado, Rei Bangalash chama ajuda de qualquer bicho num raio de 20 metros.
    .goto 1434,38.2,35.6
    .complete -208,1 >>Colete |cMC_LOOT_Cabeça de Bangalash|r (Rei Bangalash)
step
    .se group
    >>|cffffd100Rosarães Guima|r
    .goto 1434,35.58,10.86
    .turnin -208 >>Entregue A grande caçada - |cMC_FRIENDLY_Rosarães Guima|r
step
    >>|cffffd100{zone:1431=Duskwood}|r
    .goto 1431,87.8,35.6,20
step
    >>|cffffd100Sicário Zaqueu|r
    .goto 1431,87.71,35.74
    .accept 1372 >>Aceite A mais pura verdade - |cMC_FRIENDLY_Sicário Zaqueu|r
    .req nivel=37
    .goto 1431,87.4,35.34
    .turnin -1372 >>Entregue A mais pura verdade - |cMC_FRIENDLY_Boticário Faustino|r
step
    >>|cffffd100{zone:1435=Swamp of Sorrows}|r
    .goto 1435,26,31.4,20
step
    >>|cffffd100Rumo a {zone:1435=Swamp of Sorrows}|r
    >>Siga a estrada para leste a partir de {zone:1431=Duskwood}, por {zone:1430=Deadwind Pass}, até o pântano. Magtoor espera em {area:657=Harborage}, o acampamento dos draeneis logo fora da estrada, onde ela chega de {zone:1430=Deadwind Pass}.
    .goto 1435,26.09,31.31
    .accept 1389 >>Aceite Cristais de draenetista - |cMC_FRIENDLY_Magtoor|r
    .req nivel=30
step
    >>|cffffd100{area:75=Stonard}|r
    >>Siga para o leste até {area:75=Stonard}, nos juncos ao sul da estrada.
    .goto 1435,44.82,56.89
    .accept 698 >>Aceite Falta de suprimentos - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, lá dentro)|r
    .req nivel=35
    .goto 1435,44.82,56.89
    .accept 1430 >>Aceite Carne fresca - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, lá dentro)|r
    .req nivel=35
    .goto 1435,45.86,54.83
    .fp Stonard,56 >>Aprenda a rota de voo: {area:75=Stonard} - |cMC_FRIENDLY_Khebra|r
    .goto 1435,47.72,55.11
    .turnin -1420 >>Entregue Relatório para Helgrum - |cMC_FRIENDLY_Helgrum, o Ligeiro|r
    .goto 1435,47.82,54.85
    .accept 1424 >>Aceite Poço de Lágrimas - |cMC_FRIENDLY_Vil'zerul|r |cff9a9a9a(Vil'zerul, no último andar)|r
    .req nivel=38
step
    >>|cffffd100Crocoliscos Dentesserra|r
    >>Os crocoliscos chafurdam nas poças em volta do acampamento de Galen Boaguarda e ao sul rumo a {area:75=Stonard}; cerca de um em quatro deixa cair uma anca.
    .goto 1435,54.9,56.2,40,0
    .goto 1435,55.8,48.7,40,0
    .goto 1435,50.4,41.5,40,0
    .goto 1435,56.5,37.3,40,0
    .goto 1435,62,31.5,40,0
    .goto 1435,70.9,17.2,40,0
    .goto 1435,80.14,19.71,40,0
    .goto 1435,83.6,33.5,40,0
    .complete -698,1 >>Colete |cMC_LOOT_Anca Não Tratada de Dentesserra|r (Crocolisco Dentesserra, Tartalisca Dentesserra)
step
    >>|cffffd100Noboru, a Borduna|r
    >>Noboru vaga pela clareira a sudoeste de {area:76=Fallow Sanctuary}; a clava dele inicia uma missão.
    .goto 1435,54.9,34.1
    .collect 6196,1 >>Colete |cMC_LOOT_Clava de Noboru|r (1)
    .accept 1392 >>Aceite Noboru, a Borduna
    .req nivel=29;item=6196
step
    >>|cffffd100Cristais de draenetista|r
    >>Siga para nordeste até {area:76=Fallow Sanctuary}. Os cristais ficam ao longo da subida até a jaula de Galen Boaguarda.
    .goto 1435,55.67,30.11,19,0
    .goto 1435,59.2,24.5,40,0
    .goto 1435,63.2,22.7,40,0
    .goto 1435,65.7,20.6,40,0
    .complete -1389,1 >>Colete |cMC_LOOT_Cristal de Draenetista|r (Cristal de Draenetista)
step
    >>|cffffd100A fuga de Galen|r
    >>Galen Boaguarda está preso em {area:76=Fallow Sanctuary}, no nordeste do pântano. Liberte-o e siga-o para fora, enfrentando as criaturas do pântano que o perseguem.
    .goto 1435,65.26,18.27
    .accept 1393 >>Aceite A fuga de Galen - |cMC_FRIENDLY_Galen Boaguarda|r
    .req nivel=30
    .complete -1393 >>Complete A fuga de Galen
step
    >>|cffffd100Cofre do Galen|r
    >>O cofre dele espera no antigo acampamento dele, ao norte de {area:75=Stonard}, no caminho de volta a oeste.
    .goto 1435,47.93,39.81
    .turnin -1393 >>Entregue A fuga de Galen - |cMC_FRIENDLY_Cofre do Galen|r
step
    >>|cffffd100{area:657=Harborage}|r
    .goto 1435,26.12,31.65
    .turnin -1392 >>Entregue Noboru, a Borduna - |cMC_FRIENDLY_Magtoor|r
    .goto 1435,26.12,31.65
    .turnin -1389 >>Entregue Cristais de draenetista - |cMC_FRIENDLY_Magtoor|r
step
    >>|cffffd100Poço de Lágrimas|r
    .goto 1435,62.44,53.12,15,0
    .goto 1435,65.4,53.5,40,0
    .goto 1435,61.5,57.9,15,0
    .goto 1435,67.5,47.3,40,0
    .goto 1435,67.5,59.8,40,0
    .goto 1435,66.6,43.4,40,0
    .goto 1435,70.7,46.2,40,0
    .goto 1435,71.7,59.89,40,0
    .complete -1424,1 >>Colete |cMC_LOOT_Artefato Atal'ai|r (Artefato Atal'ai)
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,81.11,80.8
    .turnin -698 >>Entregue Falta de suprimentos - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.11,80.8
    .accept 699 >>Aceite Falta de suprimentos - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=698
step
    >>|cffffd100Tartaliscas Dentesserra|r
    .goto 1435,82.48,98.02,34,0
    .goto 1435,75.7,99.1,40,0
    .goto 1435,88.84,93.7,40,0
    .goto 1435,94.92,97.01,40,0
    .goto 1435,84.7,64.1,40,0
    .goto 1435,86.7,56.2,40,0
    .goto 1435,86.21,36.42,40,0
    .goto 1435,86.2,20,40,0
    .complete -699,1 >>Colete |cMC_LOOT_Garra de Tartalisca Dentesserra|r (Tartalisca Dentesserra)
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,81.13,81.16
    .turnin -699 >>Entregue Falta de suprimentos - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.13,81.16
    .accept 1422 >>Aceite Ameaça do mar - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=699
    .goto 1435,83.54,80.47
    .turnin -1422 >>Entregue Ameaça do mar - |cMC_FRIENDLY_Katar|r
    .goto 1435,83.54,80.47
    .accept 1426 >>Aceite Ameaça do mar - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1422
step
    >>|cffffd100{area:75=Stonard}|r
    .goto 1435,48.04,55.06
    .turnin -1424 >>Entregue Poço de Lágrimas - |cMC_FRIENDLY_Vil'zerul|r
]===])

MagraoRegisterGuide("pt", [===[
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
    >>|cffffd100Voe para {area:340=Kargath}|r
    .fly Kargath,340 >>Voe para {area:340=Kargath}
step
    .se taxi,21
    .se !zone,16591
    >>|cffffd100Rumo a {area:16591=Riverglades}|r
    >>Novidade do Forever: este guia segue o que os jogadores fizeram em {area:16591=Riverglades}. De {area:340=Kargath}, cavalgue para sudeste por {area:3=Badlands} até a borda sul da zona: o desfiladeiro de {area:16685=Twilight's Shroud} desce até {area:16591=Riverglades}. {area:16743=Rog'mar}, o forte da Horda, fica no meio da zona, a leste pelo vale.
    .goto 2548,32,29.9
step
    .se !taxi,21
    .se !zone,16591
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    >>Novidade do Forever: este guia segue o que os jogadores fizeram em {zone:2548=Riverglades}. {zone:2548=Riverglades} ficam do outro lado do mar, em frente a {zone:1446=Tanaris}: um barco goblin sai de {area:977=Steamwheedle Port}, a nordeste de {area:976=Gadgetzan}, para {area:16727=Powderfuse Port}. Voe para {area:484=Freewind Post} em {zone:1441=Thousand Needles} e siga para sudeste por {area:439=Shimmering Flats} até {area:976=Gadgetzan}.
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step
    .se !taxi,21
    .se !zone,16591
    >>|cffffd100{area:976=Gadgetzan}|r
    >>Aprenda a rota de voo de {area:976=Gadgetzan}: poupa a cavalgada da próxima vez.
    .goto 1446,51.57,25.35
    .fp Gadgetzan,40 >>Aprenda a rota de voo: {area:976=Gadgetzan} - |cMC_FRIENDLY_Bulkrek Iracarpos|r
step
    .se !taxi,21
    .se !zone,16591
    >>|cffffd100Barco para {area:16727=Powderfuse Port}|r
    >>{area:977=Steamwheedle Port} fica na costa, a nordeste de {area:976=Gadgetzan}: espere no píer pelo barco goblin para {area:16727=Powderfuse Port}.
    .goto 1446,67.57,23.1,20
step
    .se !taxi,21
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Friz Frazzlespark tem uma barraca na ponta oeste das docas. Os outros serviços do porto ficam para mais adiante neste guia: esta caixa vai para o forte da Horda.
    .goto 2548,77,52.83
    .accept 95062 >>Aceite Frazzlespark's Crate - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Frazzlespark's Crate: para Krom'rosh em {area:16743=Rog'mar})|r
    .req nivel=36
step
    .se !taxi,21
    >>|cffffd100Oficina de Sleebo Fizzlespout|r
    >>Suba a estrada a oeste do porto: Sleebo Fizzlespout tem sua oficina na colina. As saídas de gás ficam no brejo a sudoeste dela, na sua primeira caçada para Neza Bloodsnout.
    .goto 2548,68.1,48.6
    .accept 96063 >>Aceite Gaseous Gold - |cMC_FRIENDLY_Sleebo Fizzlespout|r |cff9a9a9a(Gaseous Gold)|r
    .req nivel=36
step
    >>|cffffd100{area:16743=Rog'mar}|r
    >>Para oeste até {area:16743=Rog'mar}, o forte da Horda no meio da zona. Neza Bloodsnout fica no lado leste, Kreza Darkthorn e Krom'rosh no meio, com Grakna, o mestre das mantícoras; Innkeeper Toka e Tan'jani no lado oeste.
    .goto 2548,60.5,47.8
    .accept 96107 >>Aceite Feathers for Fletching - |cMC_FRIENDLY_Neza Bloodsnout|r
    .req nivel=36
    .goto 2548,59.82,45.98
    .accept 93788 >>Aceite Borrowed Blades - |cMC_FRIENDLY_Kreza Darkthorn|r
    .req nivel=36
    .goto 2548,59.28,45.64
    .turnin -95141 >>Entregue Report to Rog'mar - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .accept 93786 >>Aceite A Message in Blood - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(A Message in Blood)|r
    .req nivel=35
    .goto 2548,59.28,45.64
    .accept 93787 >>Aceite Food for the Taking - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(Food for the Taking)|r
    .req nivel=36
    .goto 2548,59.51,45.01
    .fp Rog'mar,3203 >>Aprenda a rota de voo: {area:16743=Rog'mar} - |cMC_FRIENDLY_Grakna|r
    .goto 2548,58.01,45.12
    .home 16743 >>Defina sua Pedra de Regresso: {area:16743=Rog'mar}
    .goto 2548,58.05,45.27
    .accept 95951 >>Aceite Fetch 'n' Fletch - |cMC_FRIENDLY_Tan'jani|r
    .req nivel=36
    .goto 2548,58.05,45.27
    .accept 95033 >>Aceite On the Other Side - |cMC_FRIENDLY_Tan'jani|r |cff9a9a9a(Tan'jani: On the Other Side, para Mandingueiro Uzer'i em {area:1099=Camp Mojache}, no guia de {zone:1444=Feralas})|r
    .req nivel=40
step
    .se onquest,95062
    >>|cffffd100Krom'rosh|r
    >>A caixa de Frazzlespark, do porto, vai para Krom'rosh, no meio do forte.
    .goto 2548,59.28,45.64
    .turnin -95062 >>Entregue Frazzlespark's Crate - |cMC_FRIENDLY_Krom'rosh|r
step
    .se available,96063,36,,,
    >>|cffffd100Oficina de Sleebo Fizzlespout|r
    >>A leste de Rog'mar, na colina acima da estrada para {area:16727=Powderfuse Port}: Sleebo Fizzlespout tem sua oficina ali. As saídas de gás ficam no brejo a sudoeste dela, na sua primeira caçada para Neza Bloodsnout.
    .goto 2548,68.1,48.6
    .accept 96063 >>Aceite Gaseous Gold - |cMC_FRIENDLY_Sleebo Fizzlespout|r |cff9a9a9a(Gaseous Gold)|r
    .req nivel=36
step
    >>|cffffd100As planícies e o brejo|r
    >>A sudeste de Rog'mar, as planícies descem até {area:16729=Terral's Watch}. Os Urubus das Planícies Baixas voam por toda parte; uma carcaça descarnada está na grama (o crânio dela inicia A Feast for Buzzards), e as saídas do brejo ficam logo depois.
    .goto 2548,68.7,48.2,40,0
    .goto 2548,68.1,50.2,40,0
    .goto 2548,67.5,52.9,40,0
    .goto 2548,69.4,52.7,40,0
    .goto 2548,68.4,55.6,40,0
    .goto 2548,69.9,57.25,26,0
    .goto 2548,71.5,58.2,40,0
    .goto 2548,68.3,60.4,40,0
    .complete -96107,1 >>Colete |cMC_LOOT_Pena de Urubu das Planícies|r (Low Plains Buzzard)
    .goto 2548,61.7,58.8
    .accept 96103 >>Aceite A Feast for Buzzards - |cMC_FRIENDLY_Picked Carcass|r
    .req nivel=36
    .goto 2548,59.5,59.3,8,0
    .goto 2548,60.1,58.5,8,0
    .goto 2548,60.2,60.8,8,0
    .goto 2548,60.6,59.4,8,0
    .goto 2548,60.8,57.6,8,0
    .goto 2548,60.9,61,8,0
    .goto 2548,61.7,60.8,8,0
    .goto 2548,62.2,55.2,8,0
    .complete -96063,1 >>Colete |cMC_LOOT_Ampola de Gás do Pântano|r (Marsh Gas Vial)
step
    .se onquest,96063
    >>|cffffd100Sleebo Fizzlespout|r
    >>Para nordeste até a oficina. O teste de estresse de Sleebo Fizzlespout é uma luta contra o G45-B4G dele ao lado da oficina: entregue a missão depois de vencê-lo.
    .goto 2548,68.1,48.6
    .turnin -96063 >>Entregue Gaseous Gold - |cMC_FRIENDLY_Sleebo Fizzlespout|r
    .goto 2548,68.1,48.6
    .accept 96067 >>Aceite Rock 'em and Sock 'em - |cMC_FRIENDLY_Sleebo Fizzlespout|r |cff9a9a9a(Rock 'em and Sock 'em)|r
    .req nivel=36;pre=96063
    .goto 2548,68.2,48.6
    .complete -96067 >>Complete Rock 'em and Sock 'em |cff9a9a9a(o teste de estresse: vença o G45-B4G ao lado da oficina)|r
    .goto 2548,68.1,48.6
    .turnin -96067 >>Entregue Rock 'em and Sock 'em - |cMC_FRIENDLY_Sleebo Fizzlespout|r
step
    >>|cffffd100Neza Bloodsnout|r
    >>De volta a oeste, até o lado leste de {area:16743=Rog'mar}.
    .goto 2548,60.5,47.8
    .turnin -96107 >>Entregue Feathers for Fletching - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 96108 >>Aceite Poison Tips - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(Poison Tips)|r
    .req nivel=36;pre=96107
    .goto 2548,60.5,47.8
    .turnin -96103 >>Entregue A Feast for Buzzards - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 96104 >>Aceite Song of the Strider - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(Song of the Strider)|r
    .req nivel=36;pre=96103
step
    >>|cffffd100As víboras e os pernaltas|r
    >>As Víboras da Clareira se escondem no capim alto a sudeste da cidade; os Pernaltas Errantes pastam ao lado delas. Cavalry Scout Alturin, um elite da Aliança (nível 45), cavalga pela estrada de {area:16729=Terral's Watch} até {area:16725=Wheeler's Grange}, ao longo da borda sudoeste do capim: fique longe dele.
    .goto 2548,62.2,52.3,40,0
    .goto 2548,60.4,54.5,40,0
    .goto 2548,64.1,51.8,40,0
    .goto 2548,61.7,56.5,40,0
    .goto 2548,63.4,55.4,40,0
    .goto 2548,58.3,55.1,40,0
    .goto 2548,60.2,58.7,40,0
    .goto 2548,63.1,58.9,40,0
    .complete -96108,1 >>Colete |cMC_LOOT_Peçonha de Víbora da Clareira|r (Glade Viper)
    .goto 2548,63.7,53,40,0
    .goto 2548,66.49,55.19,15,0
    .goto 2548,68.6,53.8,40,0
    .goto 2548,68.5,48.1,40,0
    .goto 2548,66.17,44.82,35,0
    .goto 2548,65.9,41.4,40,0
    .goto 2548,62.01,47.05,15,0
    .goto 2548,58.3,54.2,40,0
    .complete -96104,1 >>Colete |cMC_LOOT_Bico de Moa Intacto|r (Roving Tallstrider)
step
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -96108 >>Entregue Poison Tips - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 96109 >>Aceite A Hunter's Quiver - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(A Hunter's Quiver)|r
    .req nivel=36;pre=96108
    .goto 2548,60.5,47.8
    .turnin -96104 >>Entregue Song of the Strider - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se group
    >>|cffffd100King of the Wild Plains|r
    >>Ombassa, um leão elite (nível 41), ronda as planícies ao sul de {area:16743=Rog'mar}, onde estão os leões: é recomendado formar um grupo.
    .goto 2548,60.5,47.8
    .accept 96105 >>Aceite King of the Wild Plains - |cMC_FRIENDLY_Neza Bloodsnout|r
    .req nivel=36;pre=96104
step
    >>|cffffd100Os leões|r
    >>Os leões das Planícies Selvagens vagam pelas planícies logo ao sul de {area:16743=Rog'mar}. Cuidado: Ombassa, um leão elite (nível 41), ronda as mesmas planícies em torno de 59.6,53.2: fique de olho nele e puxe os leões para longe de onde ele anda.
    .goto 2548,61.5,49.7,40,0
    .goto 2548,59.6,49,40,0
    .goto 2548,63.3,50.4,40,0
    .goto 2548,59.2,46.9,40,0
    .goto 2548,62,52.4,40,0
    .goto 2548,59.6,52.1,40,0
    .goto 2548,60.7,54.4,40,0
    .goto 2548,59.3,56.2,40,0
    .complete -96109,1 >>Colete |cMC_LOOT_Pelego de Leão Premiado|r (Wildplains Patriarch, Wildplains Huntress)
step
    .se group
    >>|cffffd100Ombassa|r
    .goto 2548,59.6,53.6
    .complete -96105,1 >>Colete |cMC_LOOT_Pelego de Ombassa|r (Ombassa)
step
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -96109 >>Entregue A Hunter's Quiver - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 94532 >>Aceite Gnoll Infestation - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(Gnoll Infestation)|r
    .req nivel=36;pre=96109;fechada=94678
step
    .se onquest,96105
    >>|cffffd100Os elites de Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -96105 >>Entregue King of the Wild Plains - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se group
    >>|cffffd100Snargl's Snout|r
    >>Snargl é um gnoll elite (nível 40) que perambula pelos acampamentos do sudoeste de {area:16737=Bristle Hills}: é recomendado formar um grupo.
    .goto 2548,60.5,47.8
    .accept 94533 >>Aceite Snargl's Snout - |cMC_FRIENDLY_Neza Bloodsnout|r
    .req nivel=36;pre=96109;fechada=94679
step
    >>|cffffd100Kreza Darkthorn|r
    .goto 2548,59.82,45.98
    .accept 94535 >>Aceite Bristle Hills Bandits - |cMC_FRIENDLY_Kreza Darkthorn|r |cff9a9a9a(Bristle Hills Bandits)|r
    .req nivel=36;pre=96109
step
    >>|cffffd100{area:16736=Turner's Logging Camp}|r
    >>Atravesse o rio a sudoeste até o acampamento madeireiro da Aliança. Os lenhadores carregam os machados. Saqueie Braçadas de Madeira das Pilhas de Lenha dos Camponeses pelo acampamento e use-as para fazer Lanças de Espetar Improvisadas. Ghostmaw, um elite (nível 42), ronda o rio perto do acampamento: se ele vier na sua direção, recue e deixe-o passar.
    .goto 2548,43.4,57.5,32,0
    .goto 2548,42.6,58.8,40,0
    .goto 2548,42.3,61.2,40,0
    .goto 2548,39.7,57.3,40,0
    .goto 2548,39.9,60.2,40,0
    .goto 2548,43.2,63,40,0
    .goto 2548,38.1,59.1,40,0
    .goto 2548,40,63.3,40,0
    .complete -93788,1 >>Colete |cMC_LOOT_Machado do Madeireiro|r (Turner's Mill Lumberjack)
    .goto 2548,37.3,61.4,8,0
    .goto 2548,37.7,60,8,0
    .goto 2548,37.8,58.5,8,0
    .goto 2548,38.3,63.5,8,0
    .goto 2548,38.5,65.4,8,0
    .goto 2548,38.7,62.4,8,0
    .goto 2548,39.5,62.3,8,0
    .goto 2548,39.8,62.8,8,0
    .collect 271629,1 >>Colete |cMC_LOOT_Braçada de Madeira|r (1) |cff9a9a9a(Braçada de Madeira, das Pilhas de Lenha dos Camponeses)|r
    .goto 2548,39.2,62.8
    .complete -95951,1 >>Use |cMC_LOOT_Braçada de Madeira|r |cff9a9a9a(Braçada de Madeira: transforme em Lanças de Espetar Improvisadas)|r
    .use 271629
step
    >>|cffffd100{area:16737=Bristle Hills}|r
    >>Para o oeste, em {area:16737=Bristle Hills}: os gnolls de Cristarrubra acampam nas encostas e carregam o minério roubado. Avance para sudoeste pelos acampamentos deles. Cuidado: Snargl, um gnoll elite (nível 40), vaga pelos acampamentos do sudoeste: puxe os gnolls para longe dele.
    .goto 2548,33.1,62.3,40,0
    .goto 2548,32.3,60.3,40,0
    .goto 2548,30.7,61.3,40,0
    .goto 2548,31.3,63.8,40,0
    .goto 2548,31.9,66.2,40,0
    .goto 2548,30.4,66.2,40,0
    .goto 2548,30.4,68.2,40,0
    .goto 2548,29.6,59.1,40,0
    .complete -94532,1 >>Mate |cMC_ENEMY_Redridge Mystic|r
    .goto 2548,33.2,62,40,0
    .goto 2548,32.6,60.2,40,0
    .goto 2548,31.2,62.5,40,0
    .goto 2548,30.5,65.4,40,0
    .goto 2548,30.2,70,40,0
    .goto 2548,29.1,59.8,40,0
    .goto 2548,29.3,58,40,0
    .goto 2548,28.8,56.4,40,0
    .complete -94532,2 >>Mate |cMC_ENEMY_Redridge Trapper|r
    .goto 2548,33.5,61.2,40,0
    .goto 2548,32.4,63.1,40,0
    .goto 2548,30.7,62.8,40,0
    .goto 2548,30.6,66.3,40,0
    .goto 2548,31.8,66.1,40,0
    .goto 2548,30.2,69.2,40,0
    .goto 2548,28.4,66.3,40,0
    .goto 2548,28.1,60.2,40,0
    .complete -94532,3 >>Mate |cMC_ENEMY_Redridge Brute|r
    .goto 2548,32.8,62.6,40,0
    .goto 2548,32.5,60.2,40,0
    .goto 2548,30.3,60.2,40,0
    .goto 2548,29.1,57.8,40,0
    .goto 2548,27.9,59.9,40,0
    .goto 2548,31,63.2,40,0
    .goto 2548,30.6,65.7,40,0
    .goto 2548,31.9,65.9,40,0
    .complete -94535,1 >>Colete |cMC_LOOT_Minério Roubado|r (Redridge Brute, Redridge Trapper, Redridge Scout)
step
    .se group
    >>|cffffd100Snargl|r
    .goto 2548,16.1,73.2
    .complete -94533,1 >>Colete |cMC_LOOT_Focinho de Snargl|r (Snargl)
step
    >>|cffffd100Gelinda Coppergleam|r
    >>Saia das colinas para sudeste: Gelinda Coppergleam, uma garimpeira que negocia com os dois lados, acampou perto da depressão dos dracônicos Escama-de-brasa.
    .goto 2548,30.2,69.2
    .accept 95792 >>Aceite Clear 'em Out - |cMC_FRIENDLY_Gelinda Coppergleam|r |cff9a9a9a(Clear 'em Out)|r
    .req nivel=36
    .goto 2548,30.2,69.2
    .accept 95934 >>Aceite Proof of Profit - |cMC_FRIENDLY_Gelinda Coppergleam|r |cff9a9a9a(Proof of Profit)|r
    .req nivel=36
step
    >>|cffffd100A depressão Escamácinza|r
    >>Os filhotes fazem ninho por toda a depressão; os guerreiros guardam o fundo, perto de Dracônia Cúbica. Os guerreiros são nível 41-42: puxe um de cada vez. Scaldaron, um draco elite raro, também pode estar por aqui: deixe-o em paz, a menos que tenha um grupo.
    .goto 2548,30,72.2,40,0
    .goto 2548,31.1,73.4,26,0
    .goto 2548,29.7,74.5,40,0
    .complete -95792,1 >>Mate |cMC_ENEMY_Cinderscale Whelp|r
    .goto 2548,29.6,73.1
    .complete -95792,2 >>Mate |cMC_ENEMY_Cinderscale Warrior|r
    .goto 2548,30,73.3
    .complete -95934,1 >>Colete |cMC_LOOT_Dracônia Cúbica|r (Cubic Draconia)
step
    >>|cffffd100Gelinda Coppergleam|r
    .goto 2548,30.2,69.2
    .turnin -95792 >>Entregue Clear 'em Out - |cMC_FRIENDLY_Gelinda Coppergleam|r
    .goto 2548,30.2,69.2
    .turnin -95934 >>Entregue Proof of Profit - |cMC_FRIENDLY_Gelinda Coppergleam|r
step
    >>|cffffd100{area:16735=Meadowsbrook}|r
    >>Para o leste até {area:16735=Meadowsbrook}, a fazenda da Aliança junto ao rio: os peões trabalham nos campos e as sacolas de ração ficam perto dos celeiros. {area:16744=Southern Watch}, o posto avançado da Aliança na estrada, tem guardas: passe ao sul dele. Cuidado: Ghostmaw, um elite (nível 42), caça ao longo do rio perto da fazenda: fique de olho na margem.
    .goto 2548,43.1,77.4,40,0
    .goto 2548,42.7,79.8,27,0
    .goto 2548,45.3,77,40,0
    .goto 2548,43.7,81.8,40,0
    .goto 2548,45.4,79.7,40,0
    .goto 2548,46.6,77.7,40,0
    .goto 2548,46,82.8,40,0
    .goto 2548,47.3,81,40,0
    .complete -93786,1 >>Mate |cMC_ENEMY_Meadowsbrook Farmhand|r
    .goto 2548,43.2,82.4,8,0
    .goto 2548,44.6,79.8,8,0
    .goto 2548,45,80.4,8,0
    .goto 2548,45.3,81.8,8,0
    .goto 2548,45.8,79.1,8,0
    .goto 2548,46,82.3,8,0
    .goto 2548,46.1,79.8,8,0
    .goto 2548,46.1,82.8,8,0
    .complete -93787,1 >>Colete |cMC_LOOT_Algibeira com Mantimentos|r (Feed Satchel)
step
    >>|cffffd100{area:16743=Rog'mar}|r
    >>Volte para {area:16743=Rog'mar}, onde sua Pedra de Regresso está definida: primeiro Tan'jani, no lado oeste do forte, depois Krom'rosh, Gorg junto à fogueira, Kreza Darkthorn e Neza Bloodsnout no caminho para o leste pelo forte.
    .goto 2548,58.05,45.27
    .turnin -95951 >>Entregue Fetch 'n' Fletch - |cMC_FRIENDLY_Tan'jani|r
    .goto 2548,58.05,45.27
    .accept 95955 >>Aceite Stick 'Em - |cMC_FRIENDLY_Tan'jani|r |cff9a9a9a(Stick 'Em)|r
    .req nivel=36;pre=95951
    .goto 2548,59.28,45.64
    .turnin -93786 >>Entregue A Message in Blood - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .turnin -93787 >>Entregue Food for the Taking - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .accept 94480 >>Aceite A Gift From Our Enemies - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(A Gift From Our Enemies)|r
    .req nivel=36;pre=93787
    .goto 2548,59.28,45.64
    .accept 94483 >>Aceite Show Them How It's Done - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(Show Them How It's Done)|r
    .req nivel=36;todas=93786+93787
    .goto 2548,58.54,44.59
    .turnin -94480 >>Entregue A Gift From Our Enemies - |cMC_FRIENDLY_Gorg|r
    .goto 2548,58.54,44.59
    .accept 94481 >>Aceite A Serving of Strength - |cMC_FRIENDLY_Gorg|r |cff9a9a9a(A Serving of Strength)|r
    .req nivel=36;pre=94480
    .goto 2548,59.82,45.98
    .turnin -93788 >>Entregue Borrowed Blades - |cMC_FRIENDLY_Kreza Darkthorn|r
    .goto 2548,59.82,45.98
    .turnin -94535 >>Entregue Bristle Hills Bandits - |cMC_FRIENDLY_Kreza Darkthorn|r
    .goto 2548,59.82,45.98
    .accept 93976 >>Aceite The Goblin Trader - |cMC_FRIENDLY_Kreza Darkthorn|r |cff9a9a9a(The Goblin Trader: para Friz Frazzlespark em {area:16727=Powderfuse Port}, guarde-a)|r
    .req nivel=36;pre=93788
    .goto 2548,60.5,47.8
    .turnin -94532 >>Entregue Gnoll Infestation - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se onquest,94533
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -94533 >>Entregue Snargl's Snout - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se group
    >>|cffffd100WANTED: Ghostmaw|r
    >>Ghostmaw é um elite (nível 42) que caça ao longo do rio a sudoeste de {area:16743=Rog'mar}, perto do acampamento de Farholde, para onde você vai em seguida: é recomendado formar um grupo. O cartaz fica no meio do forte.
    .goto 2548,59.5,47
    .accept 95992 >>Aceite WANTED: Ghostmaw - |cMC_FRIENDLY_WANTED!|r |cff9a9a9a(o cartaz WANTED!)|r
    .req nivel=38
step
    >>|cffffd100O campo de treinamento|r
    >>Ao norte do forte, os Recrutas de Rog'mar treinam: use o Ensopado Substancial de Gorg neles. Cuidado: Ghostmaw, um elite (nível 42), pode subir do rio ao sul do forte: deixe-o passar.
    .goto 2548,60.8,37
    .complete -94481,1 >>Use |cMC_LOOT_Ensopado Substancial|r
    .use 265066
step
    >>|cffffd100Gorg|r
    .goto 2548,58.54,44.59
    .turnin -94481 >>Entregue A Serving of Strength - |cMC_FRIENDLY_Gorg|r
step
    >>|cffffd100O rio e o acampamento de Farholde|r
    >>A sudoeste de Rog'mar, o rio corre entre as fazendas: empale os Crocoliscos de Água Doce com as lanças de Tan'jani. A Aliança treina seus batedores e sacerdotes num acampamento na outra margem. Cavalry Scout Alturin, o Elite da Aliança, percorre a estrada logo a leste do acampamento: puxe os batedores e sacerdotes para longe dela. Cuidado: Ghostmaw, um Elite (nível 42), caça ao longo deste rio: se ele vier na sua direção, recue e deixe-o passar.
    .goto 2548,51.75,51.97
    .complete -95955,1 >>Use |cMC_LOOT_Lança de Espetar Improvisada|r |cff9a9a9a(as lanças de Tan'jani, nos Crocodilos de água doce do rio)|r
    .use 271639
    .goto 2548,48.4,66,40,0
    .goto 2548,46.3,65.9,40,0
    .goto 2548,46.6,68.7,40,0
    .goto 2548,44.5,63.1,40,0
    .goto 2548,51.4,69.8,37,0
    .complete -94483,1 >>Mate |cMC_ENEMY_Farholde Priest|r
    .goto 2548,47.72,65.62,40,0
    .goto 2548,51.36,69.93,40,0
    .goto 2548,44.74,65.44,40,0
    .complete -94483,2 >>Mate |cMC_ENEMY_Farholde Scout|r
step
    .se group
    >>|cffffd100Ghostmaw|r
    .goto 2548,50,54.4
    .complete -95992,1 >>Colete |cMC_LOOT_Presa de Gorjalma|r (Ghostmaw)
step
    >>|cffffd100{area:16743=Rog'mar}|r
    .goto 2548,58.05,45.27
    .turnin -95955 >>Entregue Stick 'Em - |cMC_FRIENDLY_Tan'jani|r
    .goto 2548,59.28,45.64
    .turnin -94483 >>Entregue Show Them How It's Done - |cMC_FRIENDLY_Krom'rosh|r
step
    .se onquest,95992
    >>|cffffd100Tan'jani|r
    .goto 2548,58.05,45.27
    .turnin -95992 >>Entregue WANTED: Ghostmaw - |cMC_FRIENDLY_Tan'jani|r
step
    >>|cffffd100Tran'gul|r
    >>Tran'gul está ao lado de Krom'rosh no meio de {area:16743=Rog'mar}: agora que o acampamento de Farholde aprendeu a lição, ele tem trabalho em {area:16723=Sunnyglade}.
    .goto 2548,59.46,44.05
    .accept 94672 >>Aceite Encroaching Twilight - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Encroaching Twilight)|r
    .req nivel=36;pre=94483
    .goto 2548,59.46,44.05
    .accept 94680 >>Aceite Twilight Missives - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Twilight Missives)|r
    .req nivel=36;pre=94483
step
    >>|cffffd100Fuzzle|r
    .goto 2548,47.2,51.2
    .accept 94961 >>Aceite Biting the Hand - |cMC_FRIENDLY_Fuzzle|r
    .req nivel=36
step
    >>|cffffd100{area:16723=Sunnyglade}|r
    >>Os cultistas enchem as ruas e os campos; os Necromantes Sombrios no lado norte da cidade levam as missivas. Os ossos de dedo caem de todos eles. Cuidado: Chogg'Zac, um ogro Elite (nível 41), anda pelas ruas a oeste de {area:16723=Sunnyglade}, por volta de 44-47,47-52. Puxe os cultistas até você e deixe-o passar.
    .goto 2548,46.1,54.1,40,0
    .goto 2548,48.3,59,40,0
    .goto 2548,50.3,52.5,40,0
    .goto 2548,52.2,52,40,0
    .goto 2548,51.5,48.5,40,0
    .goto 2548,53.1,48.3,40,0
    .goto 2548,54.8,46.3,40,0
    .goto 2548,52.4,45.1,40,0
    .complete -94672,1 >>Mate |cMC_ENEMY_Twilight Raider|r
    .goto 2548,47.8,52.2,40,0
    .goto 2548,47.7,49.3,40,0
    .goto 2548,49.6,47.5,40,0
    .goto 2548,48.4,44.7,40,0
    .goto 2548,46.5,46.3,40,0
    .goto 2548,45.6,44,40,0
    .goto 2548,45,48.1,40,0
    .goto 2548,43,46.9,40,0
    .complete -94672,2 >>Mate |cMC_ENEMY_Twilight Shadowmancer|r
    .goto 2548,45.35,50.69,35,0
    .goto 2548,43.8,52.6,40,0
    .goto 2548,47.6,50.1,40,0
    .goto 2548,49,52.5,40,0
    .goto 2548,50,50.1,40,0
    .goto 2548,49.1,47.6,40,0
    .goto 2548,48,45,40,0
    .goto 2548,46.3,47.2,40,0
    .complete -94672,3 >>Mate |cMC_ENEMY_Twilight Neophyte|r
    .goto 2548,45.6,55,40,0
    .goto 2548,43.9,52.1,40,0
    .goto 2548,45.7,50.6,40,0
    .goto 2548,45,48.1,40,0
    .goto 2548,46.5,46.3,40,0
    .goto 2548,45.6,44,40,0
    .goto 2548,48.4,44.7,40,0
    .goto 2548,49.6,47.5,40,0
    .complete -94680,1 >>Colete |cMC_LOOT_Missiva do Crepúsculo|r (Twilight Shadowmancer)
    .goto 2548,45.7,54.9,40,0
    .goto 2548,48.6,58.8,40,0
    .goto 2548,53.2,58,40,0
    .goto 2548,55.7,52.4,40,0
    .goto 2548,58.3,48.5,40,0
    .goto 2548,55.1,42.1,40,0
    .goto 2548,52.8,48.5,40,0
    .goto 2548,49.3,47.3,40,0
    .complete -94961,1 >>Colete |cMC_LOOT_Osso de Dedo do Crepúsculo|r (Twilight Shadowmancer, Twilight Raider, Twilight Neophyte)
step
    >>|cffffd100Fuzzle|r
    >>Fuzzle quer sair de {area:16723=Sunnyglade}: leve-o para o oeste até o tesouro dele na borda da vila e mantenha os cultistas longe dele.
    .goto 2548,47.2,51.2
    .turnin -94961 >>Entregue Biting the Hand - |cMC_FRIENDLY_Fuzzle|r
    .goto 2548,47.2,51.2
    .accept 94963 >>Aceite Biting the Hand - |cMC_FRIENDLY_Fuzzle|r |cff9a9a9a(Biting the Hand)|r
    .req nivel=36;pre=94961
    .goto 2548,41.6,47.7
    .complete -94963 >>Complete Biting the Hand |cff9a9a9a(leve Fuzzle para fora de {area:16723=Sunnyglade} até o tesouro dele, a oeste da cidade)|r
    .goto 2548,41.6,47.7
    .turnin -94963 >>Entregue Biting the Hand
step
    >>|cffffd100Tran'gul|r
    >>Volte para o leste até {area:16743=Rog'mar}.
    .goto 2548,59.46,44.05
    .turnin -94672 >>Entregue Encroaching Twilight - |cMC_FRIENDLY_Tran'gul|r
    .goto 2548,59.46,44.05
    .turnin -94680 >>Entregue Twilight Missives - |cMC_FRIENDLY_Tran'gul|r
    .goto 2548,59.46,44.05
    .accept 94727 >>Aceite Digging for Answers - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Digging for Answers: para Clubtoe em {area:16723=Sunnyglade})|r
    .req nivel=36;pre=94680;todas=94672+94680
step
    >>|cffffd100Clubtoe|r
    >>Para oeste de novo até {area:16723=Sunnyglade}: Clubtoe, um mineiro do Crepúsculo que quer sair, espera dentro da caverna embaixo da borda leste da cidade, um andar abaixo da rua. Convença-o e depois entregue a missão de Tran'gul; um dos ogros desaparecidos fica a poucos passos a oeste.
    .goto 2548,49.9,46.9
    .complete -94727 >>Complete Digging for Answers |cff9a9a9a(convença Clubtoe)|r
    .goto 2548,49.9,47.1
    .turnin -94727 >>Entregue Digging for Answers - |cMC_FRIENDLY_Clubtoe|r
    .goto 2548,49.9,47.1
    .accept 95417 >>Aceite The Purple Ones - |cMC_FRIENDLY_Clubtoe|r |cff9a9a9a(The Purple Ones)|r
    .req nivel=36;pre=94727
    .goto 2548,49.9,47.1
    .accept 95602 >>Aceite Sickening Lights - |cMC_FRIENDLY_Clubtoe|r |cff9a9a9a(Sickening Lights)|r
    .req nivel=36;pre=94727
    .goto 2548,49.2,46.8
    .turnin -95417 >>Entregue The Purple Ones - |cMC_FRIENDLY_Twilight Brute|r
    .goto 2548,49.2,46.8
    .accept 95601 >>Aceite The Purple Ones - |cMC_FRIENDLY_Twilight Brute|r |cff9a9a9a(The Purple Ones)|r
    .req nivel=36;pre=95417
step
    >>|cffffd100Os terrenos do ritual|r
    >>Os ritualistas e seus brutamontes fortalecidos se reúnem nos círculos de ritual no meio de {area:16723=Sunnyglade}: destrua cinco dos círculos. Cuidado: Chogg'Zac, o ogro Elite (nível 41), passa por aqui vindo das ruas a oeste: fique de olho nele antes de cada puxada.
    .goto 2548,48.6,48.2,40,0
    .goto 2548,49.3,45.7,40,0
    .goto 2548,50.4,46.6,27,0
    .goto 2548,49.8,50,40,0
    .goto 2548,47.8,50.6,40,0
    .goto 2548,45.6,51.2,33,0
    .complete -95601,1 >>Mate |cMC_ENEMY_Empowered Brute|r
    .goto 2548,48.5,44.5,40,0
    .goto 2548,49,47.9,40,0
    .goto 2548,50.3,45.1,40,0
    .goto 2548,51,46.7,40,0
    .goto 2548,49.7,50,40,0
    .goto 2548,47.6,50.4,40,0
    .complete -95601,2 >>Mate |cMC_ENEMY_Twilight Ritualist|r
    .goto 2548,47.7,49.9
    .complete -95602 >>Complete Sickening Lights |cff9a9a9a(destrua 5 Círculos Ritualísticos do Crepúsculo)|r
step
    >>|cffffd100Clubtoe|r
    .goto 2548,49.9,47.1
    .turnin -95601 >>Entregue The Purple Ones - |cMC_FRIENDLY_Clubtoe|r
    .goto 2548,49.9,47.1
    .turnin -95602 >>Entregue Sickening Lights - |cMC_FRIENDLY_Clubtoe|r
step
    .se group
    >>|cffffd100Twilight No More!|r
    .goto 2548,49.9,47.1
    .accept 95427 >>Aceite Twilight No More! - |cMC_FRIENDLY_Clubtoe|r
    .req nivel=36;pre=95601;todas=95601+95602
step
    .se group
    >>|cffffd100Chogg'Zac|r
    .goto 2548,44.9,51
    .complete -95427,2 >>Colete |cMC_LOOT_Cabeça de Chogg|r (Chogg'Zac)
    .goto 2548,44.9,51
    .complete -95427,1 >>Colete |cMC_LOOT_Cabeça de Zac|r (Chogg'Zac)
step
    .se complete,95427
    >>|cffffd100Clubtoe|r
    .goto 2548,49.9,47.1
    .turnin -95427 >>Entregue Twilight No More! - |cMC_FRIENDLY_Clubtoe|r
    .goto 2548,49.9,47.1
    .accept 95418 >>Aceite Spread the Word - |cMC_FRIENDLY_Clubtoe|r |cff9a9a9a(Spread the Word: para Tran'gul em {area:16743=Rog'mar})|r
    .req nivel=36;pre=95427
step
    .se onquest,95418
    >>|cffffd100Tran'gul|r
    >>Volte para o leste até {area:16743=Rog'mar}: a mensagem de Clubtoe vai para Tran'gul, e a de Tran'gul para Clugfist, o chefe dos ogros.
    .goto 2548,59.46,44.05
    .turnin -95418 >>Entregue Spread the Word - |cMC_FRIENDLY_Tran'gul|r
    .goto 2548,59.46,44.05
    .accept 95420 >>Aceite Land of Giants - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Land of Giants: para Clugfist em {area:16726=Bolder'ok})|r
    .req nivel=36;todas=95418+94672+94680+94727+95417+95427+95601+95602
step
    .se group
    >>|cffffd100WANTED: Scoutmaster Vargas|r
    >>Scoutmaster Vargas é um Elite (nível 42) no acampamento dos batedores da Aliança nas colinas a sudeste de Na'zok, para onde você vai em seguida: recomenda-se formar Grupo. O cartaz fica pendurado no meio do forte; Neza Bloodsnout recebe o olho, mais adiante neste Guia.
    .goto 2548,59.6,46.9
    .accept 95882 >>Aceite WANTED: Scoutmaster Vargas
    .req nivel=38
step
    >>|cffffd100O acampamento de Na'zok|r
    >>A nordeste de {area:16743=Rog'mar}, subindo as colinas: Na'zok vigia os javalis Presa-pálida do seu acampamento.
    .goto 2548,70.63,28.13
    .accept 95163 >>Aceite Drive Them Back - |cMC_FRIENDLY_Na'zok|r |cff9a9a9a(Drive Them Back)|r
    .req nivel=38
    .goto 2548,70.63,28.13
    .accept 95162 >>Aceite Paletusk Harvesting - |cMC_FRIENDLY_Na'zok|r |cff9a9a9a(Paletusk Harvesting)|r
    .req nivel=38
step
    .se onquest,95420
    >>|cffffd100{area:16726=Bolder'ok}|r
    >>Para noroeste até {area:16726=Bolder'ok}, a cidade dos ogros. Clugfist, o chefe dela, fica sentado na colina. Os ogros são amistosos enquanto você os deixar em paz.
    .goto 2548,64.42,14.65
    .turnin -95420 >>Entregue Land of Giants - |cMC_FRIENDLY_Clugfist|r
    .goto 2548,64.42,14.65
    .accept 95424 >>Aceite Might Makes Right - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Might Makes Right)|r
    .req nivel=36;pre=95420
    .goto 2548,64.42,14.65
    .accept 95425 >>Aceite Unworthy Champion - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Unworthy Champion)|r
    .req nivel=36;pre=95420
step
    .se onquest,95424+95425
    >>|cffffd100O acampamento dos ogros do Crepúsculo|r
    >>Os Espancadores e os Invoca-fogo do Crepúsculo acampam na serra a leste de Na'zok. Klunk, que carrega o Achata-crânio, fica no meio deles. Logo ao sul dos ogros, Scoutmaster Vargas (um Elite da Aliança, nível 42) e seus Emboscadores de Farholde ocupam o acampamento dos batedores: fique ao norte dele, a menos que tenha vindo com um Grupo para enfrentá-lo.
    .goto 2548,67.6,28.5,40,0
    .goto 2548,66.8,31.3,40,0
    .goto 2548,69.7,31.9,40,0
    .goto 2548,69.9,28.8,40,0
    .goto 2548,72.3,34.4,40,0
    .goto 2548,74.7,32.2,40,0
    .goto 2548,76.5,33.5,40,0
    .goto 2548,77.8,31.5,40,0
    .complete -95424,1 >>Mate |cMC_ENEMY_Twilight Mauler|r
    .goto 2548,75.7,26.9
    .complete -95424,2 >>Mate |cMC_ENEMY_Twilight Firecaller|r
    .goto 2548,76.1,27.3,37,0
    .goto 2548,74.06,26.9,18,0
    .goto 2548,73.8,25.1,23,0
    .complete -95425,1 >>Colete |cMC_LOOT_Achata-crânio|r (Klunk) |cff9a9a9a(Achata-crânio, de Klunk)|r
step
    .se group
    >>|cffffd100Scoutmaster Vargas|r
    .goto 2548,75.4,34.3
    .complete -95882,1 >>Colete |cMC_LOOT_Olho do Batedor Mestre|r (Scoutmaster Vargas)
step
    >>|cffffd100Os Presa-pálida|r
    >>Desça as colinas para o sul, contornando o lado oeste do acampamento dos batedores da Aliança: toque os Presa-pálida Jovens com o cajado de Na'zok para mandá-los para casa; os Presa-pálida Adultos pelas colinas deixam cair a carne de javali.
    .goto 2548,72.4,39.5
    .complete -95163,1 >>Use |cMC_LOOT_Cajado do Porcariço|r |cff9a9a9a(Cajado do Porcariço, nos Presa-pálida Jovens)|r
    .use 268521
    .goto 2548,70.58,31.48,40,0
    .goto 2548,66.65,27.1,40,0
    .goto 2548,71.81,26.54,15,0
    .complete -95162,1 >>Colete |cMC_LOOT_Naco de Carne de Javali|r |cff9a9a9a(Naco de Carne de Javali, dos Presa-pálida Adultos)|r
step
    >>|cffffd100Na'zok|r
    .goto 2548,70.63,28.13
    .turnin -95163 >>Entregue Drive Them Back - |cMC_FRIENDLY_Na'zok|r
    .goto 2548,70.63,28.13
    .turnin -95162 >>Entregue Paletusk Harvesting - |cMC_FRIENDLY_Na'zok|r
step
    >>|cffffd100Jom-jom's Escape|r
    .goto 2548,73.4,24.7
    .accept 94556 >>Aceite Jom-jom's Escape - |cMC_FRIENDLY_Jom-jom|r |cff9a9a9a(Jom-jom, na caverna)|r
    .req nivel=36
    .goto 2548,64.4,15.6
    .complete -94556 >>Complete Jom-jom's Escape |cff9a9a9a(ajude Jom-jom a chegar a {area:16726=Bolder'ok})|r
step
    >>|cffffd100{area:16726=Bolder'ok}|r
    >>De volta a Clugfist, na colina dele. Jezap Jinglesprocket comanda Bloodmaster's Ring logo abaixo dela.
    .goto 2548,64.42,14.65
    .turnin -94556 >>Entregue Jom-jom's Escape - |cMC_FRIENDLY_Clugfist|r
step
    .se turnedin,95420
    >>|cffffd100Clugfist|r
    .goto 2548,64.42,14.65
    .turnin -95424 >>Entregue Might Makes Right - |cMC_FRIENDLY_Clugfist|r
    .goto 2548,64.42,14.65
    .turnin -95425 >>Entregue Unworthy Champion - |cMC_FRIENDLY_Clugfist|r
    .goto 2548,64.42,14.65
    .accept 95428 >>Aceite Clugfist's Decree - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Clugfist's Decree: para Krom'rosh em {area:16743=Rog'mar}, mais adiante neste Guia)|r
    .req nivel=36;pre=95424;todas=95424+95425
    .goto 2548,64.42,14.65
    .accept 94668 >>Aceite Bloodmaster's Ring - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Bloodmaster's Ring)|r
    .req nivel=36;pre=95424;todas=95424+95425
    .goto 2548,65.6,21.19
    .turnin -94668 >>Entregue Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se onquest,94669
    >>|cffffd100Bloodmaster's Ring: Buzzbeak|r
    >>Cada luta é no ringue abaixo da colina de Clugfist, contra um Elite: Buzzbeak (41), Kronk e Bonegnaw (42), Mog'thar (43), Snufflesnout (44) e Chub'chob (45). Chegue descansado, com vida e mana cheias; se uma luta der errado, Jezap Jinglesprocket a oferece de novo.
    .goto 2548,65.6,21.19
    .turnin -94669 >>Entregue Pay to Play - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .goto 2548,65.7,20.2
    .complete -94670 >>Complete Bloodmaster's Ring |cff9a9a9a(derrote Buzzbeak)|r
    .goto 2548,65.6,21.19
    .turnin -94670 >>Entregue Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94670
    >>|cffffd100Bloodmaster's Ring: Kronk e Bonegnaw|r
    .goto 2548,65.7,20.2
    .complete -94739 >>Complete Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94739 >>Entregue Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .goto 2548,65.7,20.2
    .complete -94962 >>Complete Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94962 >>Entregue Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94962
    .se group
    >>|cffffd100Bloodmaster's Ring: Mog'thar|r
    .goto 2548,65.6,21.19
    .accept 94964 >>Aceite Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .req nivel=36;pre=94962
    .goto 2548,65.7,20.2
    .complete -94964 >>Complete Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94964 >>Entregue Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94964
    .goto 2548,65.6,21.19
    .accept 94733 >>Aceite Our Ogre Friend - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .req nivel=36;pre=94964
    .goto 2548,66.89,17.25
    .turnin -94733 >>Entregue Our Ogre Friend - |cMC_FRIENDLY_Gobam|r
    .goto 2548,66.89,17.25
    .accept 94734 >>Aceite A Boar's Delight - |cMC_FRIENDLY_Gobam|r |cff9a9a9a(A Boar's Delight)|r
    .req nivel=36;pre=94733
    .goto 2548,67.11,21.71
    .accept 95183 >>Aceite Step One: Rock - |cMC_FRIENDLY_Hamur|r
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
    .complete -95183,1 >>Colete |cMC_LOOT_Pedra Boa|r (Rock Pile)
step
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Desça das colinas para sudeste até {area:16727=Powderfuse Port}, o porto dos goblins no litoral. Friz Frazzlespark tem uma banca na ponta oeste das docas, Fimbo Greasemitz cozinha junto à Estalagem e Wharfmaster Whizzbuzz trabalha no píer norte.
    .goto 2548,77,52.83
    .turnin -93976 >>Entregue The Goblin Trader - |cMC_FRIENDLY_Friz Frazzlespark|r
    .goto 2548,77,52.83
    .accept 95288 >>Aceite Smuggler's Paradise - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Smuggler's Paradise)|r
    .req nivel=38;pre=94928+93976
    .goto 2548,78.91,54.15
    .accept 95121 >>Aceite A Taste of the Sea - |cMC_FRIENDLY_Fimbo Greasemitz|r
    .req nivel=36
    .goto 2548,78.5,53.9
    .accept 95254 >>Aceite WANTED: Trapclaw - |cMC_FRIENDLY_WANTED!|r |cff9a9a9a(O cartaz WANTED! perto da estalagem: Trapclaw)|r
    .req nivel=36
    .goto 2548,79.34,52.69
    .accept 95118 >>Aceite Saltwater Savages - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .req nivel=36
    .goto 2548,79.34,52.69
    .accept 95119 >>Aceite Unfriendly Competition - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(Unfriendly Competition)|r
    .req nivel=38
step
    .se onquest,97332
    >>|cffffd100Wharfmaster Whizzbuzz|r
    >>Wharfmaster Whizzbuzz, no píer norte, recebe o Pacote Reprocessado Duas Vezes de Lozgil.
    .goto 2548,79.34,52.69
    .turnin -97332 >>Entregue Twice Misplaced Trust - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
step
    .se group
    >>|cffffd100WANTED: Old Rot-Chum|r
    >>Old Rot-Chum é um elite (nível 42) na costa sul: é recomendado formar um grupo.
    .goto 2548,78.5,53.9
    .accept 95120 >>Aceite WANTED: Old Rot-Chum - |cMC_FRIENDLY_WANTED!|r |cff9a9a9a(O cartaz WANTED! perto da estalagem)|r
    .req nivel=36
step
    >>|cffffd100Os murlocs, a sudoeste|r
    >>Siga a costa para sudoeste a partir do porto: os murlocs de água salgada acampam nas praias. No caminho, um couro pintado está esticado ao lado da trilha: ele inicia Terrors From the Deep para Argo Brinewhistle nas docas.
    .goto 2548,72.22,61.89
    .accept 95260 >>Aceite Terrors From the Deep - |cMC_FRIENDLY_Painted Hide|r
    .goto 2548,72.8,61.2,40,0
    .goto 2548,71.9,62.8,40,0
    .goto 2548,70.6,65.7,40,0
    .goto 2548,70.3,68.3,40,0
    .goto 2548,70.1,72.1,40,0
    .goto 2548,73,71.4,40,0
    .goto 2548,74.1,67.8,40,0
    .goto 2548,74.3,65.9,40,0
    .complete -95121,1 >>Colete |cMC_LOOT_Olho de Murloc de Água Salgada|r (Murloc Warrior, Murloc Tideskimmer, Murloc Oracle)
    .goto 2548,71.8,62.8,40,0
    .goto 2548,70.6,67,40,0
    .goto 2548,70.1,72.1,40,0
    .goto 2548,66.79,74.02,36,0
    .goto 2548,73.8,75.1,40,0
    .goto 2548,74.1,77.4,40,0
    .goto 2548,76.4,72,40,0
    .goto 2548,78,72.8,40,0
    .complete -95118,1 >>Mate |cMC_ENEMY_Murloc Warrior|r
    .goto 2548,72.9,61,40,0
    .goto 2548,71.9,62.9,40,0
    .goto 2548,74.6,62.1,40,0
    .goto 2548,74.14,67.5,40,0
    .goto 2548,76.2,71.9,40,0
    .goto 2548,77.5,73.7,40,0
    .goto 2548,74.1,75.5,40,0
    .goto 2548,74.6,78,40,0
    .complete -95118,2 >>Mate |cMC_ENEMY_Murloc Oracle|r
step
    .se group
    >>|cffffd100Old Rot-Chum|r
    .goto 2548,77.4,72.3
    .complete -95120,1 >>Colete |cMC_LOOT_Arpão Coberto de Podridão|r (Old Rot-Chum)
step
    >>|cffffd100De volta pelo porto|r
    >>Volte para o norte pela costa: entregue os murlocs e o couro nas docas a caminho dos rastejadores.
    .goto 2548,79.34,52.69
    .turnin -95118 >>Entregue Saltwater Savages - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.85,52.43
    .turnin -95260 >>Entregue Terrors From the Deep - |cMC_FRIENDLY_Argo Brinewhistle|r
    .goto 2548,79.85,52.43
    .accept 95261 >>Aceite It Takes Guts - |cMC_FRIENDLY_Argo Brinewhistle|r |cff9a9a9a(It Takes Guts: as entranhas das feras vêm pelo caminho; os cogumelos crescem na serra a oeste dos piratas)|r
    .req nivel=38;pre=95260
step
    #completewith argo
    >>|cffffd100Entranhas de Fera pelo caminho|r
    >>A maioria das feras em {zone:2548=Riverglades} deixa cair Entranhas de Fera para Argo Brinewhistle: os rastejadores da costa neste litoral e os javalis na serra a oeste dos piratas. Cuidado: Old Rot-Chum (Elite, 42) vagueia pela praia e Ghostmaw (Elite, 42) pelo rio: afaste suas feras deles.
    .goto 2548,81.6,51.5,40,0
    .goto 2548,80.69,53.41,31,0
    .goto 2548,81.2,49.1,40,0
    .goto 2548,82.3,47.1,40,0
    .goto 2548,84.2,45.9,40,0
    .goto 2548,84.3,43.5,40,0
    .goto 2548,85,41.4,40,0
    .goto 2548,86.3,43.6,40,0
    .complete -95261,1 >>Colete |cMC_LOOT_Entranhas de Fera|r (Shore Crawler, Young Paletusk, Urubu das Altas Planícies)
step
    >>|cffffd100Os rastejadores e Trapclaw|r
    >>Ao norte pela praia a partir das docas: os rastejadores deixam cair a carne para Fimbo Greasemitz, e as entranhas deles contam para Argo Brinewhistle. Trapclaw, um caranguejo grande, anda pelas pedras a leste das docas. Gul'gash, um Raro Elite de nível 49, percorre esta costa das docas até o acampamento dos piratas: se o vir, mantenha distância.
    .goto 2548,81.6,51.5,40,0
    .goto 2548,81.2,49.1,40,0
    .goto 2548,82.3,47.1,40,0
    .goto 2548,84.2,45.9,40,0
    .goto 2548,84.3,43.5,40,0
    .goto 2548,85,41.4,40,0
    .goto 2548,86.3,43.6,40,0
    .goto 2548,87.6,44.8,40,0
    .complete -95121,2 >>Colete |cMC_LOOT_Carne de Aretisco|r (Shore Crawler, Sand Crawler)
    .goto 2548,81.6,54.9,40,0
    .goto 2548,82.1,52.3,40,0
    .goto 2548,83.3,55.2,40,0
    .goto 2548,80,56.1,40,0
    .goto 2548,79.4,52.9,40,0
    .goto 2548,84.4,53,36,0
    .goto 2548,80.6,50.1,40,0
    .goto 2548,83.9,50.6,40,0
    .complete -95254,1 >>Colete |cMC_LOOT_Pinça de Garradilha|r (Trapclaw)
step
    >>|cffffd100Os piratas do Mar Leste|r
    >>Siga a costa para nordeste até o acampamento dos piratas nos penhascos. Os bucaneiros e mosqueteiros carregam as mercadorias contrabandeadas. Gul'gash também anda pelo acampamento: fique de olho nele.
    .goto 2548,82,45.1,40,0
    .goto 2548,84,45.4,40,0
    .goto 2548,85.5,40.4,40,0
    .goto 2548,87,38,40,0
    .goto 2548,87.7,40.7,40,0
    .goto 2548,90,39.9,40,0
    .goto 2548,88.3,35.3,40,0
    .goto 2548,88.1,32.2,40,0
    .complete -95119,1 >>Mate |cMC_ENEMY_Eastsea Buccaneer|r
    .goto 2548,83.5,43.7,40,0
    .goto 2548,83.4,41.2,40,0
    .goto 2548,85.4,42.3,40,0
    .goto 2548,85.2,39.1,40,0
    .goto 2548,87.1,38.6,40,0
    .goto 2548,88.1,41.1,40,0
    .goto 2548,88.8,43.3,40,0
    .goto 2548,90.2,40.2,40,0
    .complete -95119,2 >>Mate |cMC_ENEMY_Eastsea Musketeer|r
    .goto 2548,83.5,43.5,40,0
    .goto 2548,83.1,41,40,0
    .goto 2548,85.3,41.6,40,0
    .goto 2548,85.3,39.2,40,0
    .goto 2548,85.6,36.8,40,0
    .goto 2548,85.8,34,40,0
    .goto 2548,88.2,34.3,40,0
    .goto 2548,87.9,36.7,40,0
    .complete -95288,1 >>Colete |cMC_LOOT_Produtos Contrabandeados|r (Eastsea Musketeer, Eastsea Buccaneer)
step
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>De volta ao porto, do píer norte para oeste pelas docas.
    .goto 2548,79.34,52.69
    .turnin -95119 >>Entregue Unfriendly Competition - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .accept 95122 >>Aceite Unchecked Expansion - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(Unchecked Expansion)|r
    .req nivel=38;pre=95119
    .goto 2548,79.34,52.69
    .accept 95123 >>Aceite A Blast Ye Scurvy Dogs! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(A Blast Ye Scurvy Dogs!)|r
    .req nivel=38;pre=95119
    .goto 2548,78.91,54.15
    .turnin -95254 >>Entregue WANTED: Trapclaw - |cMC_FRIENDLY_Fimbo Greasemitz|r
    .goto 2548,78.91,54.15
    .turnin -95121 >>Entregue A Taste of the Sea - |cMC_FRIENDLY_Fimbo Greasemitz|r
    .goto 2548,77,52.83
    .turnin -95288 >>Entregue Smuggler's Paradise - |cMC_FRIENDLY_Friz Frazzlespark|r
    .goto 2548,77,52.83
    .accept 95293 >>Aceite Smuggler's Special - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Smuggler's Special: para Captain Bentcoin no acampamento dos piratas)|r
    .req nivel=38;pre=95288
step
    .se onquest,95120
    .se complete,95120
    >>|cffffd100Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .turnin -95120 >>Entregue WANTED: Old Rot-Chum - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
step
    >>|cffffd100A segunda onda dos piratas|r
    >>Ao norte pela costa a partir do porto: os saqueadores e bombardeiros do Mar Leste se entrincheiraram nas encostas a oeste do acampamento dos bucaneiros, entre seus barris de pólvora. Fique de olho em Gul'gash nestes penhascos. Cuidado: os Saqueadores do Mar Leste são de nível 44-45, um ou dois níveis acima de você aqui: puxe-os um de cada vez da beira das encostas e fique longe do acampamento atrás deles.
    .goto 2548,78.7,40.6,40,0
    .goto 2548,78.5,37.6,40,0
    .goto 2548,80.2,37,40,0
    .goto 2548,78.9,34.5,40,0
    .goto 2548,80.3,32.4,40,0
    .goto 2548,78.6,31.3,40,0
    .goto 2548,77.5,29,40,0
    .goto 2548,81.1,26.5,40,0
    .complete -95122,1 >>Mate |cMC_ENEMY_Eastsea Raider|r
    .goto 2548,79.1,33.8
    .complete -95122,2 >>Mate |cMC_ENEMY_Eastsea Bombardier|r
    .goto 2548,77.6,33.7,8,0
    .goto 2548,77.7,31.7,8,0
    .goto 2548,78.2,34.7,8,0
    .goto 2548,78.2,37.3,8,0
    .goto 2548,78.6,31.8,8,0
    .goto 2548,78.6,35.9,8,0
    .goto 2548,79.2,31.9,8,0
    .goto 2548,79.5,30.9,8,0
    .complete -95123,1 >>Colete |cMC_LOOT_Barril de Pólvora dos Mares do Leste|r (Eastsea Powder Keg)
step
    .se onquest,94734
    .goto 2548,78.5,37.1,8,0
    .goto 2548,78.7,38.2,8,0
    .goto 2548,78.8,30.9,8,0
    .goto 2548,79.2,37.5,8,0
    .goto 2548,79.3,36.9,8,0
    .complete -94734,1 >>Colete |cMC_LOOT_Baga-doce|r (Sweetberry)
step
    >>|cffffd100Captain Bentcoin|r
    >>Para o leste pelos penhascos até o fim do acampamento dos piratas: Captain Bentcoin espera junto à água, com Captain Haynes ao lado dele.
    .goto 2548,91.2,39.7
    .turnin -95293 >>Entregue Smuggler's Special - |cMC_FRIENDLY_Captain Bentcoin|r
    .goto 2548,91.2,39.8
    .accept 95294 >>Aceite Smuggler's Bargain - |cMC_FRIENDLY_Captain Haynes|r
    .req nivel=38;pre=95293
step
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>De volta ao porto.
    .goto 2548,79.34,52.69
    .turnin -95122 >>Entregue Unchecked Expansion - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .turnin -95123 >>Entregue A Blast Ye Scurvy Dogs! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .accept 95165 >>Aceite See Ya, Scallywags! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(See Ya, Scallywags!)|r
    .req nivel=38;pre=95123
    .goto 2548,79.34,52.69
    .accept 95124 >>Aceite Admiral Lamora - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(Admiral Lamora)|r
    .req nivel=38;pre=95123
    .goto 2548,77,52.83
    .turnin -95294 >>Entregue Smuggler's Bargain - |cMC_FRIENDLY_Friz Frazzlespark|r
    .goto 2548,77,52.83
    .accept 95296 >>Aceite Shipping and Handling - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Friz Frazzlespark: Shipping and Handling, para Wharfmaster Steamfizzle em {area:977=Steamwheedle Port}, no Guia de {zone:1444=Feralas} e {zone:1446=Tanaris})|r
    .req nivel=36;pre=95294
step
    >>|cffffd100Os navios dos piratas|r
    .goto 2548,90.9,39.5
    .complete -95165,3 >>Use |cMC_LOOT_Carga Explosiva Remota|r |cff9a9a9a(a bordo, na seta)|r
    .use 268505
    .goto 2548,90.6,30
    .complete -95124,1 >>Mate |cMC_ENEMY_Admiral Lamora|r
    .goto 2548,90.5,29.4
    .complete -95124,2 >>Colete |cMC_LOOT_Saque de Lamora|r (Lamora's Loot)
    .goto 2548,90.6,29.6
    .complete -95165,2 >>Use |cMC_LOOT_Carga Explosiva Remota|r |cff9a9a9a(a bordo, na seta)|r
    .use 268505
    .goto 2548,88.3,25.8
    .complete -95165,1 >>Use |cMC_LOOT_Carga Explosiva Remota|r |cff9a9a9a(a bordo, na seta)|r
    .use 268505
step
    >>|cffffd100Cogumelos Carne-podre|r
    >>Do navio do norte, siga para oeste e suba a serra: os Cogumelos Carne-podre crescem entre as pedras, perto do acampamento dos ogros do Crepúsculo. Os Presapálidas Maduros na serra também deixam cair entranhas.
    .goto 2548,73.3,24.7,8,0
    .goto 2548,74,24.5,8,0
    .goto 2548,74,25.4,8,0
    .goto 2548,74.5,27.2,8,0
    .goto 2548,74.7,25.6,8,0
    .goto 2548,75.1,25.1,8,0
    .goto 2548,75.4,27.3,8,0
    .goto 2548,75.6,26,8,0
    .complete -95261,2 >>Colete |cMC_LOOT_Cogumelo Carne-podre|r (Rotflesh Mushroom)
step
    .se !has,268632,15
    >>|cffffd100Termine as Entranhas de Fera|r
    >>Volte para sudeste rumo ao porto: os rastejadores da costa na praia ao norte das docas são as entranhas mais rápidas. Gul'gash também desce até esta praia.
    .goto 2548,81.2,49.1,40,0
    .goto 2548,81.6,51.5,40,0
    .goto 2548,80.69,53.41,31,0
    .goto 2548,82.3,47.1,40,0
    .goto 2548,83.9,49.2,40,0
    .goto 2548,82.7,43.2,40,0
    .goto 2548,84.2,45.9,40,0
    .goto 2548,84.3,43.5,40,0
    .complete -95261,1 >>Colete |cMC_LOOT_Entranhas de Fera|r (Shore Crawler, Mature Paletusk, Plains Prowler)
step
    #label argo
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Desça até o porto.
    .goto 2548,79.34,52.69
    .turnin -95165 >>Entregue See Ya, Scallywags! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .turnin -95124 >>Entregue Admiral Lamora - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.85,52.43
    .turnin -95261 >>Entregue It Takes Guts - |cMC_FRIENDLY_Argo Brinewhistle|r
step
    .se onquest,95267
    >>|cffffd100The Monster Surfaces|r
    >>Monstrous Threshadon sobe quando você o chama: clique com o botão direito na coisa que boia na água onde a seta indica, no raso a sudoeste do porto, e ele emerge ali. Old Rot-Chum, um elite, anda pela margem perto: dê espaço a ele.
    .goto 2548,74.4,72.4
    .complete -95267,1 >>Colete |cMC_LOOT_Cabeça do Monstro Marinho|r (Monstrous Threshadon) |cff9a9a9a(Cabeça do Monstro Marinho, onde o Threshadon emerge quando você o chama)|r
step
    .se onquest,95267
    >>|cffffd100Argo Brinewhistle|r
    .goto 2548,79.85,52.43
    .turnin -95267 >>Entregue The Monster Surfaces - |cMC_FRIENDLY_Argo Brinewhistle|r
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
    .complete -94734,2 >>Colete |cMC_LOOT_Erva-do-rio|r (Riverweed)
step
    .se onquest,95183
    >>|cffffd100{area:16726=Bolder'ok}|r
    .goto 2548,67.11,21.71
    .turnin -95183 >>Entregue Step One: Rock - |cMC_FRIENDLY_Hamur|r
step
    .se onquest,94734
    >>|cffffd100Gobam|r
    .goto 2548,66.89,17.25
    .turnin -94734 >>Entregue A Boar's Delight - |cMC_FRIENDLY_Gobam|r
    .goto 2548,66.89,17.25
    .accept 94737 >>Aceite A Treat for a Friend - |cMC_FRIENDLY_Gobam|r |cff9a9a9a(A Treat for a Friend)|r
    .req nivel=36;pre=94734
    .goto 2548,65.6,21.19
    .turnin -94737 >>Entregue A Treat for a Friend - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94737
    .se group
    .goto 2548,65.6,21.19
    .accept 94965 >>Aceite Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r |cff9a9a9a(Fuçafocinho (44))|r
    .req nivel=36;todas=94737+94734
    .goto 2548,65.7,20.2
    .complete -94965 >>Complete Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94965 >>Entregue Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94965
    .se group
    .goto 2548,65.6,21.19
    .accept 95063 >>Aceite Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .req nivel=36;todas=94965+94734+94737
    .goto 2548,65.7,20.2
    .complete -95063 >>Complete Bloodmaster's Ring
    .goto 2548,64.42,14.65
    .turnin -95063 >>Entregue Bloodmaster's Ring - |cMC_FRIENDLY_Clugfist|r
step
    .se onquest,95428
    >>|cffffd100{area:16743=Rog'mar}|r
    .goto 2548,59.28,45.64
    .turnin -95428 >>Entregue Clugfist's Decree - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .accept 94744 >>Aceite The Wayward Warrior - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(The Wayward Warrior: para Da'grosh, a oeste de {area:16723=Sunnyglade})|r
    .req nivel=38;pre=95428
step
    .se onquest,95882
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -95882 >>Entregue WANTED: Scoutmaster Vargas - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se !onquest,94744
    .se !turnedin,94744
    .se taxi,21
    >>|cffffd100Voe para {area:340=Kargath}|r
    .fly Kargath,340 >>Voe para {area:340=Kargath}
step
    .se onquest,94744
    >>|cffffd100Da'grosh|r
    >>Para oeste a partir de {area:16743=Rog'mar}, passando por {area:16723=Sunnyglade} e subindo o vale rumo a {area:16685=Twilight's Shroud}: Da'grosh, o guerreiro desgarrado de Krom'rosh, mantém um acampamento nas colinas abaixo da fortaleza do culto do Crepúsculo.
    .goto 2548,33.4,38
    .turnin -94744 >>Entregue The Wayward Warrior - |cMC_FRIENDLY_Da'grosh|r
    .goto 2548,33.4,38
    .accept 95431 >>Aceite Rumblings of Discontent - |cMC_FRIENDLY_Da'grosh|r |cff9a9a9a(Rumblings of Discontent)|r
    .req nivel=38;pre=94744
    .goto 2548,33.4,38
    .accept 94745 >>Aceite Carving a Path - |cMC_FRIENDLY_Da'grosh|r |cff9a9a9a(Carving a Path)|r
    .req nivel=38;pre=94744
    .goto 2548,33.4,38
    .accept 94748 >>Aceite Break Their Chains - |cMC_FRIENDLY_Da'grosh|r |cff9a9a9a(Break Their Chains)|r
    .req nivel=38;pre=94744
step
    .se onquest,95431
    >>|cffffd100Crag'rog|r
    >>Crag'rog, um ogro de {area:16726=Bolder'ok}, se esconde na caverna a oeste do acampamento de Da'grosh.
    .goto 2548,27.29,36.97
    .turnin -95431 >>Entregue Rumblings of Discontent - |cMC_FRIENDLY_Crag'rog|r
    .goto 2548,27.29,36.97
    .accept 95432 >>Aceite Rise Up! - |cMC_FRIENDLY_Crag'rog|r |cff9a9a9a(Rise Up!)|r
    .req nivel=36;pre=95431
step
    .se onquest,94745+94748
    >>|cffffd100Os acampamentos do Crepúsculo|r
    .goto 2548,28,36.7,40,0
    .goto 2548,29.1,39.8,40,0
    .goto 2548,29.9,36,40,0
    .goto 2548,26.7,40.6,40,0
    .goto 2548,31.2,39.1,40,0
    .goto 2548,29.9,42.2,40,0
    .goto 2548,31.72,43.1,23,0
    .goto 2548,29.9,45.3,40,0
    .complete -94745,1 >>Mate |cMC_ENEMY_Twilight Fanatic|r
    .goto 2548,28.5,37.1,40,0
    .goto 2548,28.6,39.9,40,0
    .goto 2548,30.1,35.5,40,0
    .goto 2548,26.7,41.1,40,0
    .goto 2548,30.7,38.8,40,0
    .goto 2548,30.5,41.4,40,0
    .goto 2548,31.99,45.85,15,0
    .complete -94745,2 >>Mate |cMC_ENEMY_Twilight Corrupter|r
    .goto 2548,28.6,36.4,40,0
    .goto 2548,28.5,39.3,40,0
    .goto 2548,29.7,41.4,40,0
    .goto 2548,32.1,42.07,15,0
    .goto 2548,34,40.1,40,0
    .goto 2548,34.5,43.9,40,0
    .goto 2548,37.9,46.1,40,0
    .goto 2548,31.6,49.6,40,0
    .complete -94745,3 >>Mate |cMC_ENEMY_Twilight Champion|r
    .goto 2548,29.4,40.5
    .complete -94748 >>Complete Break Their Chains |cff9a9a9a(liberte cinco Batedores Rog'mar cativos)|r
step
    .se onquest,95432
    >>|cffffd100A mina dos ogros|r
    >>Ao norte dos acampamentos, o culto faz ogros mineiros trabalharem numa mina: convença cinco deles a se rebelar contra seus mestres. Cuidado: Executores do Crepúsculo (elites, nível 45) passam pela entrada da mina no caminho pelos acampamentos. Espere um passar antes de entrar.
    .goto 2548,26.9,34.9
    .complete -95432 >>Complete Rise Up! |cff9a9a9a(recrute cinco Ogros Mineiros)|r
step
    .se onquest,95432
    >>|cffffd100Crag'rog|r
    .goto 2548,27.29,36.97
    .turnin -95432 >>Entregue Rise Up! - |cMC_FRIENDLY_Crag'rog|r
step
    .se onquest,94745+94748
    >>|cffffd100Da'grosh|r
    .goto 2548,33.4,38
    .turnin -94745 >>Entregue Carving a Path - |cMC_FRIENDLY_Da'grosh|r
    .goto 2548,33.4,38
    .turnin -94748 >>Entregue Break Their Chains - |cMC_FRIENDLY_Da'grosh|r
step
    .se group
    .se turnedin,94745
    >>|cffffd100Bring Me His Head|r
    >>Overlord Kilgar é um elite (nível 46) na fortaleza no alto do vale, cercado pelos Executores: recomenda-se formar um grupo.
    .goto 2548,33.4,38
    .accept 94768 >>Aceite Bring Me His Head - |cMC_FRIENDLY_Da'grosh|r
    .req nivel=38;todas=94745+94748
    .goto 2548,26.1,43.9
    .complete -94768,1 >>Colete |cMC_LOOT_Cabeça de Kilgar|r (Overlord Kilgar)
    .goto 2548,33.4,38
    .turnin -94768 >>Entregue Bring Me His Head - |cMC_FRIENDLY_Da'grosh|r
step
    .se !zone,3
    >>|cffffd100{area:16685=Twilight's Shroud}|r
    .goto 2548,32,29.9,20
step
    >>|cffffd100{area:340=Kargath}|r
    >>Atravesse {area:3=Badlands} até {area:340=Kargath}, a fortaleza da Horda construída nos penhascos na borda oeste da Zona: o Mestre de voo fica ao pé da fortaleza.
    .goto 1418,4,44.73
    .fp Kargath,21 >>Aprenda a rota de voo: {area:340=Kargath}
]===])

MagraoRegisterGuide("pt", [===[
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
    >>|cffffd100Voe para Grom'gol|r
    >>Vindo de {zone:2548=Riverglades}: o mestre de voo de {area:340=Kargath} fica ao pé da fortaleza.
    .fly Grom'gol, >>Voe para Grom'gol
step
    .se zone,8
    .pular feralas,!onquest,209+348+573+576+587+604+609+617+621+624+728+1137+1183+1426+1430+2872+95033+95296
    >>|cffffd100Voe para Grom'gol|r
    .fly Grom'gol, >>Voe para Grom'gol
step
    .pular feralas,!onquest,209+348+573+576+587+604+609+617+621+624+728+1137+1183+1426+1430+2872+95033+95296
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,32.15,27.54
    .accept 586 >>Aceite Falando com Gan'zulah - |cMC_FRIENDLY_Caldeirão Borbulhante|r |cff9a9a9a(Caldeirão Borbulhante: Falando com Gan'zulah)|r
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
    .complete -209,1 >>Colete |cMC_LOOT_Presa Rachacrânio|r
    .goto 1434,45.56,38.64,40,0
    .goto 1434,47.01,39.95,40,0
    .complete -598,1 >>Colete |cMC_LOOT_Colar de Osso Partido|r
step
    >>|cffffd100Ruínas de Zul'Mamwe|r
    >>Siga para o leste até as ruínas Rachacrânio a leste da mina da Empreendimentos S.A. Os caçadores de cabeças, berserkers e caçadores andam pelas ruínas. Ana'thek, o Cruel (45) carrega a Armadura Quebrada para Falando com Gan'zulah: ele anda pelas ruínas a sudoeste com dois guardas e às vezes fica numa caverna pequena ali. Puxe os guardas primeiro.
    .goto 1434,45.2,40,40,0
    .goto 1434,45.7,43.3,40,0
    .complete -586,1 >>Mate |cMC_ENEMY_Caçador Rachacrânio|r |cff9a9a9a(Caçador Rachacrânio anda por aqui: procure dentro do círculo no mapa)|r
    .goto 1434,47.8,43,30,0
    .goto 1434,46.1,44.7,15,0
    .goto 1434,43.6,45.6,15,0
    .complete -586,2 >>Mate |cMC_ENEMY_Caçador de Cabeças Rachacrânio|r
    .goto 1434,47.9,43.7,32,0
    .goto 1434,47,44.5,32,0
    .goto 1434,44.42,44.72,29,0
    .complete -586,3 >>Mate |cMC_ENEMY_Berserker Rachacrânio|r
    .goto 1434,44.3,45
    .complete -586,4 >>Colete |cMC_LOOT_Armadura Quebrada de Ana'thek|r (Ana'thek, o Cruel)
step
    #label cauldron
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    >>Volte para o oeste até Grom'gol.
    .goto 1434,32.15,27.54
    .turnin -586 >>Entregue Falando com Gan'zulah - |cMC_FRIENDLY_Caldeirão Borbulhante|r
    .goto 1434,32.15,27.54
    .accept 588 >>Aceite O destino de Yennikan - |cMC_FRIENDLY_Caldeirão Borbulhante|r |cff9a9a9a(Caldeirão Borbulhante de novo: o destino de Yennikan)|r
    .req nivel=30;todas=585+586
    .goto 1434,32.18,27.72
    .turnin -588 >>Entregue O destino de Yennikan - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .accept 589 >>Aceite Os cristais cantantes - |cMC_FRIENDLY_Kin'weelay|r |cff9a9a9a(Kin'weelay: os basiliscos tomam sol ao lado da estrada ao sul, no caminho para {area:35=Booty Bay})|r
    .req nivel=30;pre=588
step
    .se complete,598
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -598 >>Entregue Colar de Osso Partido - |cMC_FRIENDLY_Kin'weelay|r
step
    >>|cffffd100Basiliscos Ferroqueixo|r
    >>Siga para o sul pela estrada rumo a {area:35=Booty Bay}; os basiliscos tomam sol nas pedras a leste dela, no meio da selva. Os fragmentos caem com frequência.
    .goto 1434,43.4,46.3,40,0
    .goto 1434,42.4,47.6,40,0
    .goto 1434,43.8,48.4,38,0
    .goto 1434,42.7,49,32,0
    .complete -589,1 >>Colete |cMC_LOOT_Estilhaço Azul Pulsante|r (Basilisco Ferroqueixo) |cff9a9a9a(Debaixo da terra)|r
step
    >>|cffffd100Fantasmas piratas e acampamentos de Zanzil|r
    .goto 1434,40,58.24
    .complete -609,3 >>Colete |cMC_LOOT_Anel Enorme do Chucky|r (Chucky "Sem-Jeito")
    .goto 1434,35.26,51.27
    .complete -609,1 >>Colete |cMC_LOOT_Pé-de-clava do Maury|r (Maury Wilkins, o Manco)
    .goto 1434,34.92,51.84
    .complete -609,2 >>Colete |cMC_LOOT_Luneta Dourada de Janjão|r (Janjão, o Corvo)
    .goto 1434,34.73,51.59,40,0
    .goto 1434,38.8,57.1,40,0
    .goto 1434,39.2,58.7,40,0
    .goto 1434,40.2,57.9,40,0
    .goto 1434,40.5,59.1,40,0
    .goto 1434,41.54,56.94,27,0
    .complete -621,1 >>Colete |cMC_LOOT_Preparado de Zanzil|r (Janjão, o Corvo, Mandingueiro Zanzil, Naga Zanzil)
step
    .se onquest,348
    .se group
    >>|cffffd100Mandingueiro Unbagwa|r
    >>Para o oeste, no Vale da Névoa: Mandingueiro Unbagwa fica entre os gorilas. Qualquer gorila pode deixar cair uma presa: entregue dez a ele e fique por perto; ele invoca três ondas de gorilas, depois Mokk, o Selvagem. Cuidado: as três ondas de gorilas vêm uma após a outra com pouco descanso, depois Mokk, o Selvagem. Comece com vida e mana cheias e fique perto de Unbagwa. Algumas classes acham difícil sozinhas: com um amigo fica fácil.
    .goto 1434,32.4,58.6,40,0
    .goto 1434,33.7,63.3,40,0
    .goto 1434,31.6,67,40,0
    .goto 1434,37.8,61.3,40,0
    .goto 1434,41.2,77.7,40,0
    .goto 1434,39.4,86.3,40,0
    .goto 1434,44.9,36.9,40,0
    .goto 1434,47.9,37.6,40,0
    .collect 2799,10 >>Colete |cMC_LOOT_Presa de Gorila|r (10)
    .goto 1434,35.19,60.47
    .turnin -349 >>Entregue Febre da Selva do Espinhaço - |cMC_FRIENDLY_Mandingueiro Unbagwa|r
    .goto 1434,35.05,60.88
    .complete -348,1 >>Colete |cMC_LOOT_Coração de Mokk|r (Mokk, o Selvagem)
step
    .se level,>=,43
    .se onquest,573+617
    >>|cffffd100{area:1577=The Cape of Stranglethorn}: vá matando estes pelo caminho|r
    .goto 1434,27.9,62,18,0
    .goto 1434,26.8,60.5,40,0
    .goto 1434,28,64,38,0
    .goto 1434,26.6,63,40,0
    .goto 1434,25.1,61.1,38,0
    .goto 1434,25.3,59.3,35,0
    .goto 1434,24.5,63.4,40,0
    .complete -617,1 >>Colete |cMC_LOOT_Junco de Akiris|r (Explorador Naga)
    .goto 1434,27.9,62,18,0
    .goto 1434,26.8,60.5,40,0
    .goto 1434,28,64,38,0
    .goto 1434,26.6,63,40,0
    .goto 1434,25.1,61.1,38,0
    .goto 1434,25.3,59.3,35,0
    .goto 1434,24.5,63.4,40,0
    .complete -573,1 >>Mate |cMC_ENEMY_Explorador Naga|r
    .goto 1434,28.9,61.96
    .complete -573,2 >>Colete |cMC_LOOT_Água da Fonte Abençoada|r (A Fonte Sagrada)
step
    .se level,>=,42
    .se onquest,604+576+587
    >>|cffffd100{area:43=Wild Shore}|r
    .goto 1434,32.98,77.25,28,0
    .goto 1434,31.95,79.47,25,0
    .goto 1434,30.96,81.07,25,0
    .goto 1434,28.23,82.4,26,0
    .goto 1434,26.67,82.84,26,0
    .complete -604,1 >>Mate |cMC_ENEMY_Espadachim da Vela Sangrenta|r
    .goto 1434,32.98,77.25,28,0
    .goto 1434,31.95,79.47,25,0
    .goto 1434,30.96,81.07,25,0
    .goto 1434,28.23,82.4,26,0
    .goto 1434,26.67,82.84,26,0
    .complete -576,1 >>Colete |cMC_LOOT_Olho do Dizzy|r
    .goto 1434,32.98,77.25,28,0
    .goto 1434,31.95,79.47,25,0
    .goto 1434,30.96,81.07,25,0
    .goto 1434,28.23,82.4,26,0
    .goto 1434,26.67,82.84,26,0
    .complete -587,1 >>Colete |cMC_LOOT_Rapé|r
step
    .se level,>=,42
    .se onquest,604
    .goto 1434,29.51,80.84,22,0
    .goto 1434,27.7,83,22,0
    .goto 1434,27.11,82.77,26,0
    .goto 1434,26.96,82.5,22,0
    .complete -604,2 >>Colete |cMC_LOOT_Cartas de Navegação da Vela Sangrenta|r (Cartas de Navegação dos Vela Sangrenta)
    .goto 1434,29.51,80.84,22,0
    .goto 1434,27.7,83,22,0
    .goto 1434,27.11,82.77,26,0
    .goto 1434,26.96,82.5,22,0
    .complete -604,3 >>Colete |cMC_LOOT_Ordens da Vela Sangrenta|r (Ordens da Vela Sangrenta)
step
    .se complete,576
    >>|cffffd100Dizzy Caolho|r
    .goto 1434,28.52,75.87
    .turnin -576 >>Entregue Fique de olho - |cMC_FRIENDLY_Dizzy Caolho|r
step
    .se complete,617
    >>|cffffd100Corsário Bloads|r
    .goto 1434,27.37,76.96
    .turnin -617 >>Entregue Akiris aos montes - |cMC_FRIENDLY_Corsário Bloads|r
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Em {area:35=Booty Bay}: Corsário Bloads nas docas, Cranque Mirrabolha dentro da estalagem, MacKinley, Kebok e Krazek no andar de cima.
    .goto 1434,27.05,77.15
    .turnin -621 >>Entregue O segredo de Zanzil - |cMC_FRIENDLY_Cranque Mirrabolha|r
    .goto 1434,27.71,77.1
    .turnin -609 >>Entregue Vodu devido - |cMC_FRIENDLY_MacKinley "Lobo do Mar"|r
step
    .se complete,348
    >>|cffffd100Fino Algazarro|r
    .goto 1434,27.62,76.71
    .turnin -348 >>Entregue Febre da Selva do Espinhaço - |cMC_FRIENDLY_Fino Algazarro|r
step
    .se !onquest,348
    .se !turnedin,348
    .pular feralas,!onquest,209+348+573+576+587+604+609+617+621+624+728+1137+1183+1426+1430+2872+95033+95296
    >>Abaixo do 40 na sua primeira visita a {area:35=Booty Bay}? Aldo Isque, na estalagem, e MacKinley "Lobo do Mar", no último andar, já têm missões para você.
    .goto 1434,27.07,77.36
    .accept 580 >>Aceite O grogue perdido do Aldo Isque - |cMC_FRIENDLY_Aldo Isque|r |cff9a9a9a(Aldo Isque, na estalagem: as garrafas dele dão na costa de {zone:1425=Hinterlands}, por volta do nível 48)|r
    .req nivel=40
    .goto 1434,27.71,77.1
    .accept 2872 >>Aceite A dívida de Esmirno - |cMC_FRIENDLY_MacKinley "Lobo do Mar"|r
    .req nivel=40;fechada=2873
step
    .se !onquest,348
    .se !turnedin,348
    .se group
    >>|cffffd100Fino Algazarro|r
    >>Missão de grupo: Febre da Selva do Espinhaço termina com Mandingueiro Unbagwa no Vale da Névoa. Entregue a ele dez presas de gorila e ele chama três ondas de gorilas (41-42), uma depois da outra, e depois Mokk, o Selvagem (44). Nas gravações dos jogadores, 12 das 27 pessoas que a começaram morreram lá. Pegue se tiver um ou dois amigos junto.
    .goto 1434,27.62,76.71
    .accept 348 >>Aceite Febre da Selva do Espinhaço - |cMC_FRIENDLY_Fino Algazarro|r |cff9a9a9a(Fino Algazarro, ao lado da estalagem: Febre da Selva do Espinhaço)|r
    .req nivel=40
step
    .se onquest,348
    .se group
    .se !complete,348
    >>|cffffd100Mandingueiro Unbagwa|r
    .goto 1434,31.6,67,40,0
    .goto 1434,33.7,63.3,40,0
    .goto 1434,32.4,58.6,40,0
    .goto 1434,37.8,61.3,40,0
    .goto 1434,41.2,77.7,40,0
    .goto 1434,39.4,86.3,40,0
    .goto 1434,44.9,36.9,40,0
    .goto 1434,47.9,37.6,40,0
    .collect 2799,10 >>Colete |cMC_LOOT_Presa de Gorila|r (10)
    .goto 1434,35.19,60.47
    .turnin -349 >>Entregue Febre da Selva do Espinhaço - |cMC_FRIENDLY_Mandingueiro Unbagwa|r
    .goto 1434,35.05,60.88
    .complete -348,1 >>Colete |cMC_LOOT_Coração de Mokk|r (Mokk, o Selvagem)
step
    .se complete,348
    >>|cffffd100Fino Algazarro|r
    .goto 1434,27.62,76.71
    .turnin -348 >>Entregue Febre da Selva do Espinhaço - |cMC_FRIENDLY_Fino Algazarro|r
step
    .se complete,209
    >>|cffffd100Kebok|r
    .goto 1434,26.96,77.23
    .turnin -209 >>Entregue Presas Rachacrânio - |cMC_FRIENDLY_Kebok|r
step
    >>|cffffd100Krazek|r
    .goto 1434,26.93,77.2
    .accept 2864 >>Aceite Tran'rek - |cMC_FRIENDLY_Krazek|r |cff9a9a9a(Krazek, no andar de cima: para Tran'rek em {area:976=Gadgetzan}, mais adiante neste Guia)|r
    .req nivel=40;fechada=2865
step
    .se complete,587
    >>|cffffd100Dígui|r
    .goto 1434,26.93,77.34
    .turnin -587 >>Entregue Levaram o rapé - |cMC_FRIENDLY_Dígui|r
step
    .se complete,604
    >>|cffffd100Mestre de Frota Chifre do Mar|r
    .goto 1434,27.1,76.89
    .turnin -604 >>Entregue Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Mestre de Frota Chifre do Mar|r
step
    .se level,>=,42
    .se onquest,604+576+587
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -604,1 >>Mate |cMC_ENEMY_Espadachim da Vela Sangrenta|r
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -604,2 >>Colete |cMC_LOOT_Cartas de Navegação da Vela Sangrenta|r (Cartas de Navegação dos Vela Sangrenta)
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -604,3 >>Colete |cMC_LOOT_Ordens da Vela Sangrenta|r (Ordens da Vela Sangrenta)
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -576,1 >>Colete |cMC_LOOT_Olho do Dizzy|r
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -587,1 >>Colete |cMC_LOOT_Rapé|r
step
    .se complete,576
    >>|cffffd100Dizzy Caolho|r
    .goto 1434,28.52,75.87
    .turnin -576 >>Entregue Fique de olho - |cMC_FRIENDLY_Dizzy Caolho|r
step
    .se complete,587
    >>|cffffd100Dígui|r
    .goto 1434,26.93,77.34
    .turnin -587 >>Entregue Levaram o rapé - |cMC_FRIENDLY_Dígui|r
step
    .se complete,604
    >>|cffffd100Mestre de Frota Chifre do Mar|r
    .goto 1434,27.1,76.89
    .turnin -604 >>Entregue Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Mestre de Frota Chifre do Mar|r
step
    >>|cffffd100Voe para Grom'gol|r
    .fly Grom'gol, >>Voe para Grom'gol
step
    .se complete,589
    .se complete,573
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,32.18,27.72
    .turnin -589 >>Entregue Os cristais cantantes - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.08,29.15
    .turnin -573 >>Entregue O encantamento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
step
    .se complete,589
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -589 >>Entregue Os cristais cantantes - |cMC_FRIENDLY_Kin'weelay|r
step
    .se complete,573
    >>|cffffd100Clarividente Mok'thardin|r
    .goto 1434,32.08,29.15
    .turnin -573 >>Entregue O encantamento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
step
    .se taxi,56
    >>|cffffd100Voe para {area:75=Stonard}|r
    .fly Stonard,75 >>Voe para {area:75=Stonard}
step
    .se !taxi,56
    >>|cffffd100Para {area:75=Stonard}|r
    .goto 1435,45.99,54.74
    .fp Stonard,56 >>Aprenda a rota de voo: {area:75=Stonard} - |cMC_FRIENDLY_Khebra|r
step
    >>|cffffd100{area:75=Stonard}|r
    .goto 1435,44.82,56.89
    .accept 698 >>Aceite Falta de suprimentos - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, lá dentro)|r
    .req nivel=35
    .goto 1435,44.82,56.89
    .accept 1430 >>Aceite Carne fresca - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, lá dentro)|r
    .req nivel=35
    .goto 1435,47.82,54.85
    .accept 1424 >>Aceite Poço de Lágrimas - |cMC_FRIENDLY_Vil'zerul|r |cff9a9a9a(Vil'zerul, no último andar)|r
    .req nivel=38
step
    .se onquest,624
    >>|cffffd100Pergaminho Encharcado|r
    >>Siga a estrada para o oeste; o pergaminho fica à beira da água, no extremo oeste do pântano.
    .goto 1435,22.88,48.39
    .turnin -624 >>Entregue Charada do Cortello - |cMC_FRIENDLY_Pergaminho Encharcado|r
step
    >>|cffffd100Crocoliscos Dentesserra|r
    >>Os crocoliscos chafurdam nas poças em volta do antigo acampamento de Galen, logo ao norte de {area:75=Stonard}, na volta para o leste; cerca de um em quatro deixa cair um flanco.
    .goto 1435,50.4,41.5,40,0
    .goto 1435,56.5,37.3,40,0
    .goto 1435,62,31.5,40,0
    .goto 1435,55.8,48.7,40,0
    .goto 1435,54.9,56.2,40,0
    .goto 1435,70.9,17.2,40,0
    .goto 1435,80.14,19.71,40,0
    .goto 1435,82.8,12.3,40,0
    .complete -698,1 >>Colete |cMC_LOOT_Anca Não Tratada de Dentesserra|r (Crocolisco Dentesserra, Tartalisca Dentesserra)
step
    >>|cffffd100Poço de Lágrimas|r
    >>De volta ao leste, passando por {area:75=Stonard}: os Artefatos Atal'ai ficam na água e nas margens de Poço de Lágrimas.
    .goto 1435,62.44,53.12,15,0
    .goto 1435,65.4,53.5,40,0
    .goto 1435,61.5,57.9,15,0
    .goto 1435,67.5,47.3,40,0
    .goto 1435,67.5,59.8,40,0
    .goto 1435,66.6,43.4,40,0
    .goto 1435,70.7,46.2,40,0
    .goto 1435,71.7,59.89,40,0
    .complete -1424,1 >>Colete |cMC_LOOT_Artefato Atal'ai|r (Artefato Atal'ai)
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,81.11,80.8
    .turnin -698 >>Entregue Falta de suprimentos - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.11,80.8
    .accept 699 >>Aceite Falta de suprimentos - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=698
step
    >>|cffffd100{area:2403=The Forbidding Sea}: vá matando estes pelo caminho|r
    >>As tartaliscas tomam a praia ao sul do posto. Os Rastejantes Monstruosos andam pelas praias da costa leste, poucos e espalhados: mate todos que vir, inclusive os da descida desde o poço. Cuidado: um Methuselah Crab (nível 60) anda pela praia sudeste: passe bem longe dele.
    .goto 1435,82.48,98.02,34,0
    .goto 1435,75.7,99.1,40,0
    .goto 1435,88.84,93.7,40,0
    .goto 1435,94.92,97.01,40,0
    .goto 1435,84.7,64.1,40,0
    .goto 1435,86.7,56.2,40,0
    .goto 1435,86.21,36.42,40,0
    .goto 1435,86.2,20,40,0
    .complete -699,1 >>Colete |cMC_LOOT_Garra de Tartalisca Dentesserra|r (Tartalisca Dentesserra)
    .goto 1435,91.6,96,40,0
    .goto 1435,90.58,87.77,40,0
    .goto 1435,93.9,81.4,40,0
    .goto 1435,95.3,78.5,40,0
    .goto 1435,98.4,78.2,40,0
    .goto 1435,93.8,70.6,40,0
    .goto 1435,97.1,66.4,40,0
    .goto 1435,95.9,60.4,40,0
    .complete -1430,1 >>Colete |cMC_LOOT_Perna de Rastejante Monstruoso|r (Rastejante Monstruoso) |cff9a9a9a(Debaixo d'água)|r
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,81.42,80.85
    .turnin -699 >>Entregue Falta de suprimentos - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.42,80.85
    .accept 1422 >>Aceite Ameaça do mar - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=699
    .goto 1435,83.54,80.47
    .turnin -1422 >>Entregue Ameaça do mar - |cMC_FRIENDLY_Katar|r
    .goto 1435,83.54,80.47
    .accept 1426 >>Aceite Ameaça do mar - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1422
step
    >>|cffffd100Murlocs de Brumalga|r
    >>Os Murlocs do Pântano vivem na praia ao sul do posto; os Jogatintas ficam pela margem a leste dele e os Comecarnes mais a oeste, em volta das cabanas na margem oeste.
    .goto 1435,85.6,85.9,40,0
    .goto 1435,83.1,93.9,15,0
    .complete -1426,1 >>Mate |cMC_ENEMY_Murloc do Pântano|r
    .goto 1435,71.8,97.6,40,0
    .goto 1435,63.5,89.6,40,0
    .goto 1435,62,83.3,40,0
    .goto 1435,66.4,83.1,40,0
    .goto 1435,66.1,77.6,40,0
    .goto 1435,84.05,89.46,27,0
    .goto 1435,88.1,78.2,40,0
    .goto 1435,93.32,64.1,40,0
    .complete -1426,3 >>Mate |cMC_ENEMY_Comecarne do Pântano|r |cff9a9a9a(Debaixo da terra)|r
    .goto 1435,68.9,96.9,40,0
    .goto 1435,65,87.2,40,0
    .goto 1435,64.2,80.9,40,0
    .goto 1435,67.1,75.8,40,0
    .goto 1435,82.6,91.4,40,0
    .goto 1435,85.1,87.7,40,0
    .goto 1435,87.2,82.2,40,0
    .goto 1435,88.32,78.11,39,0
    .complete -1426,2 >>Mate |cMC_ENEMY_Jogatinta do Pântano|r
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,83.54,80.47
    .turnin -1426 >>Entregue Ameaça do mar - |cMC_FRIENDLY_Katar|r
    .goto 1435,83.54,80.47
    .accept 1427 >>Aceite Ameaça do mar - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1426
    .goto 1435,81.42,80.85
    .turnin -1427 >>Entregue Ameaça do mar - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,83.54,80.47
    .accept 1428 >>Aceite Ameaça contínua - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1427
step
    >>|cffffd100Ameaça contínua|r
    >>A mesma costa de murlocs de novo: os Jogatintas a leste do posto, os Comecarnes em volta das cabanas do oeste, e os Oráculos entre os dois.
    .goto 1435,87.2,82.2,40,0
    .goto 1435,89.6,77.4,40,0
    .goto 1435,91.77,69.87,39,0
    .goto 1435,95,60.7,40,0
    .goto 1435,95.1,52.3,40,0
    .goto 1435,85.1,87.7,40,0
    .goto 1435,82.6,91.4,40,0
    .goto 1435,68.9,96.9,40,0
    .complete -1428,1 >>Mate |cMC_ENEMY_Jogatinta do Pântano|r
    .goto 1435,71.8,97.6,40,0
    .goto 1435,63.5,89.6,40,0
    .goto 1435,66.4,83.1,40,0
    .goto 1435,62,83.3,40,0
    .goto 1435,66.1,77.6,40,0
    .complete -1428,2 >>Mate |cMC_ENEMY_Comecarne do Pântano|r
    .goto 1435,61.9,86.2,40,0
    .goto 1435,63.2,80.4,40,0
    .goto 1435,88.37,77.91,31,0
    .goto 1435,94.43,61,22,0
    .goto 1435,94.54,50.95,23,0
    .goto 1435,94.2,30.5,40,0
    .complete -1428,3 >>Mate |cMC_ENEMY_Oráculo do Pântano|r
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,83.54,80.47
    .turnin -1428 >>Entregue Ameaça contínua - |cMC_FRIENDLY_Katar|r
step
    >>|cffffd100{area:75=Stonard}|r
    .goto 1435,48.04,55.06
    .turnin -1424 >>Entregue Poço de Lágrimas - |cMC_FRIENDLY_Vil'zerul|r
    .goto 1435,48.04,55.06
    .accept 1429 >>Aceite O exilado Atal'ai - |cMC_FRIENDLY_Vil'zerul|r
    .req nivel=38;pre=1424
    .goto 1435,44.82,56.89
    .turnin -1430 >>Entregue Carne fresca - |cMC_FRIENDLY_Dar|r
step
    >>|cffffd100Voe para a {area:1497=Undercity}|r
    .fly Undercity,1497 >>Voe para {area:1497=Undercity}
step
    >>|cffffd100Boticária Zilda|r
    .goto 1458,49.86,68.19
    .accept 232 >>Aceite Tarefa para a Boticária Zilda - |cMC_FRIENDLY_Boticária Zilda|r
    .req nivel=38
    .goto 1458,58.26,55.28
    .turnin -232 >>Entregue Tarefa para a Boticária Zilda
    .goto 1458,58.26,55.28
    .accept 238 >>Aceite Tarefa para a Boticária Zilda
    .req nivel=38;pre=232
    .goto 1458,54.09,54.37
    .turnin -728 >>Entregue Em busca do compêndio de Yagyin na Cidade Baixa - |cMC_FRIENDLY_Guardião Bel'dugur|r
    .goto 1458,49.69,67.63
    .turnin -238 >>Entregue Tarefa para a Boticária Zilda - |cMC_FRIENDLY_Boticária Zilda|r
    .goto 1458,49.69,67.63
    .accept 243 >>Aceite Trabalho de campo - |cMC_FRIENDLY_Boticária Zilda|r
    .req nivel=38;pre=238
    .goto 1458,58.26,55.28
    .collect 8523,1 >>Colete |cMC_LOOT_Kit de Teste de Campo|r (1) |cff9a9a9a(Kit de Teste de Campo dessas tarefas: guarde-o, a missão Amostras de campo de Tanaris o devolve em {area:976=Gadgetzan})|r
step
    >>|cffffd100{zone:1458=Undercity}|r
    .goto 1458,73.09,33.29
    .accept 2995 >>Aceite Linhas de comunicação - |cMC_FRIENDLY_Urraca Convulserpe|r |cff9a9a9a(Urraca Convulserpe, Royal Quarter)|r
    .req nivel=42
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,49.03,18.27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,48.26,15.51 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,84.78,71.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Paladin/Rogue/Priest/Mage/Warlock
step << Undead Warrior/Undead Paladin/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Druid
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Montaria no 40|r
    >>Cavalos esqueléticos: Zacarias Pústulo, ao lado de Vilma Warnam, em {area:159=Brill}.
step
    >>|cffffd100Zepelim para {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.9,20
step
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,51.5,45.6,20
step << Hunter/Shaman/Warlock
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,38.68,36.64 << Hunter/Shaman
    .goto 1454,66.91,19.95 << Hunter/Shaman
    .trainer >>Treine suas magias de classe << Hunter/Shaman
    .goto 1454,48.35,45.64 << Warlock
    .accept 3631 >>Aceite Evocar Corcel Vil - |cMC_FRIENDLY_Zevrost|r |cff9a9a9a(Zevrost, Cleft of Shadow)|r << Warlock
    .req nivel=40;fechada=4487+4488+4489 << Warlock
step << Orc Warrior/Orc Paladin/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Druid/Skyborne Warrior/Skyborne Paladin/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage/Skyborne Druid
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Montaria no 40|r
    >>Equitação exige nível 40 e custa 100 ouros; aprendê-la dá a você uma montaria. Kildar ensina os Orcs em Valley of Honor, junto ao canil de Ogunaro Correlobos.
    >>Lobos: Ogunaro Correlobos, ao lado de Kildar. << Orc
    >>Montaria e Vagaventos: Genn Bontempo, em {area:17684=Fairweather Stables}, {area:16638=Valanaar}, na Ilha de Zefras. << Skyborne
step
    >>|cffffd100Belgrom Pedramalho|r
    .goto 1454,74.96,33.87
    .accept 2981 >>Aceite Uma ameaça em Feralas - |cMC_FRIENDLY_Belgrom Pedramalho|r
    .req nivel=38;fechada=2975
step << Troll Warrior/Troll Paladin/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Druid
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Montaria no 40|r
    >>Equitação exige nível 40 e custa 100 ouros; aprendê-la dá a você uma montaria. Cada raça aprende com o instrutor da própria raça: o seu é Xar'Ti em {area:367=Sen'jin Village}, a uma curta cavalgada ao sul de {zone:1454=Orgrimmar}, pela estrada de {zone:1411=Durotar}, com os raptores de Zjolnir (20 ouros cada) ao lado dele. Depois, volte a cavalo até o mestre de voo de {zone:1454=Orgrimmar}.
    >>Raptores: Zjolnir, ao lado de Xar'Ti em {area:367=Sen'jin Village}.
step << Paladin/Druid
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage/Tauren Warlock
    #label tauren-riding
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step << Paladin/Druid
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    >>Seu instrutor fica em {zone:1456=Thunder Bluff}: Turak Runa Totem (Druidas) em {area:1639=Elder Rise}, Alodor, o Esperançoso (Paladinos).
    .goto 1456,76.88,27.24 << Druid
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Treine suas magias de classe
step << Tauren
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100{zone:1412=Mulgore}|r
    .goto 1412,46.8,62,20
step << Tauren
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Montaria no 40|r
    >>Equitação exige nível 40 e custa 100 ouros; aprendê-la dá a você uma montaria. Cada raça aprende com o instrutor da própria raça: o seu é Kar Tormenta Cantante em {area:222=Bloodhoof Village}, com os kodos de Harb Casco Afiado (20 ouros cada) ao lado dele. Depois, suba a cavalo de volta ao mestre de voo de {zone:1456=Thunder Bluff}.
    >>Kodos: Harb Casco Afiado, ao lado de Kar Tormenta Cantante em {area:222=Bloodhoof Village}.
step << Paladin/Druid
    .se !taxi,40
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step << Paladin/Druid
    .se taxi,40
    >>|cffffd100Voe para {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Voe para {area:976=Gadgetzan}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage/Tauren Warlock
    .se !taxi,40
    .se done,tauren-riding
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage/Tauren Warlock
    .se taxi,40
    .se done,tauren-riding
    >>|cffffd100Voe para {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Voe para {area:976=Gadgetzan}
step << Warlock
    >>|cffffd100{area:392=Ratchet} para o Corcel Vil|r
    >>Voe de {zone:1454=Orgrimmar} para {area:392=Ratchet}; Strahad Farsan fica na colina acima das docas.
    .fly Ratchet,392 >>Voe para {area:392=Ratchet}
    .goto 1413,62.58,35.31
    .turnin -3631 >>Entregue Evocar Corcel Vil - |cMC_FRIENDLY_Strahad Farsan|r
    .goto 1413,62.58,35.31
    .accept 4490 >>Aceite Evocar Corcel Vil - |cMC_FRIENDLY_Strahad Farsan|r
    .req nivel=40;pre=3631+4487+4488+4489
    .goto 1413,62.58,35.31
    .turnin -4490 >>Entregue Evocar Corcel Vil - |cMC_FRIENDLY_Strahad Farsan|r
step << Warlock
    .se !taxi,40
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step << Warlock
    .se taxi,40
    >>|cffffd100Voe para {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Voe para {area:976=Gadgetzan}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Skyborne Warrior/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage
    .se !taxi,40
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Skyborne Warrior/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage
    .se taxi,40
    >>|cffffd100Voe para {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Voe para {area:976=Gadgetzan}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage
    .se !taxi,40
    .se !done,tauren-riding
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage
    .se taxi,40
    .se !done,tauren-riding
    >>|cffffd100Voe para {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Voe para {area:976=Gadgetzan}
step
    .se taxi,40
    >>|cffffd100{area:976=Gadgetzan}|r
    >>Chegou voando: primeiro as missões de {area:976=Gadgetzan}, junto ao mestre de voo; depois {area:2240=Mirage Raceway} fica a uma cavalgada curta ao norte, passando a divisa de {zone:1446=Tanaris}.
    .goto 1446,50.18,27.49
    .accept 992 >>Aceite Levantamento das águas de Geringontzan - |cMC_FRIENDLY_Topógrafo Sênior Secamolha|r
    .req nivel=38
    .goto 1446,51.5,26.73
    .turnin -2864 >>Entregue Tran'rek
    .goto 1446,52.31,28.36
    .accept 1690 >>Aceite O erro dos Errantes - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .req nivel=40
    .goto 1446,52.31,28.36
    .turnin -243 >>Entregue Trabalho de campo - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .goto 1446,52.31,28.36
    .accept 379 >>Aceite Mate a sede - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .req nivel=38;pre=243
    .goto 1446,52.41,28.44
    .accept 1707 >>Aceite Bolsas de água pra refrescar - |cMC_FRIENDLY_Operador de Torneira Rastamala|r
    .req nivel=40
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>Se chegou voando em {area:976=Gadgetzan}: o circuito fica a uma cavalgada curta ao norte, passando a divisa de {zone:1446=Tanaris}. A estrada de {area:484=Freewind Post} a {zone:1446=Tanaris} passa por {area:2240=Mirage Raceway}, nas {area:439=Shimmering Flats}: Xabu Latafuso fica no acampamento dos gnomos ao lado da trilha, Relé e Zamek perto do acampamento dos goblins.
    .goto 1441,77.95,77.15
    .turnin -1137 >>Entregue Um bizu para o xabu - |cMC_FRIENDLY_Xabu Latafuso|r
    .goto 1441,80.05,75.86
    .turnin -1183 >>Entregue Patrocínio goblínico - |cMC_FRIENDLY_Relé|r
    .goto 1441,80.05,75.86
    .accept 1186 >>Aceite O décimo-oitavo piloto - |cMC_FRIENDLY_Relé|r
    .req nivel=29;pre=1183
    .goto 1441,80.21,76.14
    .turnin -1186 >>Entregue O décimo-oitavo piloto - |cMC_FRIENDLY_Razzeric|r
    .goto 1441,80.05,75.86
    .accept 1190 >>Aceite Tirando o atraso - |cMC_FRIENDLY_Relé|r
    .req nivel=29;pre=1137
    .goto 1441,79.71,77.03
    .turnin -1191 >>Entregue A distração de Zamek - |cMC_FRIENDLY_Zamek|r
    .goto 1441,77.22,77.43
    .turnin -1190 >>Entregue Tirando o atraso - |cMC_FRIENDLY_Projeto Desprotegido do Rebu|r
    .goto 1441,77.22,77.43
    .accept 1194 >>Aceite Diagramas de Rebu - |cMC_FRIENDLY_Projeto Desprotegido do Rebu|r
    .req nivel=29;pre=1190
    .goto 1441,80.05,75.86
    .turnin -1194 >>Entregue Diagramas de Rebu - |cMC_FRIENDLY_Relé|r
step
    .se !taxi,40
    >>|cffffd100Para {area:976=Gadgetzan}|r
    .goto 1446,50.2,27.5,20
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>{area:976=Gadgetzan} é a cidade goblin murada logo depois da fronteira de {zone:1446=Tanaris}.
    .goto 1446,51.57,25.35
    .fp Gadgetzan,40 >>Aprenda a rota de voo: {area:976=Gadgetzan} - |cMC_FRIENDLY_Bulkrek Iracarpos|r
    .goto 1446,50.18,27.49
    .accept 992 >>Aceite Levantamento das águas de Geringontzan - |cMC_FRIENDLY_Topógrafo Sênior Secamolha|r
    .req nivel=38
    .goto 1446,51.5,26.73
    .turnin -2864 >>Entregue Tran'rek
    .goto 1446,52.31,28.36
    .accept 1690 >>Aceite O erro dos Errantes - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .req nivel=40
    .goto 1446,52.31,28.36
    .turnin -243 >>Entregue Trabalho de campo - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .goto 1446,52.31,28.36
    .accept 379 >>Aceite Mate a sede - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .req nivel=38;pre=243
    .goto 1446,52.41,28.44
    .accept 1707 >>Aceite Bolsas de água pra refrescar - |cMC_FRIENDLY_Operador de Torneira Rastamala|r
    .req nivel=40
step
    >>|cffffd100{area:1937=Noonshade Ruins}: vá matando estes pelo caminho|r
    .goto 1446,59.6,23.7,40,0
    .goto 1446,60.5,22.9,40,0
    .goto 1446,60.7,24.1,40,0
    .goto 1446,63.8,29.4,40,0
    .goto 1446,63.2,30.8,40,0
    .goto 1446,63.3,33.3,40,0
    .goto 1446,61.9,35,40,0
    .goto 1446,60.7,32.8,40,0
    .complete -1707,1 >>Colete |cMC_LOOT_Bolsa de Água do Errante|r (Ladrão Errante, Mago das Sombras Errante, Bandido Errante)
    .goto 1446,59.6,23.7,40,0
    .goto 1446,60.5,22.9,40,0
    .goto 1446,60.7,24.1,40,0
    .goto 1446,63.8,29.4,40,0
    .goto 1446,63.2,30.8,40,0
    .goto 1446,63.3,33.3,40,0
    .goto 1446,61.9,35,40,0
    .goto 1446,60.7,32.8,40,0
    .complete -379,1 >>Colete |cMC_LOOT_Bolsa de Água do Errante|r (Ladrão Errante, Mago das Sombras Errante, Bandido Errante)
    .goto 1446,60.1,23.6,40,0
    .goto 1446,63.9,29.3,40,0
    .goto 1446,63.2,30.8,40,0
    .goto 1446,63.4,33.1,40,0
    .goto 1446,65.2,33.1,40,0
    .complete -1690,2 >>Mate |cMC_ENEMY_Ladrão Errante|r
    .goto 1446,60.3,23.61,40,0
    .goto 1446,63.5,30,40,0
    .goto 1446,65.4,32.4,40,0
    .goto 1446,63.2,33.7,40,0
    .complete -1690,1 >>Mate |cMC_ENEMY_Bandido Errante|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -1690 >>Entregue O erro dos Errantes - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .goto 1446,52.31,28.36
    .accept 1691 >>Aceite O enterro dos Errantes - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .req nivel=40;pre=1690
    .goto 1446,52.41,28.44
    .turnin -1707 >>Entregue Bolsas de água pra refrescar - |cMC_FRIENDLY_Operador de Torneira Rastamala|r
    .goto 1446,52.31,28.36
    .turnin -379 >>Entregue Mate a sede - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
step
    >>|cffffd100{area:977=Steamwheedle Port}|r
    >>Siga para o nordeste até o porto goblin na costa.
    .goto 1446,66.5,22.33
    .accept 8365 >>Aceite Chapéus de pirata, io-hô! - |cMC_FRIENDLY_Sissi Ashando|r
    .req nivel=40
    .goto 1446,66.77,22.32
    .accept 2781 >>Aceite PROCURA-SE: Califa Escorpicada - |cMC_FRIENDLY_Pôster de Procura-se|r
    .req nivel=39
    .goto 1446,66.77,22.32
    .accept 2875 >>Aceite PROCURA-SE: André Barbarruiva - |cMC_FRIENDLY_Pôster de Procura-se|r
    .req nivel=40
    .goto 1446,66.98,23.85
    .accept 8366 >>Aceite Recadinho dos Mares do Sul - |cMC_FRIENDLY_Chefe de Segurança Silvadágua|r |cff9a9a9a(Chefe de Segurança Silvadágua, lá dentro)|r
    .req nivel=40
    .goto 1446,67.04,23.93
    .turnin -2872 >>Entregue A dívida de Esmirno - |cMC_FRIENDLY_Esmirno|r
    .goto 1446,67.04,23.93
    .accept 2873 >>Aceite Carregamento do Esmirno - |cMC_FRIENDLY_Esmirno|r
    .req nivel=40
    .goto 1446,66.91,22.36
    .accept 3520 >>Aceite Espíritos guinchadores - |cMC_FRIENDLY_Yeh'kinya|r
    .req nivel=40
    .goto 1446,67.52,23.11
    .turnin -95296 >>Entregue Shipping and Handling - |cMC_FRIENDLY_Wharfmaster Steamfizzle|r
step
    >>|cffffd100{area:1336=Lost Rigger Cove}: vá matando estes pelo caminho|r
    .goto 1446,71.1,43.1,40,0
    .goto 1446,72.3,44.4,39,0
    .goto 1446,71.4,45.8,40,0
    .goto 1446,73.6,46.2,40,0
    .goto 1446,72.1,47.9,40,0
    .goto 1446,73.4,48.3,17,0
    .complete -8366,1 >>Mate |cMC_ENEMY_Pirata dos Mares do Sul|r
    .goto 1446,71.1,43.1,40,0
    .goto 1446,72.2,44.6,40,0
    .goto 1446,71.6,46.6,40,0
    .goto 1446,73.4,46.2,40,0
    .goto 1446,73,48,40,0
    .goto 1446,74.5,47.4,40,0
    .complete -8365,1 >>Colete |cMC_LOOT_Chapéu de Pirata dos Mares do Sul|r (Pirata dos Mares do Sul, Espadachim dos Mares do Sul, Flibusteiro dos Mares do Sul)
    .goto 1446,71.1,43.3,15,0
    .goto 1446,72,44.6,28,0
    .goto 1446,71.3,46.6,40,0
    .goto 1446,73,45.2,24,0
    .goto 1446,72.4,48,36,0
    .goto 1446,73.4,47,29,0
    .goto 1446,75.9,45.3,22,0
    .complete -8366,2 >>Mate |cMC_ENEMY_Flibusteiro dos Mares do Sul|r
    .goto 1446,72.7,47.3,40,0
    .goto 1446,75.4,45.6,40,0
    .complete -8366,4 >>Mate |cMC_ENEMY_Espadachim dos Mares do Sul|r
    .goto 1446,72.1,46.7
    .complete -2873,1 >>Colete |cMC_LOOT_Carregamento do Esmirno|r (Carga Roubada) |cff9a9a9a(No andar de cima)|r
    .goto 1446,72.94,47.83
    .complete -8366,3 >>Mate |cMC_ENEMY_Estivador dos Mares do Sul|r
    .goto 1446,73.4,47.1
    .complete -2875,1 >>Colete |cMC_LOOT_Cabeça de Barbarruiva|r (André Barbarruiva)
step
    >>|cffffd100{area:985=Waterspring Field}: vá matando estes pelo caminho|r
    >>Os magos das sombras, ladinos e assassinos acampam a sudeste de {area:976=Gadgetzan}. A sudeste de Geringontzan, os bandidos Errantes acampam nas dunas; Califa Escorpicada fica no acampamento do leste. Cuidado: os Ladinos Errantes ficam furtivos fora de combate, então ladinos escondidos podem entrar numa briga que você começar num acampamento. Cuidado: dois Ladinos Errantes furtivos acompanham o Califa aonde ele for.
    .goto 1446,65.2,39.6,40,0
    .goto 1446,63.8,40.6,40,0
    .goto 1446,63.7,37.9,40,0
    .goto 1446,65.6,36.6,40,0
    .goto 1446,60.9,39.1,40,0
    .goto 1446,61.9,35,40,0
    .goto 1446,63.39,33.01,40,0
    .goto 1446,59.9,37.2,40,0
    .complete -1691,3 >>Mate |cMC_ENEMY_Mago das Sombras Errante|r
    .goto 1446,64.2,40,40,0
    .goto 1446,65.4,37.1,40,0
    .goto 1446,60.7,32.8,40,0
    .goto 1446,59.5,37.5,40,0
    .goto 1446,59,40,40,0
    .complete -1691,2 >>Mate |cMC_ENEMY_Assassino Errante|r
    .goto 1446,64,39.5,40,0
    .goto 1446,63.5,38,40,0
    .goto 1446,61.7,38.2,40,0
    .goto 1446,60.6,39.2,40,0
    .goto 1446,60.1,37,40,0
    .goto 1446,58.6,36.7,40,0
    .goto 1446,59,38.9,40,0
    .goto 1446,61.8,35,40,0
    .complete -1691,1 >>Mate |cMC_ENEMY_Ladino Errante|r
    .goto 1446,62.65,36.04,40,0
    .goto 1446,59.73,38.17,40,0
    .complete -2781,1 >>Colete |cMC_LOOT_Cabeça do Califa Escorpicada|r (Califa Escorpicada)
step
    >>|cffffd100{area:977=Steamwheedle Port}|r
    >>Siga a cavalo para nordeste de volta ao porto: Esmirno, a Sissi Ashando e o Chefe de Segurança recebem o que {area:1336=Lost Rigger Cove} deu a você. {area:976=Gadgetzan} fica a oeste dele.
    .goto 1446,66.5,22.33
    .turnin -8365 >>Entregue Chapéus de pirata, io-hô! - |cMC_FRIENDLY_Sissi Ashando|r
    .goto 1446,67.04,23.93
    .turnin -2873 >>Entregue Carregamento do Esmirno - |cMC_FRIENDLY_Esmirno|r
    .goto 1446,67.04,23.93
    .accept 2874 >>Aceite Entrega para MacKinley - |cMC_FRIENDLY_Esmirno|r |cff9a9a9a(para {area:35=Booty Bay}, por volta do nível 51 (40-50/06))|r
    .req nivel=40;pre=2873
    .goto 1446,66.98,23.85
    .turnin -2875 >>Entregue PROCURA-SE: André Barbarruiva - |cMC_FRIENDLY_Chefe de Segurança Silvadágua|r
    .goto 1446,66.98,23.85
    .turnin -2876 >>Entregue Cronograma de Navios - |cMC_FRIENDLY_Chefe de Segurança Silvadágua|r
    .goto 1446,66.98,23.85
    .turnin -8366 >>Entregue Recadinho dos Mares do Sul - |cMC_FRIENDLY_Chefe de Segurança Silvadágua|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -2781 >>Entregue PROCURA-SE: Califa Escorpicada - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .goto 1446,52.31,28.36
    .turnin -1691 >>Entregue O enterro dos Errantes - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .goto 1446,51.41,28.74
    .vendor >>Venda o lixo
step
    >>|cffffd100Voe para {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Voe para {area:484=Freewind Post}
step
    #label feralas
    >>|cffffd100{zone:1444=Feralas}|r
    .goto 1444,75.7,44.3,20
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,75.38,44.32
    .fp Camp Mojache,42 >>Aprenda a rota de voo: {area:1099=Camp Mojache}
    .goto 1444,75.64,44.28
    .accept 2987 >>Aceite Cobalto Gordunni - |cMC_FRIENDLY_Orwin Sheiduztruc|r
    .req nivel=38
    .goto 1444,74.73,45.26
    .home 1099 >>Defina sua Pedra de Regresso: {area:1099=Camp Mojache}
    .goto 1444,74.25,44.63
    .turnin -2981 >>Entregue Uma ameaça em Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,74.25,44.63
    .accept 2975 >>Aceite Os ogros de Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .req nivel=38
    .goto 1444,74.35,43.63
    .turnin -95033 >>Entregue On the Other Side - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3121 >>Aceite Um pedido estranho - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .req nivel=40
    .goto 1444,74.39,42.92
    .accept 2822 >>Aceite Marca de qualidade - |cMC_FRIENDLY_Jangdor Passo Veloz|r |cff9a9a9a(Jangdor Passo Veloz, lá dentro)|r
    .req nivel=40
    .goto 1444,74.87,42.54
    .accept 2862 >>Aceite Patábua mole em guerra dura - |cMC_FRIENDLY_Hadoken Passo Veloz|r
    .req nivel=39
    .goto 1444,75.94,42.77
    .accept 2973 >>Aceite Dando um trato na capa - |cMC_FRIENDLY_Krueg Rachacrânio|r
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
    .complete -2987,1 >>Colete |cMC_LOOT_Cobalto Gordunni|r (Gordunni Dirt Mound)
    .goto 1444,74.5,30.2
    .complete -2987,1 >>Use |cMC_LOOT_Pá de Orwin|r
    .use 9466
    .goto 1444,75.2,29.6,40,0
    .goto 1444,74.6,28.4,40,0
    .goto 1444,74.8,26,40,0
    .goto 1444,76.6,29.8,40,0
    .goto 1444,75.3,32.8,40,0
    .goto 1444,75.4,34.5,40,0
    .goto 1444,79.4,34.9,40,0
    .goto 1444,81,35.2,40,0
    .complete -2975,1 >>Mate |cMC_ENEMY_Ogro Gordunni|r
    .goto 1444,75,28.9,40,0
    .goto 1444,76.2,29.8,40,0
    .goto 1444,75.61,33.91,40,0
    .goto 1444,79.74,34.8,40,0
    .complete -2975,2 >>Mate |cMC_ENEMY_Ogro-mago Gordunni|r
    .goto 1444,75.1,29.4,40,0
    .goto 1444,74.7,27.7,40,0
    .goto 1444,75.1,25.7,40,0
    .goto 1444,76.6,33.4,40,0
    .goto 1444,77.5,34.8,40,0
    .goto 1444,78.6,33.7,40,0
    .goto 1444,80.1,34.6,40,0
    .goto 1444,61.6,54.9,40,0
    .complete -2975,3 >>Mate |cMC_ENEMY_Brutamontes Gordunni|r
    .goto 1444,74.5,27.95,8,0
    .goto 1444,75.11,29.64,8,0
    .goto 1444,75.16,28.71,8,0
    .goto 1444,80.51,34.33,8,0
    .goto 1444,80.81,35,8,0
    .collect 9370,1 >>Colete |cMC_LOOT_Pergaminho Gordunni|r (1)
    .accept 2978 >>Aceite O Pergaminho Gordunni
    .req nivel=38;item=9370
step
    >>|cffffd100Acampamento Patábua do norte|r
    >>Os gnolls Patábua acampam nas colinas logo a noroeste de Mojache; qualquer um pode deixar cair uma juba. Cuidado: todo gnoll Patábua, menos o Macho Alfa, sai correndo atrás de ajuda com 15% de vida, o que pode trazer mais gnolls para a briga.
    .goto 1444,72.9,35.9,40,0
    .goto 1444,73.2,37.2,40,0
    .goto 1444,72.2,37.3,40,0
    .goto 1444,72.7,39.3,40,0
    .goto 1444,69.7,51,40,0
    .goto 1444,71.5,54.5,40,0
    .goto 1444,71.8,56.6,40,0
    .goto 1444,73.1,56.6,40,0
    .complete -2862,1 >>Colete |cMC_LOOT_Juba de Gnoll Patábua|r (Mestiço Patábua, Coureador Patábua, Místico Patábua)
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.87,42.54
    .turnin -2862 >>Entregue Patábua mole em guerra dura - |cMC_FRIENDLY_Hadoken Passo Veloz|r
    .goto 1444,74.87,42.54
    .accept 2863 >>Aceite Golpe Alfa - |cMC_FRIENDLY_Hadoken Passo Veloz|r |cff9a9a9a(Golpe Alfa: daqui a uma hora)|r
    .req nivel=39;pre=2862
    .goto 1444,75.09,43.75
    .turnin -2975 >>Entregue Os ogros de Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .turnin -2978 >>Entregue O Pergaminho Gordunni - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .accept 2979 >>Aceite Cerimônia sombria - |cMC_FRIENDLY_Rok Orhan|r
    .req nivel=38;pre=2978
    .goto 1444,75.09,43.75
    .accept 2980 >>Aceite Os ogros de Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .req nivel=38;pre=2975
    .goto 1444,75.64,44.28
    .turnin -2987 >>Entregue Cobalto Gordunni - |cMC_FRIENDLY_Orwin Sheiduztruc|r
step
    >>|cffffd100{zone:1444=Feralas}: vá matando estes pelo caminho|r
    >>Os dardejantes esvoaçam sobre o bosque logo a oeste de Mojache; quase todos deixam cair uma asa. Os Machos Alfa Patábua lideram os acampamentos a sudoeste dele: mate-os dentro de uma hora. Cuidado: a maioria dos Machos Alfa fica em acampamentos pequenos de tenda com mais 2 a 4 gnolls que entram na briga, e outros gnolls patrulham entre os acampamentos.
    .goto 1444,69.7,46.8,40,0
    .goto 1444,69.4,48.2,15,0
    .goto 1444,68.4,48.5,40,0
    .goto 1444,66.3,47.4,40,0
    .goto 1444,64.7,48.4,37,0
    .complete -2973,1 >>Colete |cMC_LOOT_Asa Iridescente de Dardejante|r (Dardejante, Dardejante Capturado)
    .goto 1444,65.94,52.29,40,0
    .goto 1444,68.98,55.25,40,0
    .goto 1444,72.4,56.2,40,0
    .goto 1444,75.43,56.69,28,0
    .goto 1444,77.3,56.8,40,0
    .complete -2863,1 >>Mate |cMC_ENEMY_Macho Alfa Patábua|r
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,75.94,42.77
    .turnin -2973 >>Entregue Dando um trato na capa - |cMC_FRIENDLY_Krueg Rachacrânio|r
    .goto 1444,75.94,42.77
    .accept 2974 >>Aceite Uma temível descoberta - |cMC_FRIENDLY_Krueg Rachacrânio|r
    .req nivel=38;pre=2973
    .goto 1444,74.87,42.54
    .turnin -2863 >>Entregue Golpe Alfa - |cMC_FRIENDLY_Hadoken Passo Veloz|r
    .goto 1444,74.87,42.54
    .accept 2902 >>Aceite Investigação Patábua - |cMC_FRIENDLY_Hadoken Passo Veloz|r
    .req nivel=39;pre=2863
step
    >>|cffffd100Acampamento Temível Totem|r
    >>Os taurens Temível Totem acampam ao lado do bosque dos Dardejantes; Saqueadores, Naturalistas e Xamãs carregam chifres. Cuidado: Namida Grimtotem (nível 43, elite) fica no acampamento: puxe os Saqueadores e Xamãs para longe dela.
    .goto 1444,69.1,40,40,0
    .goto 1444,68.9,38.4,40,0
    .goto 1444,69.7,38.6,40,0
    .goto 1444,67.08,38.96,25,0
    .goto 1444,66.8,46.3,40,0
    .goto 1444,66.3,47.4,40,0
    .goto 1444,68.63,46.87,39,0
    .complete -2974,1 >>Colete |cMC_LOOT_Chifre de Temível Totem|r (Xamã Temível Totem, Saqueador dos Temível Totem, Naturalista Temível Totem)
step
    >>|cffffd100Mapa de batalha Patábua|r
    >>O mapa de batalha fica no acampamento Patábua ao sul de Mojache.
    .goto 1444,71.56,55.92
    .turnin -2902 >>Entregue Investigação Patábua - |cMC_FRIENDLY_Mapa de Batalha de Patábua|r
    .goto 1444,71.56,55.92
    .accept 2903 >>Aceite Os planos de batalha - |cMC_FRIENDLY_Mapa de Batalha de Patábua|r
    .req nivel=39;pre=2902
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,75.94,42.77
    .turnin -2974 >>Entregue Uma temível descoberta - |cMC_FRIENDLY_Krueg Rachacrânio|r
    .goto 1444,75.94,42.77
    .accept 2976 >>Aceite Uma temível descoberta - |cMC_FRIENDLY_Krueg Rachacrânio|r
    .req nivel=37;pre=2974
    .goto 1444,74.87,42.54
    .turnin -2903 >>Entregue Os planos de batalha - |cMC_FRIENDLY_Hadoken Passo Veloz|r
    .goto 1444,74.87,42.54
    .accept 7730 >>Aceite Infestação Zukk'ash - |cMC_FRIENDLY_Hadoken Passo Veloz|r
    .req nivel=39;pre=2903
    .goto 1444,74.87,42.54
    .accept 7731 >>Aceite Cravaçoite - |cMC_FRIENDLY_Hadoken Passo Veloz|r
    .req nivel=39;pre=2903
step
    >>|cffffd100{area:1101=The Writhing Deep}|r
    >>A colmeia Zukk'ash se entoca nas colinas a sudeste do acampamento; Cravaçoite espera na câmara mais funda. Cuidado: Cravaçoite é nível 47: limpe a colmeia em volta dele e puxe-o sozinho com a vida cheia.
    .goto 1444,76.2,59.8,32,0
    .goto 1444,75.5,61.5,35,0
    .goto 1444,74.6,60.1,40,0
    .goto 1444,77.2,61.8,22,0
    .goto 1444,75.7,62.9,15,0
    .goto 1444,77.3,63.2,40,0
    .goto 1444,73.8,62.1,40,0
    .goto 1444,74.3,63.4,40,0
    .complete -7730,1 >>Colete |cMC_LOOT_Carapaça de Zukk'ash|r (Trabalhador Zukk'ash, Vespa Zukk'ash, Cravaçoite)
    .goto 1444,75.41,60.82,34,0
    .goto 1444,76.86,61.5,25,0
    .goto 1444,73.49,63.22,25,0
    .complete -7731,1 >>Colete |cMC_LOOT_Glândulas de Cravaçoite|r (Cravaçoite)
step
    >>|cffffd100{area:2522=Ruins of Isildien}: vá matando estes pelo caminho|r
    >>Siga para o oeste, saindo da colmeia, até as ruínas dos ogros abaixo de {area:1105=Feral Scar Vale}. Xamãs, Bruxos e Espancadores as ocupam; os Lordes-magos na ponta sul carregam o orbe. Cuidado: os Lordes-magos (45-46) e os Xamãs atacam à distância e as ruínas estão lotadas: puxe um de cada vez pela beirada.
    .goto 1444,61.3,55.1,40,0
    .goto 1444,59.7,56.6,40,0
    .goto 1444,60.9,58,40,0
    .goto 1444,59.9,62.9,40,0
    .goto 1444,58.38,65.77,40,0
    .complete -2980,3 >>Mate |cMC_ENEMY_Espancador Gordunni|r |cff9a9a9a(Espancador Gordunni anda por {area:2522=Ruins of Isildien}: procure dentro do círculo no mapa)|r
    .goto 1444,61.07,55.94,40,0
    .goto 1444,59.84,65.82,40,0
    .goto 1444,59.2,69.7,40,0
    .goto 1444,58.4,72.3,40,0
    .goto 1444,61,71.8,40,0
    .complete -2980,2 >>Mate |cMC_ENEMY_Bruxo Gordunni|r
    .goto 1444,60.2,64,40,0
    .goto 1444,60.1,66.3,40,0
    .goto 1444,61,67.9,15,0
    .goto 1444,58.7,68.7,40,0
    .goto 1444,63.4,68.8,40,0
    .goto 1444,61.4,73,40,0
    .complete -2980,1 >>Mate |cMC_ENEMY_Xamã Gordunni|r
    .goto 1444,60.62,68.19,40,0
    .goto 1444,59.29,68.09,29,0
    .goto 1444,60.8,70.4,40,0
    .goto 1444,62.6,68.8,36,0
    .goto 1444,58.1,71,40,0
    .complete -2979,1 >>Colete |cMC_LOOT_Orbe Gordunni|r (Lorde-mago Gordunni)
step
    >>|cffffd100Yetis de {area:1105=Feral Scar Vale}|r
    >>A noroeste das ruínas, os yetis têm a toca em {area:1105=Feral Scar Vale}; todo yeti de lá pode deixar cair um couro grosso.
    .goto 1444,55.9,56.8,40,0
    .goto 1444,54.9,56,40,0
    .goto 1444,55.4,54.4,32,0
    .goto 1444,53.2,55.9,38,0
    .goto 1444,52.3,60.2,40,0
    .goto 1444,52.1,57.9,40,0
    .goto 1444,50.9,59,40,0
    .complete -2822,1 >>Colete |cMC_LOOT_Pelego Grosso de Yeti|r (Yeti Abominável, Abominável do Vale das Cicatrizes, Parrudo Abominável)
step
    >>|cffffd100Robô Teleguiado OOX-22/FE|r
    >>Só com o transmissor de emergência: qualquer fera, gnoll ou ogro em {zone:1444=Feralas} pode deixá-lo cair, cerca de uma morte em cem; use-o para iniciar a missão. O robô fica numa pequena caverna no lado norte de {area:1105=Feral Scar Vale}, logo a noroeste das ruínas. Escolte-o até o cais em {area:1108=Forgotten Coast}; yetis e gorilas emboscam vocês no caminho. A recompensa dele espera em {area:35=Booty Bay}, para uma visita posterior.
    .goto 1444,53.29,55.78
    .turnin -2766 >>Entregue Encontre o OOX-22/FE! - |cMC_FRIENDLY_Robô Teleguiado OOX-22/FE|r
    .req pronta=1
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.87,42.54
    .turnin -7730 >>Entregue Infestação Zukk'ash - |cMC_FRIENDLY_Hadoken Passo Veloz|r
    .goto 1444,74.87,42.54
    .turnin -7731 >>Entregue Cravaçoite - |cMC_FRIENDLY_Hadoken Passo Veloz|r
    .goto 1444,74.39,42.92
    .turnin -2822 >>Entregue Marca de qualidade - |cMC_FRIENDLY_Jangdor Passo Veloz|r
    .goto 1444,74.39,42.92
    .accept 7734 >>Aceite Melhoria de qualidade - |cMC_FRIENDLY_Jangdor Passo Veloz|r |cff9a9a9a(os yetis Cortifúria, na próxima visita a {zone:1444=Feralas})|r
    .req nivel=40;pre=2822
    .goto 1444,74.87,42.54
    .accept 7732 >>Aceite O relatório dos Zukk'ash - |cMC_FRIENDLY_Hadoken Passo Veloz|r |cff9a9a9a(Hadoken Passo Veloz: para Zilzibin Tamborleiro, em {zone:1454=Orgrimmar})|r
    .req nivel=39;todas=7730+7731
    .goto 1444,75.09,43.75
    .turnin -2980 >>Entregue Os ogros de Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .turnin -2979 >>Entregue Cerimônia sombria - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .accept 3002 >>Aceite O orbe Gordunni - |cMC_FRIENDLY_Rok Orhan|r |cff9a9a9a(para {zone:1454=Orgrimmar}, depois de {zone:2652=Shen'dralas})|r
    .req nivel=38;pre=2979
    >>{zone:2652=Shen'dralas} é o próximo, a uma cavalgada ao norte de {area:1099=Camp Mojache}, em {zone:1443=Desolace}: guarde as entregas de {zone:1454=Orgrimmar} (Neeru, Zilzibin, Belgrom Pedramalho, Uthel'nay) para o voo até lá depois.
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:40-50/shendralas
#levels 45-47
#name 45-47 {zone:2652=Shen'dralas}
#group Magrão Community
#next P:horde/40-50/03-feralas

step
    .se zone,357
    >>|cffffd100Para o norte, até {area:405=Desolace}|r
    >>Novidade do Forever: este guia segue o que os jogadores fizeram em {zone:2652=Shen'dralas}. {zone:2652=Shen'dralas} fica ao sul de {area:405=Desolace}, passando por {area:2657=Valley of Bones}, e não tem rota de voo própria. De {area:1099=Camp Mojache}, siga para o noroeste pela estrada, passando por {area:2577=Dire Maul}, e continue para o norte até {area:405=Desolace}: a estrada sai na borda sul de {area:405=Desolace}.
    .goto 1443,43,96,20
step
    .se !zone,16651
    .se !zone,405
    .se !zone,357
    >>|cffffd100Voe para {area:2408=Shadowprey Village}|r
    >>Novidade do Forever: este guia segue o que os jogadores fizeram em {zone:2652=Shen'dralas}. {zone:2652=Shen'dralas} fica ao sul de {area:405=Desolace}, passando por {area:2657=Valley of Bones}, e não tem rota de voo própria. As missões são para os níveis 41-45. Se vier dos Reinos do Leste, pegue antes o zepelim para {zone:1454=Orgrimmar} (em Grom'gol ou em {zone:1458=Undercity}).
    .fly Shadowprey Village,2408 >>Voe para {area:2408=Shadowprey Village}
step << skip
    .se !zone,16651
    .se !zone,405
    >>|cffffd100Voe para {area:608=Nijel's Point}|r
    >>Novidade do Forever: este guia segue o que os jogadores fizeram em {zone:2652=Shen'dralas}. {zone:2652=Shen'dralas} fica ao sul de {area:405=Desolace}, passando por {area:2657=Valley of Bones}, e não tem rota de voo própria. As missões são para os níveis 41-45. Se vier dos Reinos do Leste, pegue antes o barco de {area:150=Menethil Harbor} para Theramore.
    .fly Nijel's Point,608 >>Voe para {area:608=Nijel's Point}
step
    .se !zone,16651
    >>|cffffd100Entrando em {area:2657=Valley of Bones}|r
    >>Siga para o leste pela borda sul de {area:405=Desolace} (saindo de {area:2408=Shadowprey Village}: passando por {area:606=Gelkis Village}): ali {area:2657=Valley of Bones} se abre para {area:16651=Shen'dralas}.
    .goto 2652,21.2,22.4
step << skip
    .se !zone,16651
    >>|cffffd100Entrando em {area:2657=Valley of Bones}|r
    >>De {area:608=Nijel's Point}, siga para o sul pela estrada no leste de {area:405=Desolace} até {area:604=Magram Village}: logo depois da borda oeste da vila, o caminho sobe para {area:2657=Valley of Bones} e {area:16651=Shen'dralas}.
    .goto 2652,33,5.8
step
    >>|cffffd100{area:2657=Valley of Bones}: Tattered Journal|r
    .goto 2652,27.3,23.95,8,0
    .goto 2652,26.59,27.52,8,0
    .collect 260347,1 >>Colete |cMC_LOOT_Diário em Frangalhos|r (1)
    .accept 93644 >>Aceite Tattered Journal
    .req item=260347
step
    >>|cffffd100O pilar do oeste|r
    .goto 2652,43.44,34.08
    .accept 92914 >>Aceite Strange Pylons
    .req nivel=35
step
    >>|cffffd100{area:16677=Bristleback Retreat}: o pilar do leste|r
    >>Siga para o leste pela estrada do vale até os javaleses de {area:16677=Bristleback Retreat}: o segundo pilar fica na ponta leste do acampamento. Um Devorador de Cadáveres (nível 45, elite) anda por essa estrada: deixe-o passar. Os Cerdas-Brutas (níveis 42-43) atacam ao avistar você; Kog'thug the Brave (elite nível 43) e seus guarda-costas ocupam o lado sul do acampamento.
    .goto 2652,73.2,23.2,20
step
    >>|cffffd100O templo de {zone:2652=Shen'dralas}: o terceiro pilar|r
    >>Siga para o sul até o templo Shen'dralar no coração da zona, mantendo-se a oeste dos guarda-costas de Kog'thug: o terceiro pilar fica lá dentro. Os guardas do templo são neutros: deixe-os em paz.
    .goto 2652,47.6,76.7
    .complete -92914 >>Complete Strange Pylons
step
    >>|cffffd100{area:16678=Evenshade's Overlook}|r
    >>Do templo, siga para o noroeste até o acampamento de Mordent Evenshade no mirante, ao lado do curandeiro espiritual: Tattered Journal é dele, e ele quer saber dos pilares.
    .goto 2652,34.94,46.85
    .turnin -93644 >>Entregue Tattered Journal - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,34.94,46.85
    .turnin -92914 >>Entregue Strange Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,34.94,46.85
    .accept 96010 >>Aceite Fragments of the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .req nivel=35;pre=92914
step
    >>|cffffd100Para o norte, até {area:405=Desolace}|r
    >>Mordent Evenshade quer de volta um fragmento e um estilhaço dos pilares, que estão nas duas aldeias centauras de {area:405=Desolace}: {area:604=Magram Village} fica logo depois da saída norte do vale. Cuidado: se você matou centauros Magram ou Gelkis, os guardas desse clã podem atacar você quando entrar na aldeia dele.
    .goto 1443,64,80.4
step
    >>|cffffd100{area:604=Magram Village}|r
    .goto 1443,68.1,79.2
    .complete -96010,1 >>Colete |cMC_LOOT_Fragmento do Pilar|r (Pylon Fragment)
step
    >>|cffffd100{area:606=Gelkis Village}|r
    >>Para oeste pela borda sul de {area:405=Desolace} até {area:606=Gelkis Village}: o Estilhaço do Pilar fica na ponta sul, vigiado por Guardiões Gelkis (níveis 39-41).
    .goto 1443,36.1,85.6
    .complete -96010,2 >>Colete |cMC_LOOT_Estilhaço do Pilar|r (Pylon Shard)
step
    >>|cffffd100De volta a {area:2657=Valley of Bones}|r
    >>Para leste de novo pela borda sul de {area:405=Desolace}: {area:2657=Valley of Bones} dá acesso a {area:16651=Shen'dralas}.
    .goto 2652,21.2,22.4
step
    >>|cffffd100{area:16678=Evenshade's Overlook}|r
    .goto 2652,35.07,46.23
    .turnin -96010 >>Entregue Fragments of the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,35.07,46.23
    .accept 96018 >>Aceite Powering the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .req nivel=35;pre=96010
step
    >>|cffffd100O templo: o Filtro de Mana|r
    >>Mordent Evenshade manda você buscar o Filtro de Mana, guardado dentro do templo ao lado de Historian Biraxas. Powering the Pylons pede que você colete mana com o Filtro antes de consertar os pilares: com ele na bolsa, você pode interagir com as Fendas de Mana Instáveis, as faíscas de mana flutuantes ao longo de toda a estrada para o norte.
    .goto 2652,45.9,78.2
    .collect 255662,1 >>Colete |cMC_LOOT_Filtro de Mana|r (1)
step
    .se onquest,96018
    .se !done,western-pylon-repaired
    .goto 2652,46.32,42.94
    .collect 255667,4 >>Colete |cMC_LOOT_Cristal de Mana Coalescido|r (4)
step
    #label western-pylon-approach
    .goto 2652,43.9,37,20
step
    #label western-pylon-repaired
    >>|cffffd100O pilar oeste: conserte-o|r
    .goto 2652,43.97,35.59,8,0
    .goto 2652,43.89,35.64,8,0
    .complete -96018,2 >>Use |cMC_LOOT_Pilha de Peças de Pilar|r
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
    .collect 255667,4 >>Colete |cMC_LOOT_Cristal de Mana Coalescido|r (4)
step
    >>|cffffd100{area:16677=Bristleback Retreat}: conserte o pilar leste|r
    .goto 2652,73.4,23.91
    .complete -96018,3 >>Use |cMC_LOOT_Pilha de Peças de Pilar|r
    .use 271882
step
    >>|cffffd100{area:16678=Evenshade's Overlook}|r
    >>Volte para o oeste pela estrada do vale e depois para o sul até Mordent Evenshade. A Brief History Lesson pede que você o escute: fale com ele mais uma vez e depois entregue a missão.
    .goto 2652,35.21,46.57
    .turnin -96018 >>Entregue Powering the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,35.21,46.57
    .accept 93016 >>Aceite A Brief History Lesson - |cMC_FRIENDLY_Mordent Evenshade|r
    .req pre=96018
    .goto 2652,35.21,46.57
    .complete -93016,1 >>Fale com |cMC_FRIENDLY_Mordent Evenshade|r |cff9a9a9a(Mordent Evenshade: escute-o)|r
    .goto 2652,35.21,46.57
    .turnin -93016 >>Entregue A Brief History Lesson - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,35.21,46.57
    .accept 93394 >>Aceite Meeting the Magister - |cMC_FRIENDLY_Mordent Evenshade|r
    .req nivel=37;pre=93016
step
    .se has,259461,1
    .se turnedin,93016
    >>|cffffd100Liranne|r
    >>Um Espreitador deixou cair um Partially Digested Collar: Liranne, ao norte do templo, sabe de quem era.
    .accept 93568 >>Aceite Partially Digested Collar
    .req item=259461
    .goto 2652,47.27,65.72
    .turnin -93568 >>Entregue Partially Digested Collar - |cMC_FRIENDLY_Liranne|r
step
    >>|cffffd100O templo: Magister Kirandis|r
    >>Magister Kirandis espera dentro do templo. Depois, Mithera, no lado leste do templo, tem trabalho em Forlorn Gardens.
    .goto 2652,47.29,76.4
    .turnin -93394 >>Entregue Meeting the Magister - |cMC_FRIENDLY_Magister Kirandis|r
    .goto 2652,53.05,76.07
    .accept 93341 >>Aceite Forlorn Gardens - |cMC_FRIENDLY_Mithera|r
    .req nivel=35;pre=93394
step
    >>|cffffd100Forlorn Gardens: o pedestal|r
    >>A leste do templo, Forlorn Gardens ficaram selvagens, e as plantas atacam à primeira vista. Examine o pedestal na ponta sul dos jardins.
    .goto 2652,70.3,79.7
    .complete -93341 >>Complete Forlorn Gardens
step
    >>|cffffd100Mithera|r
    .goto 2652,53.49,76.1
    .turnin -93341 >>Entregue Forlorn Gardens - |cMC_FRIENDLY_Mithera|r
    .goto 2652,53.49,76.1
    .accept 93362 >>Aceite What They've Done to My Peonies - |cMC_FRIENDLY_Mithera|r
    .req nivel=35;pre=93341
    .goto 2652,53.49,76.1
    .accept 93594 >>Aceite Word of the Woods - |cMC_FRIENDLY_Mithera|r
    .req nivel=35;pre=93341
step
    >>|cffffd100Forlorn Gardens|r
    >>Rosas Rebeldes e Tulipas Terríveis crescem por todos os jardins; os Malmequeres Malévolos ficam na parte norte. Woodwyrd, o arvoroso no meio dos jardins, tem um pedido próprio que precisa de água de {area:2100=Maraudon}, uma masmorra: este guia o deixa de lado. Os Shen'dralar que andam pelos jardins são neutros, como os guardas do templo: deixe-os em paz e puxe as flores para longe deles.
    .goto 2652,64.73,74.47
    .complete -93362,1 >>Mate |cMC_ENEMY_Rowdy Rose|r
    .goto 2652,65.5,73.6,40,0
    .goto 2652,61.9,77.7,40,0
    .goto 2652,68.5,78.1,40,0
    .goto 2652,67.8,69.7,40,0
    .goto 2652,71.3,73.1,40,0
    .goto 2652,66.8,64.3,40,0
    .complete -93362,2 >>Mate |cMC_ENEMY_Terrible Tulip|r
    .goto 2652,66.55,68.17,38,0
    .goto 2652,65.6,60.5,40,0
    .complete -93362,3 >>Mate |cMC_ENEMY_Malevolent Marigold|r
    .goto 2652,69.34,71.6
    .turnin -93594 >>Entregue Word of the Woods - |cMC_FRIENDLY_Woodwyrd|r
step
    >>|cffffd100Mithera|r
    >>Historian Biraxas, dentro do templo, tem uma tarefa para você agora que conheceu Magister Kirandis: o coração de um Decrepit Pylon Protector (42-43, não elite), um pouco de volta pela estrada ao norte.
    .goto 2652,53.49,76.1
    .turnin -93362 >>Entregue What They've Done to My Peonies - |cMC_FRIENDLY_Mithera|r
    .goto 2652,46.07,78.03
    .accept 99257 >>Aceite A Heart of Crystal - |cMC_FRIENDLY_Historian Biraxas|r
    .req nivel=35;pre=93394
step
    >>|cffffd100A Heart of Crystal|r
    .goto 2652,43.97,35.59,8,0
    .goto 2652,43.89,35.64,8,0
    .complete -99257,1 >>Colete |cMC_LOOT_Coração de Cristal Esgotado|r
step
    >>|cffffd100Historian Biraxas|r
    .goto 2652,46.07,78.03
    .turnin -99257 >>Entregue A Heart of Crystal - |cMC_FRIENDLY_Historian Biraxas|r
step
    .se group
    .se turnedin,99257
    >>|cffffd100Mana Mania|r
    .goto 2652,46.07,78.03
    .accept 99258 >>Aceite Mana Mania - |cMC_FRIENDLY_Historian Biraxas|r
    .req nivel=35;pre=99257
    .goto 2652,53.1,83,40,0
    .goto 2652,58.1,79,40,0
    .goto 2652,63.6,71.4,40,0
    .goto 2652,64.4,56.6,40,0
    .goto 2652,54.2,50.6,40,0
    .goto 2652,45.69,55.69,15,0
    .goto 2652,42.9,45.6,40,0
    .goto 2652,37.92,52.79,15,0
    .complete -99258,1 >>Mate |cMC_ENEMY_Nascent Pylon Protector|r
    .goto 2652,46.07,78.03
    .turnin -99258 >>Entregue Mana Mania - |cMC_FRIENDLY_Historian Biraxas|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step << skip
    #completewith next
    >>|cffffd100De volta à sua rota|r
    >>{zone:2652=Shen'dralas} concluída. Seu guia de {zone:1444=Feralas} continua daqui: volte para o norte pelo {area:2657=Valley of Bones}, para oeste pela borda sul de {area:405=Desolace} e para o sul até {zone:1444=Feralas}, até o cais na {area:1108=Forgotten Coast}, de onde o barco atravessa para {area:1116=Feathermoon Stronghold}.
]===])

MagraoRegisterGuide("pt", [===[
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
    >>A partir do mestre de voo: Cleft of Shadow, depois a Ruela, depois Valley of Honor.
    .goto 1454,49.46,50.4
    .turnin -3121 >>Entregue Um pedido estranho - |cMC_FRIENDLY_Neeru Cortafogo|r
    .goto 1454,49.61,50.41
    .accept 3122 >>Aceite Fale novamente com Mandingueiro Uzer'i. - |cMC_FRIENDLY_Neeru Cortafogo|r
    .req nivel=40;pre=3121
    .goto 1454,56.26,46.8
    .turnin -7732 >>Entregue O relatório dos Zukk'ash - |cMC_FRIENDLY_Zilzibin Tamborleiro|r
    .goto 1454,59.24,36.99
    .accept 649 >>Aceite Recuperando suco gami - |cMC_FRIENDLY_Dran Droffers|r |cff9a9a9a(Dran Droffers, no Drag)|r
    .req nivel=42
    .goto 1454,59.36,36.84
    .turnin -649 >>Entregue Recuperando suco gami
    .goto 1454,59.36,36.84
    .accept 650 >>Aceite Recuperando suco gami
    .req nivel=42;pre=649
    .goto 1454,74.9,34.28
    .turnin -2976 >>Entregue Uma temível descoberta - |cMC_FRIENDLY_Belgrom Pedramalho|r
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se onquest,3002
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,39.1,86.19
    .turnin -3002 >>Entregue O orbe Gordunni - |cMC_FRIENDLY_Uthel'nay|r
step << Paladin/Druid
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step << Paladin/Druid
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    .goto 1456,76.88,27.24 << Druid
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Treine suas magias de classe
step << Paladin/Druid
    .se onquest,3122
    >>|cffffd100Voe para {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Voe para {area:1099=Camp Mojache}
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se onquest,3122
    >>|cffffd100Voe para {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Voe para {area:1099=Camp Mojache}
step
    .se onquest,3122
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.4,43.49
    .turnin -3122 >>Entregue Fale novamente com Mandingueiro Uzer'i. - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3123 >>Aceite O teste do recipiente - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .req nivel=40;pre=3122
    .goto 1444,74.35,43.63
    .accept 3128 >>Aceite Caçadores de matérias-primas perdidas - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .req nivel=40;pre=3122
step
    .se !zone,357
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100Voe para {area:496=Brackenwall Village}|r
    .fly Brackenwall Village,496 >>Voe para {area:496=Brackenwall Village}
step
    .se zone,357
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100Voe para {area:496=Brackenwall Village}|r
    .fly Brackenwall Village,496 >>Voe para {area:496=Brackenwall Village}
step
    #label brackenwall
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Lorde Supremo Mok'Morokk, Tharg e Draz'Zilb (no subterrâneo) ficam na vila; as missões deles são para {area:511=Wyrmbog}, nesta ida.
    .goto 1445,36.19,31.49
    .accept 1166 >>Aceite As preocupações do lorde supremo - |cMC_FRIENDLY_Lorde Supremo Mok'Morokk|r
    .req nivel=38
    .goto 1445,37.27,31.38
    .accept 1168 >>Aceite O exército dos dragões negros - |cMC_FRIENDLY_Tharg|r
    .req nivel=38
    .goto 1445,37.07,32.98
    .accept 1169 >>Aceite Identificando a ninhada - |cMC_FRIENDLY_Draz'Zilb|r |cff9a9a9a(Draz'Zilb, no subterrâneo)|r
    .req nivel=38
step
    .se onquest,625
    >>|cffffd100{zone:1445=Dustwallow Marsh}|r
    .goto 1445,31.1,66.1,20
step
    .se onquest,625
    >>|cffffd100O Pergaminho Mofado|r
    >>Cavalgue para o sudoeste até o Pergaminho Mofado.
    .goto 1445,31.05,66.04
    .turnin -625 >>Entregue Charada do Cortello - |cMC_FRIENDLY_Pergaminho Mofado|r
step
    >>|cffffd100Lamaroda|r
    >>Para sudeste a partir de Pergaminho Mofado até Lamaroda, o acampamento goblin na borda oeste de {area:511=Wyrmbog}: Drazzit Dripvalve e Gizzix Grimegurgle ficam juntos no acampamento. Os dragonetes, escamas e Rabo-de-serpe deles vêm na mesma volta por {area:511=Wyrmbog} que as missões da Aldeia Muralha Verde.
    .goto 1445,40.91,75.67
    .accept 98205 >>Aceite Whelps are the Worst! - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .req nivel=39
    .goto 1445,40.91,75.67
    .accept 98215 >>Aceite Dragon Scales, Post Burnt Tails - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .req nivel=39
    .goto 1445,40.91,75.67
    .accept 98231 >>Aceite Active Ingredient - |cMC_FRIENDLY_Gizzix Grimegurgle|r
    .req nivel=39
step
    >>|cffffd100{area:510=The Dragonmurk}: vá matando estes pelo caminho|r
    >>Para leste por {area:511=Wyrmbog}: os batedores Juba-de-fogo e caudas-de-cinza rondam a borda norte com os filhotes e dragonetes abrasadores; os quebra-escamas guardam as cavernas dos dragões mais a sudeste. O rapé, o grogue e o cofre de Mok'Morokk ficam nos acampamentos dos draconianos. Rabo-de-serpe cresce no brejo logo a leste de Lamaroda.
    .goto 1445,42.4,75.2,40,0
    .goto 1445,45,75.2,40,0
    .goto 1445,43.2,81.2,40,0
    .goto 1445,48,81.8,40,0
    .goto 1445,51,71.6,40,0
    .goto 1445,49.2,69,40,0
    .goto 1445,45,67.7,40,0
    .goto 1445,44.9,65,40,0
    .complete -1168,2 >>Mate |cMC_ENEMY_Cauda Cinza Flamigrenha|r
    .goto 1445,37.85,68.23,40,0
    .goto 1445,49.7,75,40,0
    .goto 1445,53.6,72.5,40,0
    .goto 1445,57,77.4,40,0
    .goto 1445,54.4,83,40,0
    .complete -1168,3 >>Mate |cMC_ENEMY_Escamorte Flamigrenha|r
    .goto 1445,37.8,68,40,0
    .goto 1445,39.1,66.2,40,0
    .goto 1445,39.4,64.7,40,0
    .goto 1445,40.6,66,40,0
    .goto 1445,44.1,65.2,40,0
    .goto 1445,45.7,66.1,40,0
    .goto 1445,44.8,67.8,40,0
    .goto 1445,47.8,66.6,40,0
    .complete -1168,1 >>Mate |cMC_ENEMY_Batedor Flamigrenha|r |cff9a9a9a(Batedor Flamigrenha anda por {area:510=The Dragonmurk}: procure dentro do círculo no mapa)|r
    .goto 1445,36.6,69.6
    .complete -1166,3 >>Colete |cMC_LOOT_Cofre de Mok'Morokk|r (Cofre de Mok'Morokk) |cff9a9a9a(No subterrâneo)|r
    .goto 1445,37.6,74.1,40,0
    .goto 1445,40.36,70.5,40,0
    .goto 1445,41.3,73.6,40,0
    .goto 1445,41.6,75.2,40,0
    .goto 1445,42.2,76.8,40,0
    .goto 1445,41.8,79.3,40,0
    .goto 1445,42.8,81.3,40,0
    .goto 1445,44.3,81.5,40,0
    .complete -1169,1 >>Colete |cMC_LOOT_Língua Calcinante|r (Dragonete Carbonizante, Dragonete Calcinante)
    .goto 1445,37.6,74.1,40,0
    .goto 1445,40.2,70.6,40,0
    .goto 1445,39.8,68.9,40,0
    .goto 1445,42.98,68.96,24,0
    .goto 1445,45,68.7,40,0
    .goto 1445,46.3,67.4,40,0
    .goto 1445,47.7,66.7,40,0
    .goto 1445,49.3,69.4,40,0
    .complete -1169,2 >>Colete |cMC_LOOT_Coração Calcinante|r (Dragonete Carbonizante, Dragonete Calcinante)
    .goto 1445,38.7,65.6
    .complete -1166,2 >>Colete |cMC_LOOT_Beberagem de Mok'Morokk|r (Beberagem de Mok'Morokk)
    .goto 1445,44.5,66
    .complete -1166,1 >>Colete |cMC_LOOT_Rapé de Mok'Morokk|r (Rapé de Mok'Morokk)
    .goto 1445,46,81.35,40,0
    .goto 1445,47.83,78.5,23,0
    .goto 1445,47.83,81.96,33,0
    .goto 1445,44.36,77.82,22,0
    .complete -98231,1 >>Colete |cMC_LOOT_Rabo-de-serpe|r (Wyrmtail)
    .goto 1445,44.6,78.2,40,0
    .goto 1445,42.1,77.4,40,0
    .goto 1445,41.8,79.7,40,0
    .goto 1445,42.7,81.9,40,0
    .goto 1445,46.4,83.4,40,0
    .goto 1445,48.3,81,40,0
    .goto 1445,49.8,72.2,40,0
    .goto 1445,51.7,67.8,40,0
    .complete -98205,1 >>Mate |cMC_ENEMY_Dragonete Calcinante|r
    .goto 1445,44.9,78.7,40,0
    .goto 1445,46.49,77.3,16,0
    .goto 1445,48.4,78.4,40,0
    .goto 1445,45.96,83.3,38,0
    .goto 1445,42,79.7,40,0
    .goto 1445,41.7,77,40,0
    .goto 1445,42.4,75.2,40,0
    .goto 1445,41.8,70.4,40,0
    .complete -98205,2 >>Mate |cMC_ENEMY_Dragonete Carbonizante|r
    .goto 1445,44.83,75.81,35,0
    .goto 1445,42.3,76,40,0
    .goto 1445,41.7,73.6,40,0
    .goto 1445,41.9,79,40,0
    .goto 1445,44.21,80.84,40,0
    .goto 1445,48.4,80.8,40,0
    .goto 1445,49.7,72.2,40,0
    .goto 1445,51.7,67.8,40,0
    .complete -98215,1 >>Colete |cMC_LOOT_Escama de Dragão Negro Caída|r (Dragonete Calcinante)
step
    >>|cffffd100Lamaroda|r
    >>Volte a Lamaroda antes de cavalgar para o norte.
    .goto 1445,40.91,75.67
    .turnin -98205 >>Entregue Whelps are the Worst! - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .goto 1445,40.91,75.67
    .turnin -98215 >>Entregue Dragon Scales, Post Burnt Tails - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .goto 1445,40.91,75.67
    .turnin -98231 >>Entregue Active Ingredient - |cMC_FRIENDLY_Gizzix Grimegurgle|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Volte para o norte até Muralha Verde.
    .goto 1445,37.07,32.98
    .turnin -1169 >>Entregue Identificando a ninhada - |cMC_FRIENDLY_Draz'Zilb|r
    .goto 1445,37.07,32.98
    .accept 1170 >>Aceite A linhagem de Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .req nivel=38;pre=1169
    .goto 1445,37.27,31.38
    .turnin -1168 >>Entregue O exército dos dragões negros - |cMC_FRIENDLY_Tharg|r
    .goto 1445,36.19,31.49
    .turnin -1170 >>Entregue A linhagem de Onyxia - |cMC_FRIENDLY_Lorde Supremo Mok'Morokk|r
    .goto 1445,36.19,31.49
    .accept 1171 >>Aceite A linhagem de Onyxia - |cMC_FRIENDLY_Lorde Supremo Mok'Morokk|r
    .req nivel=38;pre=1170
    .goto 1445,36.19,31.49
    .turnin -1166 >>Entregue As preocupações do lorde supremo - |cMC_FRIENDLY_Lorde Supremo Mok'Morokk|r
    .goto 1445,37.07,32.98
    .turnin -1171 >>Entregue A linhagem de Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .goto 1445,37.07,32.98
    .accept 1172 >>Aceite A linhagem de Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .req nivel=38;pre=1171
step
    >>|cffffd100Ovos de Onyxia|r
    >>Os Ovos de Onyxia ficam nas cavernas dos dragões no sudeste de {area:511=Wyrmbog}, guardados pelos Escamortes; esmague cinco.
    .goto 1445,48.38,75.96,8,0
    .goto 1445,48.46,73.62,8,0
    .goto 1445,52.26,83.92,8,0
    .goto 1445,53.56,72.51,8,0
    .goto 1445,56.01,81.9,8,0
    .goto 1445,56.65,75.41,8,0
    .complete -1172,1 >>Interaja com |cMC_PICK_Ovo de Onyxia|r
step
    .se onquest,1261
    .goto 1445,54.2,64
    .complete -1261,1 >>Colete |cMC_LOOT_Pingente Adornado|r (Rastejante Conchalodo, Estalador Conchalodo, Tenaz Conchalodo)
step
    .se !group
    .se level,<,45.37
    >>|cffffd100Nível 45.37|r
    >>O desafio de Lorde Supremo Mok'Morokk, de volta em Muralha Verde, pede um grupo de três. Sozinho, mate os Batedores Flamigrenha aqui na borda norte de {area:511=Wyrmbog} até o nível 45.37 antes de voltar para o norte, para não precisar descer de novo. Ou, em grupo, faça a masmorra {area:978=Zul'Farrak}.
    .goto 1445,37.8,68,40,0
    .goto 1445,40.6,66,40,0
    .goto 1445,44.1,65.2,40,0
    .goto 1445,47.8,66.6,40,0
    .goto 1445,50.7,71.8,40,0
    .goto 1445,47,77.8,40,0
    .goto 1445,44.9,75.1,40,0
    .goto 1445,41.6,73.2,40,0
    .xp 45.37 >>Alcance o nível 45 |cff9a9a9a(mate Batedor Flamigrenha até subir)|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Volte para o norte até Muralha Verde.
    .goto 1445,37.07,32.98
    .turnin -1172 >>Entregue A linhagem de Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .goto 1445,35.21,30.55
    .turnin -1261 >>Entregue Assim falou Marg - |cMC_FRIENDLY_Nazir Piquessangue|r
    .goto 1445,35.21,30.55
    .accept 1262 >>Aceite Apresente-se a Zor - |cMC_FRIENDLY_Nazir Piquessangue|r
    .req nivel=30;pre=1261
step
    .se group
    >>|cffffd100Desafie o lorde supremo Mok'Morokk|r
    >>São monstros elite: vale a pena formar grupo, procure gente para ir junto. Desafie o lorde supremo Mok'Morokk pede um grupo de 3. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros. Lorde Supremo Mok'Morokk é elite: melhor ir em grupo. Bata nele até ele pedir arrego e depois fale com Draz'Zilb.
    .goto 1445,36.19,31.49
    .accept 1173 >>Aceite Desafie o lorde supremo Mok'Morokk - |cMC_FRIENDLY_Lorde Supremo Mok'Morokk|r
    .req nivel=38;pre=1172
    .complete -1173 >>Complete Desafie o lorde supremo Mok'Morokk
    .goto 1445,37.07,32.98
    .turnin -1173 >>Entregue Desafie o lorde supremo Mok'Morokk - |cMC_FRIENDLY_Draz'Zilb|r
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/40-50/04-tanaris
#levels 47-49
#name 47-49 {zone:1446=Tanaris} & {zone:1427=Searing Gorge}
#group Magrão Community
#next P:horde/40-50/05-the-hinterlands

step
    .se zone,15
    >>|cffffd100Voar para {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Voe para {area:976=Gadgetzan}
step
    .se !zone,15
    .se !zone,440
    >>|cffffd100Voar para {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Voe para {area:976=Gadgetzan}
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>O voo pousa ao lado de Tran'rek. Pegue as missões da cidade antes de cavalgar para oeste até {area:979=Sandsorrow Watch}.
    .goto 1446,51.5,26.73
    .accept 3362 >>Aceite Vale Moitagulhas - |cMC_FRIENDLY_Tran'rek|r |cff9a9a9a(Tran'rek, ao lado do mestre de mantícoras)|r
    .req nivel=45
    .goto 1446,52.74,27.44
    .accept 5863 >>Aceite O Complexo Dunamalho - |cMC_FRIENDLY_Andi Lynn|r
    .req nivel=44
    .goto 1446,52.31,28.36
    .turnin -243 >>Entregue Trabalho de campo - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .goto 1446,52.31,28.36
    .accept 379 >>Aceite Mate a sede - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .req nivel=38;pre=243
    .goto 1446,52.43,27.92
    .home 976 >>Defina sua Pedra de Regresso: {area:976=Gadgetzan}
    .goto 1446,51.74,28.61
    .accept 2605 >>Aceite O goblin sedento - |cMC_FRIENDLY_Marin Nublacuca|r
    .req nivel=44
step
    .se !onquest,992
    .se !turnedin,992
    >>|cffffd100Topógrafo Sênior Secamolha|r
    >>Você perdeu isto na visita anterior da rota a esta região: vem primeiro agora. É rápido e abre as missões seguintes.
    .goto 1446,50.18,27.49
    .accept 992 >>Aceite Levantamento das águas de Geringontzan - |cMC_FRIENDLY_Topógrafo Sênior Secamolha|r
    .req nivel=38
step
    >>|cffffd100{zone:1446=Tanaris}|r
    .goto 1446,39,29,20
step
    >>|cffffd100{area:979=Sandsorrow Watch}|r
    >>A oeste de Geringontzan, use o Treco de Coleta Vazio junto ao poço d'água no acampamento troll.
    .goto 1446,39,29.2
    .complete -992,1 >>Use |cMC_LOOT_Treco de Coleta Vazio|r
    .use 8584
    .goto 1446,39,29.2
    .complete -992,1 >>Colete |cMC_LOOT_Treco de Coleta Cheio|r (Poço do Posto Silitriste)
step
    >>|cffffd100Topógrafo Sênior Secamolha|r
    >>De volta a leste, até Secamolha, no lado oeste de {area:976=Gadgetzan}; Marlon Catarrebite fica ao sul dali.
    .goto 1446,50.18,27.49
    .turnin -992 >>Entregue Levantamento das águas de Geringontzan - |cMC_FRIENDLY_Topógrafo Sênior Secamolha|r
    .goto 1446,50.18,27.49
    .accept 82 >>Aceite Investigação no Covil Nóxio - |cMC_FRIENDLY_Topógrafo Sênior Secamolha|r
    .req nivel=39;pre=992
step
    >>|cffffd100Marlon Catarrebite|r
    >>Para oeste pela estrada do sul; Marlon Catarrebite acampa junto às ruínas no {area:1938=Broken Pillar}. Equipe o Detector de Gahz'ridian dele: ele mostra os ornamentos enterrados, aqui e em volta do {area:983=Dunemaul Compound}.
    .goto 1446,52.65,45.87
    .accept 3161 >>Aceite Gahz'ridian - |cMC_FRIENDLY_Marlon Catarrebite|r
    .req nivel=43
step
    >>|cffffd100Ornamentos de Gahz'ridian|r
    .goto 1446,52.3,45.3
    .complete -3161,1 >>Colete |cMC_LOOT_Ornamento de Gahz'ridian|r (Gahz'ridian)
step
    >>|cffffd100{area:982=The Noxious Lair}|r
    >>A oeste, os insetos Centiparte enxameiam em volta das colmeias; qualquer um deixa cair os pedaços. Cuidado: os Enxameadores Centiparte soltam Enxame Silitídeo dentro e fora de combate, o que traz bichinhos que interrompem você. Os Saqueadores das Areias são nível 49-50: fique com os Operários e Escavadores.
    .goto 1446,35.2,43.1,40,0
    .goto 1446,35.6,44.8,15,0
    .goto 1446,33.7,42.1,40,0
    .goto 1446,34.6,45.4,19,0
    .goto 1446,36.1,39.5,15,0
    .goto 1446,34.3,40,40,0
    .goto 1446,33.2,45,20,0
    .goto 1446,34,46.6,37,0
    .complete -82,1 >>Colete |cMC_LOOT_Pedaços de Inseto Centiparte|r (Trabalhador Centiparte, Escavador Centiparte, Arrasareias Centiparte)
step
    >>|cffffd100O Complexo Dunamalho|r
    .goto 1446,38.8,52.2,40,0
    .goto 1446,40.6,51.4,40,0
    .goto 1446,40.3,54.3,40,0
    .goto 1446,40.7,57.3,40,0
    .goto 1446,42.7,55.4,40,0
    .goto 1446,42.4,53.1,40,0
    .goto 1446,37.9,57.6,40,0
    .goto 1446,41,71.2,40,0
    .complete -5863,1 >>Mate |cMC_ENEMY_Brutamontes Dunamalho|r
    .goto 1446,39.9,51.2,40,0
    .goto 1446,38.6,53,40,0
    .goto 1446,40.3,54.2,40,0
    .goto 1446,42.2,53.3,40,0
    .goto 1446,40.6,57.2,40,0
    .goto 1446,38.2,57.3,40,0
    .goto 1446,38.1,59.4,40,0
    .goto 1446,45.9,65.5,40,0
    .complete -5863,2 >>Mate |cMC_ENEMY_Impositor Dunamalho|r
    .goto 1446,41.5,57.8
    .complete -5863,3 >>Mate |cMC_ENEMY_Gor'marok, o Assolador|r |cff9a9a9a(No subterrâneo)|r
step
    >>|cffffd100Vale Moitagulhas: vá matando estes pelo caminho|r
    .goto 1446,29.2,66.1,40,0
    .goto 1446,28.57,64.02,30,0
    .goto 1446,30.7,67.3,15,0
    .goto 1446,27.9,68.5,37,0
    .complete -2605,1 >>Colete |cMC_LOOT_Glândula de Orvalho Cheia|r (Coletor de Orvalho Moitagulhas)
step
    >>|cffffd100Tuga|r
    >>Tuga, uma tartaruguinha, vaga pela borda oeste de Vale Moitagulhas entre vários pontos: a seta vai de um para o outro até você encontrá-la. Deixe os Cardos (48-50) em paz.
    .goto 1446,28.59,67.38
    .accept 1560 >>Aceite A missão de Tuga - |cMC_FRIENDLY_Tuga|r
    .req nivel=40
step
    >>|cffffd100Escolta de Tuga|r
    >>Acompanhe Tuga até a esposa dele, Tarta, em {area:977=Steamwheedle Port}, para nordeste pelo deserto: fique perto, vá devagar por ele e afaste o que o atacar. Não monte nem use a Pedra de Regresso fora do alcance dele. Yeh'kinya também fica no porto.
    .goto 1446,66.58,25.67
    .complete -1560 >>Complete A missão de Tuga
step
    >>|cffffd100{area:977=Steamwheedle Port}|r
    .goto 1446,66.48,25.73
    .turnin -1560 >>Entregue A missão de Tuga - |cMC_FRIENDLY_Tarta|r
step
    .se complete,3520
    >>|cffffd100Yeh'kinya|r
    .goto 1446,66.91,22.36
    .turnin -3520 >>Entregue Espíritos guinchadores - |cMC_FRIENDLY_Yeh'kinya|r
step
    >>|cffffd100Mate a sede|r
    >>Cuidado: os Magos das Sombras (nível 42-43) invocam um Emissário do Caos fora de combate e atacam com Imolar e {spell:686=Shadow Bolt}. Os Ladrões podem desarmar você, os Ladinos andam furtivos e os Assassinos usam Executar quando você está com 20% de vida ou menos.
    .goto 1446,60,23.4
    .complete -379,1 >>Colete |cMC_LOOT_Bolsa de Água do Errante|r (Ladrão Errante, Bandido Errante)
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -379 >>Entregue Mate a sede - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    >>Guarde a Modelo 4711-KTC Fonte de Energia que Silvadágua deu a você: ela inicia Amostras de campo de Tanaris, com um cronômetro de duas horas, então use-a na volta para o norte, saindo da colmeia de Anilhacido.
step
    .se complete,5863
    >>|cffffd100Andi Lynn|r
    .goto 1446,52.74,27.44
    .turnin -5863 >>Entregue O Complexo Dunamalho - |cMC_FRIENDLY_Andi Lynn|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,51.74,28.61
    .turnin -2605 >>Entregue O goblin sedento - |cMC_FRIENDLY_Marin Nublacuca|r
    .goto 1446,51.74,28.61
    .accept 2606 >>Aceite Gosto não se discute - |cMC_FRIENDLY_Marin Nublacuca|r
    .req nivel=44;pre=2605
    .goto 1446,51.02,26.91
    .turnin -2606 >>Entregue Gosto não se discute - |cMC_FRIENDLY_Sguisha|r
    .goto 1446,51.02,26.91
    .accept 2641 >>Aceite O Ingrediente Secreto de Sguisha - |cMC_FRIENDLY_Sguisha|r |cff9a9a9a(a Tragão Violeta cresce em {zone:1425=Hinterlands}, por volta do nível 48)|r
    .req nivel=44;pre=2606
    .goto 1446,50.88,26.96
    .turnin -82 >>Entregue Investigação no Covil Nóxio - |cMC_FRIENDLY_Alquimista Almofarrista|r
    .goto 1446,50.18,27.49
    .accept 10 >>Aceite Um sonho de voltar vivo pra cidade - |cMC_FRIENDLY_Topógrafo Sênior Secamolha|r
    .req nivel=39;pre=82
step
    >>|cffffd100Marlon Catarrebite|r
    .goto 1446,52.65,45.87
    .turnin -3161 >>Entregue Gahz'ridian - |cMC_FRIENDLY_Marlon Catarrebite|r
step
    >>|cffffd100O equipamento de Anilhacido|r
    >>Mais ao sul, o aparelho do Topógrafo Júnior Anilhacido está na boca de uma colmeia Centiparte. Cuidado: um inseto guarda o aparelho. Muitos insetos patrulham os túneis, alguns de nível 50, então as lutas costumam trazer bicho a mais.
    .goto 1446,56,71.2
    .complete -10,1 >>Colete |cMC_LOOT_Aparelho de Inspeção do Anilhacido|r (Aparelho de Inspeção do Anilhacido) |cff9a9a9a(No subterrâneo)|r
step
    >>|cffffd100OOX-17/TN|r
    >>Só com o sinalizador de socorro: o OOX-17/TN fica a sudeste da colmeia do Anilhacido. Escolte-o para o norte até {area:977=Steamwheedle Port}; a recompensa fica com Olhatorto, em {area:35=Booty Bay}. Cuidado: a escolta tem duas emboscadas. Três escorpídeos de nível 47 atacam perto do começo. Perto do fim, junto à praia, três humanos Errantes atacam: um mago e dois assassinos, por volta do nível 44.
    .goto 1446,60.16,64.66
    .turnin -351 >>Entregue Encontre OOX-17/TN! - |cMC_FRIENDLY_Robô Teleguiado OOX-17/TN|r
    .req pronta=1
step
    >>|cffffd100Amostras de campo de Tanaris|r
    >>De volta ao norte, logo ao sul de {area:976=Gadgetzan}, use Modelo 4711-KTC Fonte de Energia agora: o cronômetro de duas horas começa. As Hienas Pata-de-bolha (Hiena Patapústula), os Basiliscos Pele-de-vidro (Basilisco Silicouro) e os Caçadores Escorpídeos (Caçador Escorpídeo) dividem as dunas aqui. Cada um pode soltar uma amostra não testada: use-a, e ela passa como aceitável ou se perde. Continue matando até ter oito de cada.
    .accept 654 >>Aceite Amostras de campo de Tanaris |cff9a9a9a(Use a Modelo 4711-KTC Fonte de Energia)|r
    .req nivel=38;pre=379;item=8524
    .goto 1446,52.6,32.2
    .complete -654,2 >>Colete |cMC_LOOT_Amostra Aceitável de Hiena|r
    .goto 1446,51.73,36.65,40,0
    .goto 1446,53.55,39.9,37,0
    .complete -654,1 >>Colete |cMC_LOOT_Amostra Aceitável de Basilisco|r
    .goto 1446,49.86,34.47,37,0
    .goto 1446,47.4,40.17,40,0
    .complete -654,3 >>Colete |cMC_LOOT_Amostra Aceitável de Escorpídeo|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -654 >>Entregue Amostras de campo de Tanaris - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r
    .goto 1446,52.31,28.36
    .accept 864 >>Aceite Fale novamente com a Boticária Zilda - |cMC_FRIENDLY_Engenheiro-chefe Silvadágua|r |cff9a9a9a(para Boticária Zilda na {zone:1458=Undercity}, por volta do nível 52)|r
    .req nivel=38;pre=654
    .goto 1446,50.18,27.49
    .turnin -10 >>Entregue Um sonho de voltar vivo pra cidade - |cMC_FRIENDLY_Topógrafo Sênior Secamolha|r
    .goto 1446,50.18,27.49
    .accept 110 >>Aceite Análise de pedaços de inseto - |cMC_FRIENDLY_Topógrafo Sênior Secamolha|r
    .req nivel=39;pre=10
    .goto 1446,50.88,26.96
    .turnin -110 >>Entregue Análise de pedaços de inseto - |cMC_FRIENDLY_Alquimista Almofarrista|r
    .goto 1446,50.88,26.96
    .accept 113 >>Aceite Análise de pedaços de inseto - |cMC_FRIENDLY_Alquimista Almofarrista|r
    .req nivel=39;pre=110
    .goto 1446,50.18,27.49
    .turnin -113 >>Entregue Análise de pedaços de inseto - |cMC_FRIENDLY_Topógrafo Sênior Secamolha|r
    .goto 1446,50.18,27.49
    .accept 32 >>Aceite A ascensão dos silitídeos - |cMC_FRIENDLY_Topógrafo Sênior Secamolha|r |cff9a9a9a(para Zilzibin Tamborleiro em {zone:1454=Orgrimmar}, por volta do nível 50)|r
    .req nivel=39;pre=113
step
    >>|cffffd100Barco para {area:16727=Powderfuse Port}|r
    .goto 1446,67.6,23.1,20
step
    >>|cffffd100Rumo a {zone:1427=Searing Gorge}|r
    .goto 1427,76.6,56.7,20
step
    >>|cffffd100{zone:1427=Searing Gorge}|r
    .goto 1427,65.6,62.2,20
step
    >>|cffffd100O {area:247=Grimesilt Dig Site}|r
    .goto 1427,65.68,62.08
    .accept 4449 >>Aceite Calça arriada! - |cMC_FRIENDLY_Banheiro de Madeira|r |cff9a9a9a(a Banheiro de Madeira)|r
    .req nivel=43
    .goto 1427,62.86,60.81,32,0
    .goto 1427,69.37,34.02,25,0
    .complete -4449,1 >>Mate |cMC_ENEMY_Geólogo Ferro Negro|r
    .goto 1427,62.54,60.7,27,0
    .goto 1427,64.06,50.91,15,0
    .goto 1427,66,45.1,40,0
    .goto 1427,69.1,33.4,40,0
    .goto 1427,47.2,43.7,40,0
    .goto 1427,40.8,42.7,40,0
    .goto 1427,35.6,42,40,0
    .goto 1427,37,31.6,40,0
    .complete -4449,2 >>Colete |cMC_LOOT_Seda|r (Geólogo Ferro Negro, Moldaço Ferro Negro, Vigia Ferro Negro)
    .goto 1427,65.4,61.95
    .turnin -4449 >>Entregue Calça arriada! - |cMC_FRIENDLY_Banheiro de Madeira|r
step
    >>|cffffd100{zone:1427=Searing Gorge}|r
    .goto 1427,37.7,26.5,20
step
    >>|cffffd100{area:1446=Thorium Point}|r
    >>Cavalgue para noroeste atravessando a garganta; {area:1446=Thorium Point} é o acampamento com andaimes no noroeste.
    .goto 1427,34.94,30.53
    .fp Thorium Point,75 >>Aprenda a rota de voo: {area:1446=Thorium Point}
    .goto 1427,37.51,26.77
    .accept 7728 >>Aceite OBJETOS ROUBADOS: Alcaraviz de Ferraria e Luneta do Espia - |cMC_FRIENDLY_Procurados/Desaparecidos/Achados e Perdidos|r |cff9a9a9a(O quadro Procurados/Desaparecidos/Achados e Perdidos)|r
    .req nivel=45
    .goto 1427,37.51,26.77
    .accept 7729 >>Aceite TEMOS VAGAS: desbancando a concorrência - |cMC_FRIENDLY_Procurados/Desaparecidos/Achados e Perdidos|r
    .req nivel=45
    .goto 1427,38.33,27.69
    .accept 7723 >>Aceite Malditos dedos gordos - |cMC_FRIENDLY_Hansel Mão-pesada|r
    .req nivel=45
    .goto 1427,38.33,27.69
    .accept 7724 >>Aceite Toco cru pegando fogo - |cMC_FRIENDLY_Hansel Mão-pesada|r
    .req nivel=45
    .goto 1427,38.33,27.69
    .accept 7727 >>Aceite Incendossauro? É de comer? - |cMC_FRIENDLY_Hansel Mão-pesada|r
    .req nivel=45
    .goto 1427,38.58,28.26
    .accept 7722 >>Aceite Segue o fluxo - |cMC_FRIENDLY_Mestre Ferreiro Queimatar|r
    .req nivel=45
step
    >>|cffffd100Feitores e golens de {area:246=The Cauldron}|r
    >>Cavalgue para o sul, saindo de {area:1446=Thorium Point}, para dentro d'O Caldeirão: os Capatazes e Feitores Ferro Negro tocam os escravos pelas trilhas, e os Golens de Guerra Pesados patrulham o piso abaixo de Kalaran Finalâmina. Cuidado: os maiores golens são nível 49: puxe um de cada vez.
    .goto 1427,38,32,15,0
    .goto 1427,37.5,39.6,15,0
    .goto 1427,43.4,33.4,40,0
    .goto 1427,43.3,28.2,15,0
    .goto 1427,39.8,44.5,30,0
    .goto 1427,44.9,39.7,40,0
    .goto 1427,34.8,45.4,40,0
    .goto 1427,49.2,39.6,15,0
    .complete -7729,1 >>Mate |cMC_ENEMY_Capataz Ferro Negro|r
    .goto 1427,42.4,31.4,40,0
    .goto 1427,45.3,26.1,40,0
    .goto 1427,39.4,41.2,40,0
    .goto 1427,40.9,52.9,40,0
    .goto 1427,35.3,58.5,40,0
    .goto 1427,47.7,46.9,40,0
    .goto 1427,58.1,42,40,0
    .complete -7729,2 >>Mate |cMC_ENEMY_Feitor Ferro Negro|r
    .goto 1427,43.1,42,40,0
    .goto 1427,48.3,38.7,40,0
    .goto 1427,41.78,54.76,24,0
    .goto 1427,35.4,47.8,40,0
    .goto 1427,33.9,43.4,40,0
    .goto 1427,45.9,55.7,15,0
    .goto 1427,51.7,59.3,15,0
    .goto 1427,43.2,63.6,37,0
    .complete -7723,1 >>Mate |cMC_ENEMY_Golem de Guerra Pesado|r
step
    >>|cffffd100Kalaran Finalâmina|r
    >>Kalaran Finalâmina fica sozinho ao sul de {area:1446=Thorium Point}, na borda d'O Caldeirão. Ouça a história dele.
    .goto 1427,39.13,38.99
    .accept 3441 >>Aceite Castigo divino - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .req nivel=40
step
    >>|cffffd100Castigo divino|r
    .goto 1427,39.1,39
    .complete -3441,1 >>Fale com |cMC_FRIENDLY_Kalaran Finalâmina|r
step
    >>|cffffd100Kalaran Finalâmina|r
    .goto 1427,39.13,38.99
    .turnin -3441 >>Entregue Castigo divino - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .goto 1427,39.13,38.99
    .accept 3442 >>Aceite A chama perfeita - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .req nivel=40;pre=3441
step
    >>|cffffd100{zone:1427=Searing Gorge}: vá matando estes pelo caminho|r
    >>Golens de Guerra Pesados patrulham o Caldeirão abaixo de Kalaran Finalâmina e deixam cair o óleo; os Elementais de Magma e Fulgurantes que flutuam entre eles deixam cair os corações. Os Capatazes e Feitores Ferro Negro tocam os escravos pelas trilhas; um Feitor pode deixar cair a Chave da Casinha de Pedrassuja: guarde. As Grandes Aranhas de Lava andam pelos platôs e poças de lava no sudoeste da garganta.
    .goto 1427,41.6,37.7,40,0
    .goto 1427,50.6,38,40,0
    .goto 1427,52.6,47.8,40,0
    .goto 1427,54.3,54.4,40,0
    .goto 1427,51.81,63.62,29,0
    .goto 1427,46.2,61.8,40,0
    .goto 1427,40.2,57.09,26,0
    .goto 1427,47.7,49.6,40,0
    .complete -3442,1 >>Colete |cMC_LOOT_Coração das Chamas|r (Elemental Fulgurante, Elemental de Magma, Elemental do Inferno)
    .goto 1427,44.6,40.3,40,0
    .goto 1427,37.3,42.3,40,0
    .goto 1427,38.3,48,40,0
    .goto 1427,33.8,48.6,40,0
    .goto 1427,32.5,45.9,40,0
    .goto 1427,24.3,53.9,40,0
    .goto 1427,30.3,62.1,40,0
    .goto 1427,36.4,61.1,40,0
    .complete -3442,2 >>Colete |cMC_LOOT_Óleo de Golem|r (Elemental de Magma, Golem de Guerra Temperado, Golem de Guerra Pesado)
    .goto 1427,37.13,34.78,24,0
    .goto 1427,31.6,40.3,40,0
    .goto 1427,28.5,44,40,0
    .goto 1427,27.1,50,40,0
    .goto 1427,28.9,55.9,40,0
    .goto 1427,30.2,61.9,40,0
    .goto 1427,30.9,69.4,40,0
    .goto 1427,27,68,40,0
    .complete -7724,1 >>Mate |cMC_ENEMY_Grande Aranha de Lava|r
    .goto 1427,45.4,23.2,40,0
    .goto 1427,49.5,25.3,30,0
    .goto 1427,50.8,31.9,40,0
    .goto 1427,50.8,38.2,24,0
    .complete -7727,1 >>Mate |cMC_ENEMY_Incendossauro|r |cff9a9a9a(No subterrâneo)|r
    .goto 1427,40.45,35.57,8,0
    .goto 1427,40.55,35.91,8,0
    .complete -7722,1 >>Colete |cMC_LOOT_Instruções Secretas: Fluxo Ígneo|r (Instruções Secretas: Fluxo Ígneo) |cff9a9a9a(No subterrâneo: as plantas, na saliência superior de {area:1443=The Slag Pit})|r
step
    >>|cffffd100Kalaran Finalâmina|r
    .goto 1427,38.93,38.71
    .turnin -3442 >>Entregue A chama perfeita - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .goto 1427,38.93,38.71
    .accept 3443 >>Aceite Forjando o bastão - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .req nivel=40;pre=3442
step
    >>|cffffd100{area:1446=Thorium Point}|r
    >>Cavalgue de volta para o norte até {area:1446=Thorium Point}, logo depois de Kalaran Finalâmina.
    .goto 1427,38.76,27.65
    .turnin -7729 >>Entregue TEMOS VAGAS: desbancando a concorrência - |cMC_FRIENDLY_Capataz Scrange|r
    .goto 1427,38.8,27.78
    .turnin -7727 >>Entregue Incendossauro? É de comer? - |cMC_FRIENDLY_Hansel Mão-pesada|r
    .goto 1427,38.8,27.78
    .turnin -7724 >>Entregue Toco cru pegando fogo - |cMC_FRIENDLY_Hansel Mão-pesada|r
    .goto 1427,38.8,27.78
    .turnin -7723 >>Entregue Malditos dedos gordos - |cMC_FRIENDLY_Hansel Mão-pesada|r
    .goto 1427,38.58,28.26
    .turnin -7722 >>Entregue Segue o fluxo - |cMC_FRIENDLY_Mestre Ferreiro Queimatar|r
step
    >>|cffffd100As fornalhas dos Vaporistas|r
    >>Os Vaporistas Ferro Negro trabalham nas fornalhas no meio d'O Caldeirão; metade deles leva um Punhal de Placas de Tório, um em dez o Alcaraviz de Ferraria. Escravos, Feitores e Capatazes também levam punhais.
    .goto 1427,40.2,23.6,40,0
    .goto 1427,44.8,24.4,40,0
    .goto 1427,45.9,28.8,40,0
    .goto 1427,44.1,38.6,40,0
    .goto 1427,48.4,42.3,40,0
    .goto 1427,40.3,43.6,40,0
    .goto 1427,39,38.1,40,0
    .goto 1427,37.8,31.7,40,0
    .complete -3443,1 >>Colete |cMC_LOOT_Punhal de Placas de Tório|r (Trabalhador Escravo, Sequestrador Ferro Negro, Capataz Ferro Negro)
    .goto 1427,39.1,49.7,34,0
    .goto 1427,43,51.7,15,0
    .complete -7728,1 >>Colete |cMC_LOOT_Alcaraviz de Ferraria|r (Vaporista Ferro Negro)
step
    >>|cffffd100Kalaran Finalâmina|r
    .goto 1427,38.97,39.29
    .turnin -3443 >>Entregue Forjando o bastão - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .goto 1427,38.97,39.29
    .accept 3452 >>Aceite O invólucro da chama - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .req nivel=40;pre=3443
    >>O próximo pedido dele requer o Símbolo de Ragnaros de sectários de elite: deixe-o.
step
    >>|cffffd100Atalaias Ferro Negro|r
    >>Os Atalaias Ferro Negro ficam nas cristas em volta das torres de vigia ao sul d'O Caldeirão; cerca de um em dez leva a Luneta do Espia.
    .goto 1427,32.64,55.09,31,0
    .goto 1427,36.97,61.03,25,0
    .goto 1427,44.16,62.33,33,0
    .goto 1427,52.55,58.39,29,0
    .complete -7728,2 >>Colete |cMC_LOOT_Luneta do Espia|r (Atalaia Ferro Negro)
step
    >>|cffffd100A chave para a liberdade|r
    >>Só com a Chave da Casinha de Pedrassuja: de volta a leste até a Banheiro de Madeira no sítio de escavação.
    .goto 1427,65.29,62.24
    .turnin -4451 >>Entregue A chave para a liberdade - |cMC_FRIENDLY_Banheiro de Madeira|r
    .req pronta=1
step
    >>|cffffd100{area:1446=Thorium Point}|r
    .goto 1427,38.76,27.65
    .turnin -7728 >>Entregue OBJETOS ROUBADOS: Alcaraviz de Ferraria e Luneta do Espia - |cMC_FRIENDLY_Capataz Scrange|r
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/40-50/05-the-hinterlands
#levels 49-50
#name 49-50 {zone:1425=The Hinterlands} & {zone:1435=Swamp of Sorrows}
#group Magrão Community
#next P:horde/40-50/06-azshara

step
    >>|cffffd100Voe para {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Voe para {area:272=Tarren Mill}
step
    >>|cffffd100{zone:1425=The Hinterlands}|r
    .goto 1425,26.7,48.6,20
step
    >>|cffffd100O acampamento de Gilveradin Buscassol|r
    >>Siga para nordeste saindo de {area:272=Tarren Mill} até as {zone:1425=The Hinterlands} e para leste pela estrada; Gilveradin Buscassol acampa na colina ao sul do {area:350=Quel'Danil Lodge} dos elfos.
    .goto 1425,26.63,48.45
    .turnin -650 >>Entregue Recuperando suco gami - |cMC_FRIENDLY_Gilveradin Buscassol|r
    .goto 1425,26.63,48.45
    .accept 77 >>Aceite Pega a joça! - |cMC_FRIENDLY_Gilveradin Buscassol|r
    .req nivel=42;pre=650
step
    >>|cffffd100Altovale|r
    >>Os elfos do Altovale acampam em volta de {area:350=Quel'Danil Lodge}. Queime o relatório, as cartas e os arquivos nos acampamentos deles. Rin'ji está preso dentro do pavilhão: leve-o para fora e segure a emboscada no caminho. Cuidado: grupos de uns três elfos emboscam a escolta, geralmente duas vezes.
    .goto 1425,30.63,47.03
    .accept 2742 >>Aceite Rin'ji está preso! - |cMC_FRIENDLY_Rin'ji|r
    .req nivel=42
    .complete -2742 >>Complete Rin'ji está preso!
step
    >>|cffffd100{area:3317=Revantusk Village}|r
    >>Siga as estradas para leste pelas {zone:1425=The Hinterlands} até a aldeia troll na costa leste.
    .goto 1425,77.24,79.92
    .accept 7839 >>Aceite Arruaceiros Ramatorpe - |cMC_FRIENDLY_Ferreiro Escoriárvore|r
    .req nivel=44
    .goto 1425,78.01,81.39
    .home 3317 >>Defina sua Pedra de Regresso: {area:3317=Revantusk Village}
    .goto 1425,78.01,81.39
    .accept 7840 >>Aceite Banha perdeu o almoço - |cMC_FRIENDLY_Banha|r
    .req nivel=44
    .goto 1425,81.61,81.89
    .fp Revantusk Village,76 >>Aprenda a rota de voo: {area:3317=Revantusk Village}
    .goto 1425,80.44,81.55
    .accept 7815 >>Aceite Mordeliscas, cara! - |cMC_FRIENDLY_Katum, o Pesqueiro|r
    .req nivel=44
    .goto 1425,79.06,79.62
    .accept 7830 >>Aceite Vingar os caídos - |cMC_FRIENDLY_Guarda-caça Markhor|r
    .req nivel=44
    .goto 1425,79.06,79.62
    .accept 7829 >>Aceite Caça às bestas - |cMC_FRIENDLY_Guarda-caça Markhor|r
    .req nivel=44
    .goto 1425,79.06,79.62
    .accept 7828 >>Aceite Espreitando os espreitadores - |cMC_FRIENDLY_Guarda-caça Markhor|r
    .req nivel=44
    .goto 1425,79.24,79.12
    .accept 7841 >>Aceite Mensagem para os Martelo Feroz - |cMC_FRIENDLY_Joho'sér Mujik'ka|r
    .req nivel=44
    .goto 1425,78.74,78.39
    .accept 7844 >>Aceite Primos canibais - |cMC_FRIENDLY_Mística Yayo'jin|r
    .req nivel=44
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,80.26,81.3
    .accept 7816 >>Aceite Gammerita, cara! - |cMC_FRIENDLY_Katum, o Pesqueiro|r
    .req nivel=44
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    >>Angústia da separação, Capturaram o Ancião Presa-arrancada! e Recipientes negros são missões de grupo: elas mandam você a {area:354=Jintha'Alor}, cujos trolls são elite (46-50). Pegue-as com um grupo de três ou mais; pule se estiver sozinho, a rota faz você recuperar a experiência. Primeva Presa-arrancada fica no alto da estalagem, acima de Banha: suba, a seta não distingue os andares.
    .goto 1425,79.06,79.62
    .accept 7849 >>Aceite Angústia da separação - |cMC_FRIENDLY_Guarda-caça Markhor|r
    .req nivel=46
    .goto 1425,78.11,81.21
    .accept 7845 >>Aceite Capturaram o Ancião Presa-arrancada! - |cMC_FRIENDLY_Primeva Presa-arrancada|r
    .req nivel=46
    .goto 1425,78.11,81.21
    .accept 7850 >>Aceite Recipientes negros - |cMC_FRIENDLY_Primeva Presa-arrancada|r
    .req nivel=46
step
    >>|cffffd100{area:307=The Overlook Cliffs}: vá matando estes pelo caminho|r
    >>As tartarugas grandes rastejam pelas praias ao norte da aldeia, e as garrafas de vinho do porto de Aldo Isque ficam nas mesmas praias, da aldeia até {area:307=The Overlook Cliffs}: pegue-as pelo caminho. Uma Mordelisca pode deixar cair, raramente, o Transmissor de Emergência OOX-09/HL: guarde-o. Cuidado: as maiores Mordeliscas de Água Salgada são nível 50: puxe uma de cada vez.
    .goto 1425,76.8,85.2,40,0
    .goto 1425,80.6,77.3,40,0
    .goto 1425,80.7,69.4,40,0
    .goto 1425,79.8,65.8,40,0
    .goto 1425,77.5,64.9,40,0
    .goto 1425,77.8,69.3,40,0
    .goto 1425,75.1,70.1,40,0
    .goto 1425,78.7,60.8,40,0
    .complete -7815,1 >>Mate |cMC_ENEMY_Mordelisca de Água Salgada|r
step
    .se group
    >>|cffffd100{area:307=The Overlook Cliffs}: vá matando estes pelo caminho|r
    >>São monstros elite: vale a pena formar grupo, procure gente para ir junto. Gammerita é elite de nível 48: a maioria das classes encara sozinha no nível 50, mas talvez você precise de ajuda. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.
    .goto 1425,80.4,58.2
    .complete -7816,1 >>Colete |cMC_LOOT_Melhor Isca de Katum|r (Gammerita)
step
    >>|cffffd100O segredo de Rin'ji|r
    >>O segredo está nos {area:307=The Overlook Cliffs}, acima da praia.
    .goto 1425,86.24,59.1
    .turnin -2742 >>Entregue Rin'ji está preso! - |cMC_FRIENDLY_Segredo de Rin'ji|r
    .goto 1425,86.24,59.1
    .accept 2782 >>Aceite O segredo de Rin'ji - |cMC_FRIENDLY_Segredo de Rin'ji|r |cff9a9a9a(para Urraca Convulserpe na {zone:1458=Undercity}, por volta do nível 50)|r
    .req nivel=42;pre=2742
step
    >>|cffffd100O almoço de Banha|r
    >>Seguindo a costa para o norte, a cesta de piquenique de Banha está na ilhota; um Sequestrador Ramatorpe a vigia.
    .goto 1425,84.5,41.2
    .complete -7840,1 >>Colete |cMC_LOOT_Almoço do Banha|r (Sequestrador Ramatorpe)
step
    .se onquest,626
    >>|cffffd100Charada do Cortello|r
    .goto 1425,80.76,46.76
    .turnin -626 >>Entregue Charada do Cortello - |cMC_FRIENDLY_Tesouro de Cortello|r
step
    >>|cffffd100{area:1917=Shaol'watha}: vá matando estes pelo caminho|r
    >>A oeste da ilha, os escalpeladores Ramatorpe ocupam os templos de {area:1884=Agol'watha} e {area:1917=Shaol'watha}. As ferramentas do Escoriárvore estão num dos templos. Os Espreitadores Jubaprata, as Ferujas Selvagens e os Senhores Celestes Bicavalha dividem as colinas entre os templos e {area:351=Skulk Rock}. Use o Recipiente de Muisec de Coruscante nas ferujas que matar.
    .goto 1425,78.1,52.2,40,0
    .goto 1425,75.02,53.97,15,0
    .goto 1425,73.1,52,40,0
    .goto 1425,75.6,48.7,40,0
    .goto 1425,73.22,57.16,40,0
    .goto 1425,71.8,57.3,40,0
    .goto 1425,71.7,62.3,40,0
    .goto 1425,67.4,59.6,40,0
    .complete -7828,1 >>Mate |cMC_ENEMY_Espreitador Jubaprata|r
    .goto 1425,53.28,38.83,8,0
    .goto 1425,57.4,42.46,8,0
    .goto 1425,66.32,44.79,8,0
    .goto 1425,70.99,48.55,8,0
    .goto 1425,72.54,53.01,8,0
    .complete -7839,1 >>Colete |cMC_LOOT_Ferramentas Perdidas de Escoriárvore|r (Ferramentas Perdidas de Escoriárvore)
    .goto 1425,71.1,47.8,40,0
    .goto 1425,66.3,44.1,40,0
    .goto 1425,52.98,39.77,40,0
    .goto 1425,50.1,64.9,40,0
    .goto 1425,45.7,63.6,40,0
    .goto 1425,44.9,67.6,40,0
    .goto 1425,47,69.8,40,0
    .complete -7844,1 >>Mate |cMC_ENEMY_Escalpelador Ramatorpe|r
    .goto 1425,70.93,48.3,19,0
    .goto 1425,66.04,44.57,17,0
    .goto 1425,53.1,38.9,18,0
    .goto 1425,49.2,63.7,40,0
    .goto 1425,47.5,65.5,40,0
    .goto 1425,47.1,67.6,40,0
    .goto 1425,48.7,68.2,40,0
    .goto 1425,45.3,66.8,40,0
    .complete -7844,2 >>Mate |cMC_ENEMY_Adivinho Ramatorpe|r
    .goto 1425,71.2,49.8,40,0
    .goto 1425,65,44.7,40,0
    .goto 1425,63.9,47.4,40,0
    .goto 1425,61.5,47.4,40,0
    .goto 1425,63.43,51.95,15,0
    .goto 1425,60.5,54.2,40,0
    .goto 1425,66,57.4,40,0
    .goto 1425,66.6,68.4,40,0
    .complete -7830,1 >>Colete |cMC_LOOT_Pluma de Senhor Celeste|r (Senhor Celeste Bicavalha)
    .goto 1425,63.3,50.6,40,0
    .goto 1425,63.5,47.1,40,0
    .goto 1425,61.6,46.4,40,0
    .goto 1425,62.1,42.6,40,0
    .goto 1425,58.8,48.9,40,0
    .goto 1425,58.8,53.1,40,0
    .goto 1425,61.6,55.3,40,0
    .goto 1425,64.6,53.9,40,0
    .complete -7829,1 >>Mate |cMC_ENEMY_Feruja Selvagem|r
step
    >>|cffffd100{area:351=Skulk Rock}|r
    >>As caixas de Suco Gami das Terras Agrestes ficam em volta do acampamento abandonado da Horda em {area:351=Skulk Rock}, entre as gosmas.
    .goto 1425,45.44,41.03,8,0
    .goto 1425,45.61,41.34,8,0
    .goto 1425,45.79,38.48,8,0
    .goto 1425,45.88,38.19,8,0
    .goto 1425,47.04,40.31,8,0
    .goto 1425,47.29,37.75,8,0
    .goto 1425,47.48,37.99,8,0
    .goto 1425,56.43,44.02,8,0
    .complete -77,1 >>Colete |cMC_LOOT_Suco Gami das Terras Agrestes|r (Caixote de Suprimentos da Horda)
step
    >>|cffffd100Muisec de Coruscante|r
    >>Cuidado: lobos e grifos furtivos andam pela área de {area:1883=Valorwind Lake}.
    .goto 1425,62.6,41.8,40,0
    .goto 1425,65.8,50,40,0
    .goto 1425,71.2,49.8,40,0
    .goto 1425,62.1,56.4,40,0
    .goto 1425,54.6,51.6,40,0
    .goto 1425,52.6,40,40,0
    .goto 1425,45.1,51.8,40,0
    .goto 1425,25.8,47.9,40,0
    .collect 4589,10 >>Colete |cMC_LOOT_Pena Longa Elegante|r (10)
step
    >>|cffffd100{area:355=The Altar of Zul}: vá matando estes pelo caminho|r
    >>A sudoeste do lago, os Adivinhos Ramatorpe ocupam {area:355=The Altar of Zul}, o templo troll ao sul das colinas centrais. Qiaga e Morta'gya, a Guardiã (elite, 50) ficam no topo: pegue os adivinhos nos degraus de baixo. A sudoeste, os Uivadores Jubaprata vagam pelas colinas a leste das aldeias Cascasseca.
    .goto 1425,66.3,44.1,40,0
    .goto 1425,71.1,47.8,40,0
    .goto 1425,52.98,39.77,40,0
    .goto 1425,50.1,64.9,40,0
    .goto 1425,45.7,63.6,40,0
    .goto 1425,44.9,67.6,40,0
    .goto 1425,47,69.8,40,0
    .complete -7844,1 >>Mate |cMC_ENEMY_Escalpelador Ramatorpe|r
    .goto 1425,66.04,44.57,17,0
    .goto 1425,70.93,48.3,19,0
    .goto 1425,53.1,38.9,18,0
    .goto 1425,49.2,63.7,40,0
    .goto 1425,47.5,65.5,40,0
    .goto 1425,47.1,67.6,40,0
    .goto 1425,48.7,68.2,40,0
    .goto 1425,45.3,66.8,40,0
    .complete -7844,2 >>Mate |cMC_ENEMY_Adivinho Ramatorpe|r
    .goto 1425,51.1,40.6,40,0
    .goto 1425,46.09,50.44,40,0
    .goto 1425,42.6,47.16,35,0
    .goto 1425,39.9,50.6,40,0
    .goto 1425,42,54.4,40,0
    .goto 1425,43.3,62.3,40,0
    .goto 1425,41.3,67.1,40,0
    .goto 1425,39.1,62.7,40,0
    .complete -7828,2 >>Mate |cMC_ENEMY_Uivador Jubaprata|r
step
    >>|cffffd100OOX-09/HL|r
    >>Só com o sinalizador de socorro: o robô fica na nascente do rio a oeste de {area:351=Skulk Rock}. Escolte-o para leste até a praia depois de {area:307=The Overlook Cliffs}; a recompensa fica com Olhatorto, em {area:35=Booty Bay}. Cuidado: há duas emboscadas na escolta: primeiro três ferujas, depois três trolls. Antes de cada uma, o robô para e avisa que sente perigo.
    .goto 1425,49.32,37.67
    .turnin -485 >>Entregue Encontre OOX-09/HL! - |cMC_FRIENDLY_Robô Teleguiado OOX-09/HL|r
    .req pronta=1
step
    >>|cffffd100O acampamento de Gilveradin Buscassol|r
    .goto 1425,26.63,48.45
    .turnin -77 >>Entregue Pega a joça! - |cMC_FRIENDLY_Gilveradin Buscassol|r
    .goto 1425,26.63,48.45
    .accept 81 >>Aceite Entrega de suco gami - |cMC_FRIENDLY_Gilveradin Buscassol|r |cff9a9a9a(para Dran Droffers em {zone:1454=Orgrimmar}, por volta do nível 50)|r
    .req nivel=42;pre=77
step
    >>|cffffd100Altovale|r
    >>Volte para oeste até o {area:350=Quel'Danil Lodge}; patrulheiros e atiradores ficam perto do pavilhão, batedores e vanguardeiros nas encostas ao sul dele.
    .goto 1425,31.2,49.5,40,0
    .goto 1425,33.2,49.2,26,0
    .goto 1425,33.2,44.7,33,0
    .complete -7841,1 >>Mate |cMC_ENEMY_Batedor do Altovale|r
    .goto 1425,30,51.4,40,0
    .goto 1425,33.1,51,39,0
    .goto 1425,33.68,54.16,22,0
    .goto 1425,33.7,48.1,25,0
    .goto 1425,33.7,43.3,36,0
    .complete -7841,2 >>Mate |cMC_ENEMY_Vanguardeiro do Altovale|r
    .goto 1425,30.9,48,40,0
    .goto 1425,28.6,45.7,15,0
    .goto 1425,30.2,43.4,17,0
    .complete -7841,3 >>Mate |cMC_ENEMY_Patrulheiro do Altovale|r
    .goto 1425,29.1,47.9,40,0
    .goto 1425,31.6,47.5,37,0
    .goto 1425,31.9,43.1,21,0
    .complete -7841,4 >>Mate |cMC_ENEMY_Atirador Perito do Altovale|r
step
    .se group
    >>|cffffd100{area:354=Jintha'Alor}|r
    >>O crânio do Guarda-caça Malkhor está numa pilha abaixo das ruínas Ramatorpe, e os ossos numa pilha ao pé de {area:354=Jintha'Alor}. Os Recipientes com Sangue Maculado ficam nos terraços de baixo, e Ancião Presa-arrancada está preso no topo. Os trolls lá dentro são elite: fique com o seu grupo e nas trilhas.
    .goto 1425,58.6,64.8
    .complete -7849,1 >>Colete |cMC_LOOT_Crânio do Guarda-caça Malkhor|r (Pilha de Crânios)
    .goto 1425,59.57,77.82
    .turnin -7845 >>Entregue Capturaram o Ancião Presa-arrancada! - |cMC_FRIENDLY_Ancião Presa-arrancada|r
    >>O pedido seguinte dele, que leva ao {area:355=The Altar of Zul}, é para grupo.
    .goto 1425,61.96,75.16,8,0
    .goto 1425,62.18,75.57,8,0
    .complete -7849,2 >>Colete |cMC_LOOT_Ossos do Guarda-caça Malkhor|r (Pilha de Ossos)
    .goto 1425,63.62,73.5,27,0
    .goto 1425,64.9,72.8,40,0
    .goto 1425,62.06,70.25,31,0
    .goto 1425,63.91,78.16,40,0
    .goto 1425,63.3,68.3,40,0
    .goto 1425,66.6,70.3,40,0
    .goto 1425,64.8,66.7,40,0
    .goto 1425,60.6,66.69,40,0
    .complete -7850,1 >>Colete |cMC_LOOT_Recipiente com Sangue Maculado|r (Recipiente com Sangue Maculado)
step
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,77.24,79.92
    .turnin -7839 >>Entregue Arruaceiros Ramatorpe - |cMC_FRIENDLY_Ferreiro Escoriárvore|r
    .goto 1425,78.01,81.39
    .turnin -7840 >>Entregue Banha perdeu o almoço - |cMC_FRIENDLY_Banha|r
    .goto 1425,80.26,81.3
    .turnin -7815 >>Entregue Mordeliscas, cara! - |cMC_FRIENDLY_Katum, o Pesqueiro|r
    .goto 1425,79.06,79.62
    .turnin -7830 >>Entregue Vingar os caídos - |cMC_FRIENDLY_Guarda-caça Markhor|r
    .goto 1425,79.06,79.62
    .turnin -7829 >>Entregue Caça às bestas - |cMC_FRIENDLY_Guarda-caça Markhor|r
    .goto 1425,79.06,79.62
    .turnin -7828 >>Entregue Espreitando os espreitadores - |cMC_FRIENDLY_Guarda-caça Markhor|r
    .goto 1425,79.24,79.12
    .turnin -7841 >>Entregue Mensagem para os Martelo Feroz - |cMC_FRIENDLY_Joho'sér Mujik'ka|r
    .goto 1425,79.24,79.12
    .accept 7842 >>Aceite Mais uma mensagem para os Martelo Feroz - |cMC_FRIENDLY_Joho'sér Mujik'ka|r
    .req nivel=44;pre=7841
    .goto 1425,78.74,78.39
    .turnin -7844 >>Entregue Primos canibais - |cMC_FRIENDLY_Mística Yayo'jin|r
    .goto 1425,79.24,79.12
    .turnin -7842 >>Entregue Mais uma mensagem para os Martelo Feroz - |cMC_FRIENDLY_Joho'sér Mujik'ka|r
    .goto 1425,79.24,79.12
    .accept 7843 >>Aceite A mensagem final para os Martelo Feroz - |cMC_FRIENDLY_Joho'sér Mujik'ka|r
    .req nivel=44;pre=7842
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    >>Primeva Presa-arrancada fica lá em cima, no topo da estalagem, acima de Banha: suba, a seta não distingue os níveis.
    .goto 1425,78.11,81.21
    .turnin -7850 >>Entregue Recipientes negros - |cMC_FRIENDLY_Primeva Presa-arrancada|r
    .goto 1425,79.06,79.62
    .turnin -7849 >>Entregue Angústia da separação - |cMC_FRIENDLY_Guarda-caça Markhor|r
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,80.26,81.3
    .turnin -7816 >>Entregue Gammerita, cara! - |cMC_FRIENDLY_Katum, o Pesqueiro|r
step
    .se level,<,49.02
    >>|cffffd100Nível 49.02|r
    >>Se você pulou Gammerita, cara! ou as missões de grupo de {area:354=Jintha'Alor}, mate monstros aqui até o nível 49.02 para seguir o plano da rota.
    .goto 1425,77.8,69.3,40,0
    .goto 1425,79.8,65.8,40,0
    .goto 1425,78.7,60.8,40,0
    .goto 1425,81.6,60.5,40,0
    .goto 1425,82.2,55,40,0
    .goto 1425,85.1,55,40,0
    .goto 1425,82.8,48.2,40,0
    .goto 1425,85.3,41.9,40,0
    .xp 49.02 >>Alcance o nível 49 |cff9a9a9a(mate Mordelisca de Água Salgada até subir)|r
step
    >>|cffffd100O exilado Atal'ai|r
    >>De volta a sudoeste, o exilado se esconde nas ruínas de {area:353=Shadra'Alor}.
    .goto 1425,33.64,75.16
    .turnin -1429 >>Entregue O exilado Atal'ai - |cMC_FRIENDLY_Exilado Atal'ai|r
    .goto 1425,33.64,75.16
    .accept 1444 >>Aceite Retorno a Vil'zerul - |cMC_FRIENDLY_Exilado Atal'ai|r
    .req nivel=38;pre=1429
step
    .se onquest,2932
    >>|cffffd100Recado sinistro|r
    >>Ao sul do pavilhão, os trolls Cascasseca ocupam suas aldeias. Cada um deles carrega um crânio: com vinte, use Pique de Nimboya para fazer o Pique de Nimboya Repleto e finque-o dentro da aldeia.
    .goto 1425,22.8,56.9,40,0
    .goto 1425,24.6,59.1,40,0
    .goto 1425,25.5,66.2,40,0
    .goto 1425,30.4,60.6,40,0
    .goto 1425,29.4,57.7,40,0
    .goto 1425,32.1,58.1,40,0
    .goto 1425,36.1,64.6,40,0
    .goto 1425,40,66.1,40,0
    .collect 9320,20 >>Colete |cMC_LOOT_Crânio de Cascasseca|r (20)
step
    >>|cffffd100{area:348=Aerie Peak}|r
    >>Siga até o extremo oeste, até a cidade Martelo Feroz de {area:348=Aerie Peak}, e coloque a mensagem junto ao poço no centro. A cidade está cheia de guardas da Aliança: entre, coloque-a e saia.
    .complete -7843 >>Complete A mensagem final para os Martelo Feroz
step
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,79.24,79.12
    .turnin -7843 >>Entregue A mensagem final para os Martelo Feroz - |cMC_FRIENDLY_Joho'sér Mujik'ka|r
step
    .se taxi,56
    >>|cffffd100Voe para {area:75=Stonard}|r
    .fly Stonard,75 >>Voe para {area:75=Stonard}
step
    .se !taxi,56
    >>|cffffd100Para {area:75=Stonard}|r
    >>Ainda sem rota de voo para {area:75=Stonard}: a seta leva pelo caminho mais rápido (pelo voo para Grom'gol e pela estrada por {zone:1431=Duskwood} e {zone:1430=Deadwind Pass}). Aprenda a rota de voo de {area:75=Stonard} quando chegar.
    .goto 1435,45.99,54.74
    .fp Stonard,56 >>Aprenda a rota de voo: {area:75=Stonard} - |cMC_FRIENDLY_Khebra|r
step
    >>|cffffd100Vil'zerul|r
    .goto 1435,47.82,54.85
    .turnin -1444 >>Entregue Retorno a Vil'zerul - |cMC_FRIENDLY_Vil'zerul|r
step
    >>|cffffd100Herói Caído da Horda|r
    >>O orc fantasmagórico fica ao lado da estrada, onde o pântano encontra o desfiladeiro que leva a {zone:1419=Blasted Lands}. Ouça a história dele.
    .goto 1435,34.29,65.78
    .accept 2784 >>Aceite Caindo em desgraça - |cMC_FRIENDLY_Herói Caído da Horda|r
    .req nivel=45
step
    >>|cffffd100Caindo em desgraça|r
    .goto 1435,34.3,66.1
    .complete -2784,1 >>Fale com |cMC_FRIENDLY_Herói Caído da Horda|r
step
    >>|cffffd100Herói Caído da Horda|r
    .goto 1435,34.38,66.08
    .turnin -2784 >>Entregue Caindo em desgraça - |cMC_FRIENDLY_Herói Caído da Horda|r
    .goto 1435,34.38,66.08
    .accept 2621 >>Aceite O desonrado - |cMC_FRIENDLY_Herói Caído da Horda|r |cff9a9a9a(para Comandante de Expedição Ruag em {area:75=Stonard}, depois de {zone:1419=Blasted Lands})|r
    .req nivel=45;pre=2784
step
    >>|cffffd100Os magos de sangue|r
    >>Siga para oeste saindo de {area:75=Stonard} e para o sul pelo cânion até as {zone:1419=Blasted Lands}; os dois magos de sangue ficam junto à estrada, logo na entrada.
    .goto 1419,50.49,14.23
    .accept 2583 >>Aceite A vitalidade dos javalis - |cMC_FRIENDLY_Mago Sangrento Drazial|r
    .req nivel=45
    .goto 1419,50.53,14.37
    .accept 2585 >>Aceite Ataque decisivo - |cMC_FRIENDLY_Mago Sangrento Drazial|r
    .req nivel=45
    .goto 1419,50.53,14.37
    .accept 2581 >>Aceite Mandíbulas de rasgarrindo - |cMC_FRIENDLY_Mago Sangrento Drazial|r
    .req nivel=45
    .goto 1419,50.56,14.24
    .accept 2601 >>Aceite A mordida do basilisco - |cMC_FRIENDLY_Maga Sangrenta Lynnore|r
    .req nivel=45
    .goto 1419,50.56,14.24
    .accept 2603 >>Aceite O vigor do abutre - |cMC_FRIENDLY_Maga Sangrenta Lynnore|r
    .req nivel=45
step
    >>|cffffd100{area:1440=Serpent's Coil}: vá matando estes pelo caminho|r
    >>As cinco missões usam as mesmas partes: junte tudo numa passada só. A oeste da estrada, os abutres Matador Negro, as Rasgarrindos Famintas, os Aguilhantes Escorpóde e os basiliscos Olho da Morte dividem as colinas. A leste da estrada, os javalis Jubacinza e os Grunhidores fuçam as encostas ao lado dos basiliscos Itarrubra. Fique longe dos Javiltuscos de nível 52 mais ao sul.
    .goto 1419,49.3,18,40,0
    .goto 1419,46.9,17.5,40,0
    .goto 1419,45.1,20.9,40,0
    .goto 1419,44.2,25.6,40,0
    .goto 1419,44.51,28.83,18,0
    .goto 1419,48.4,22.5,40,0
    .goto 1419,51.1,28.6,40,0
    .goto 1419,59.7,36.2,40,0
    .complete -2581,3 >>Colete |cMC_LOOT_Tenaz de Escórpode|r (Aguilhante Escorpóde)
    .goto 1419,49.3,18,40,0
    .goto 1419,46.9,17.5,40,0
    .goto 1419,45.1,20.9,40,0
    .goto 1419,44.2,25.6,40,0
    .goto 1419,44.4,28.5,40,0
    .goto 1419,48.4,22.5,40,0
    .goto 1419,51.25,28.63,31,0
    .goto 1419,59.7,36.2,40,0
    .complete -2583,2 >>Colete |cMC_LOOT_Tenaz de Escórpode|r (Aguilhante Escorpóde)
    .goto 1419,49.3,18,40,0
    .goto 1419,46.9,17.5,40,0
    .goto 1419,45.1,20.9,40,0
    .goto 1419,44.2,25.6,40,0
    .goto 1419,44.4,28.5,40,0
    .goto 1419,48.4,22.5,40,0
    .goto 1419,51.62,28.65,30,0
    .goto 1419,59.54,35.15,16,0
    .complete -2585,1 >>Colete |cMC_LOOT_Tenaz de Escórpode|r (Aguilhante Escorpóde)
    .goto 1419,50.3,18,40,0
    .goto 1419,46.4,19,40,0
    .goto 1419,45.22,24.51,40,0
    .goto 1419,57.6,28.4,40,0
    .goto 1419,61.95,26.58,23,0
    .goto 1419,55.68,36.24,21,0
    .goto 1419,55.13,43.88,26,0
    .goto 1419,60.4,42.1,40,0
    .complete -2601,2 >>Colete |cMC_LOOT_Moela de Abutre|r (Matador Negro)
    .goto 1419,50.3,18,40,0
    .goto 1419,46.4,19,40,0
    .goto 1419,57.6,28.4,40,0
    .goto 1419,61.97,26.47,23,0
    .goto 1419,55.68,36.24,21,0
    .goto 1419,55.11,43.72,26,0
    .goto 1419,60.4,42.1,40,0
    .complete -2585,2 >>Colete |cMC_LOOT_Moela de Abutre|r (Matador Negro)
    .goto 1419,50.3,18,40,0
    .goto 1419,46.4,19,40,0
    .goto 1419,45.06,24.57,40,0
    .goto 1419,57.6,28.4,40,0
    .goto 1419,62.03,26.91,25,0
    .goto 1419,56.18,36.58,38,0
    .goto 1419,55.14,44.03,22,0
    .goto 1419,60.4,42.1,40,0
    .complete -2603,1 >>Colete |cMC_LOOT_Moela de Abutre|r (Matador Negro)
    .goto 1419,48.3,17.8,40,0
    .goto 1419,45.8,17.5,40,0
    .goto 1419,46.6,20.7,40,0
    .goto 1419,48.2,24,40,0
    .goto 1419,51.46,28.47,26,0
    .goto 1419,49.5,36.6,40,0
    .goto 1419,52,39,40,0
    .goto 1419,54.9,42.6,40,0
    .complete -2581,1 >>Colete |cMC_LOOT_Mandíbula de Rasgarrindo|r (Rasgarrindo Faminta, Rasgarga, Hiena Rasgarrindo)
    .goto 1419,48.3,17.8,40,0
    .goto 1419,45.8,17.5,40,0
    .goto 1419,46.6,20.7,40,0
    .goto 1419,48.2,24,40,0
    .goto 1419,43.9,25.6,40,0
    .goto 1419,46,35.7,40,0
    .goto 1419,49.5,36.6,40,0
    .goto 1419,52,39,40,0
    .complete -2603,2 >>Colete |cMC_LOOT_Mandíbula de Rasgarrindo|r (Rasgarrindo Faminta, Rasgarga, Hiena Rasgarrindo)
    .goto 1419,49.3,20.5,40,0
    .goto 1419,45.8,19.6,40,0
    .goto 1419,44.5,27.1,40,0
    .goto 1419,47.62,36.17,40,0
    .goto 1419,51.7,39.36,40,0
    .goto 1419,55,29.1,40,0
    .goto 1419,61.3,28.1,40,0
    .goto 1419,60.2,37,40,0
    .complete -2601,1 >>Colete |cMC_LOOT_Cérebro de Basilisco|r (Olho da Morte, Basilisco Itarrubra, Cristalderme Itarrubra)
    .goto 1419,49.3,20.5,40,0
    .goto 1419,45.8,19.6,40,0
    .goto 1419,44.5,27.1,40,0
    .goto 1419,56.84,32.05,40,0
    .goto 1419,60.85,29.01,20,0
    .goto 1419,60.2,37,40,0
    .goto 1419,59.6,42.9,40,0
    .goto 1419,64.1,52.5,40,0
    .complete -2583,3 >>Colete |cMC_LOOT_Cérebro de Basilisco|r (Olho da Morte, Basilisco Itarrubra, Cristalderme Itarrubra)
    .goto 1419,52.9,28.3,40,0
    .goto 1419,56.7,29.5,40,0
    .goto 1419,56.6,33.7,40,0
    .goto 1419,59.3,36,40,0
    .goto 1419,62.4,28.3,40,0
    .goto 1419,59.3,27,40,0
    .goto 1419,53.42,38.66,25,0
    .goto 1419,51.3,37.3,40,0
    .complete -2583,1 >>Colete |cMC_LOOT_Pulmão de Javali Destroçado|r (Grunhido, Javali Jubacinza, Javiltusco)
    .goto 1419,52.9,28.3,40,0
    .goto 1419,56.31,30.11,40,0
    .goto 1419,59.3,36,40,0
    .goto 1419,61.19,27.85,39,0
    .goto 1419,51.3,37.3,40,0
    .goto 1419,48.2,36.8,40,0
    .goto 1419,45.9,39.8,40,0
    .goto 1419,45.2,35.3,40,0
    .complete -2585,3 >>Colete |cMC_LOOT_Pulmão de Javali Destroçado|r (Grunhido, Javali Jubacinza, Javiltusco)
    .goto 1419,52.9,28.3,40,0
    .goto 1419,56.7,29.5,40,0
    .goto 1419,56.6,33.7,40,0
    .goto 1419,59.3,36,40,0
    .goto 1419,59.3,27,40,0
    .goto 1419,61.78,27.78,30,0
    .goto 1419,51.3,37.3,40,0
    .goto 1419,54.8,43.2,40,0
    .complete -2581,2 >>Colete |cMC_LOOT_Pulmão de Javali Destroçado|r (Grunhido, Javali Jubacinza, Javiltusco)
step
    >>|cffffd100Os magos de sangue|r
    >>Volte para o norte até os magos de sangue.
    .goto 1419,50.56,14.24
    .turnin -2601 >>Entregue A mordida do basilisco - |cMC_FRIENDLY_Maga Sangrenta Lynnore|r
    .goto 1419,50.56,14.24
    .turnin -2603 >>Entregue O vigor do abutre - |cMC_FRIENDLY_Maga Sangrenta Lynnore|r
    >>As continuações pedem as mesmas partes de novo por um item de bônus e não dão experiência: ignore-as.
    .goto 1419,50.53,14.37
    .turnin -2583 >>Entregue A vitalidade dos javalis - |cMC_FRIENDLY_Mago Sangrento Drazial|r
    .goto 1419,50.53,14.37
    .turnin -2585 >>Entregue Ataque decisivo - |cMC_FRIENDLY_Mago Sangrento Drazial|r
    .goto 1419,50.53,14.37
    .turnin -2581 >>Entregue Mandíbulas de rasgarrindo - |cMC_FRIENDLY_Mago Sangrento Drazial|r
step
    >>|cffffd100{area:75=Stonard}|r
    >>Cavalgue de volta para o norte pelo desfiladeiro até {area:75=Stonard}.
    .goto 1435,47.79,54.98
    .turnin -2621 >>Entregue O desonrado - |cMC_FRIENDLY_Comandante de Expedição Ruag|r
    .goto 1435,47.79,54.98
    .accept 2622 >>Aceite As ordens desaparecidas - |cMC_FRIENDLY_Comandante de Expedição Ruag|r
    .req nivel=45;pre=2621
    .goto 1435,44.97,57.19
    .turnin -2622 >>Entregue As ordens desaparecidas - |cMC_FRIENDLY_Bengor|r
    >>Falastrão do Pantanal, de Bengor, é uma missão de nível 55: deixe para lá.
]===])

MagraoRegisterGuide("pt", [===[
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
    >>|cffffd100Voe até {area:35=Booty Bay}|r
    .fly Booty Bay,35 >>Voe para {area:35=Booty Bay}
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>O voo de {area:75=Stonard} pousa na plataforma superior de {area:35=Booty Bay}. Olhatorto Obnótico tem sua oficina no anel superior da baía.
    .goto 1434,28.3,76.28
    .turnin -2767 >>Entregue Resgate o OOX-22/FE! - |cMC_FRIENDLY_Olhatorto Obnótico|r
    .req pronta=1
    .goto 1434,28.3,76.28
    .turnin -836 >>Entregue Resgate OOX-09/HL! - |cMC_FRIENDLY_Olhatorto Obnótico|r
    .req pronta=1
    .goto 1434,28.3,76.28
    .turnin -648 >>Entregue Resgate OOX-17/TN! - |cMC_FRIENDLY_Olhatorto Obnótico|r
    .req pronta=1
    .goto 1434,28.3,76.28
    .turnin -3721 >>Entregue Um OOX para chamar de meu - |cMC_FRIENDLY_Olhatorto Obnótico|r
    .req pronta=1
    .goto 1434,27.71,77.1
    .turnin -2874 >>Entregue Entrega para MacKinley - |cMC_FRIENDLY_MacKinley "Lobo do Mar"|r
    .goto 1434,27.1,76.89
    .accept 608 >>Aceite Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Mestre de Frota Chifre do Mar|r |cff9a9a9a(Mestre de Frota Chifre do Mar, na varanda do mesmo prédio)|r
    .req nivel=37;pre=604
step
    .se complete,580
    >>|cffffd100Aldo Isque|r
    >>Aldo Isque está sentado na estalagem de {area:35=Booty Bay}.
    .goto 1434,27.07,77.36
    .turnin -580 >>Entregue O grogue perdido do Aldo Isque - |cMC_FRIENDLY_Aldo Isque|r
step
    >>|cffffd100Os navios da Vela Sangrenta|r
    >>Ao sul de Angra do Butim, três navios da Vela Sangrenta ficam ao largo de {area:43=Wild Shore}: Capitão Tranquiláguas, Capitão Querena e Mestre de Frota Firalião ficam cada um num convés, com suas tripulações. Nade até lá e vá de navio em navio.
    .goto 1434,32.9,88.2
    .complete -608,1 >>Mate |cMC_ENEMY_Capitão Tranquiláguas|r
    .goto 1434,29.3,88.3
    .complete -608,2 >>Mate |cMC_ENEMY_Capitão Querena|r
    .goto 1434,30.6,90.6
    .complete -608,3 >>Mate |cMC_ENEMY_Mestre de Frota Firalião|r
step
    >>|cffffd100{area:35=Booty Bay}|r
    .goto 1434,27.1,76.89
    .turnin -608 >>Entregue Os bucaneiros da Vela Sangrenta - |cMC_FRIENDLY_Mestre de Frota Chifre do Mar|r
step
    .se group
    >>|cffffd100Faixa com Monograma|r
    >>São monstros elite: vale a pena formar grupo, procure gente para ir junto. A faixa com monograma pede um grupo de 2. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.
    .goto 1434,23.3,72.1
    .collect 3985,1 >>Colete |cMC_LOOT_Faixa com Monograma|r (1)
    .accept 8552 >>Aceite A faixa com monograma
    .req nivel=40;item=3985
step
    .se group
    >>|cffffd100Capitão Hecklebury Smotts|r
    .goto 1434,26.64,73.56
    .turnin -8552 >>Entregue A faixa com monograma - |cMC_FRIENDLY_Capitão Hecklebury Smotts|r
    .goto 1434,26.64,73.56
    .accept 8553 >>Aceite O alfanje do capitão - |cMC_FRIENDLY_Capitão Hecklebury Smotts|r
    .req nivel=40;pre=8552;fechada=615
step
    .se group
    >>|cffffd100Zero|r
    .goto 1434,26.68,73.7
    .turnin -8553 >>Entregue O alfanje do capitão - |cMC_FRIENDLY_Zero|r
step
    .se onquest,594
    >>|cffffd100Princesa Manda-chuva|r
    .goto 1434,38.48,80.64
    .turnin -594 >>Entregue Mensagem na garrafa - |cMC_FRIENDLY_Princesa Manda-chuva|r
step
    >>|cffffd100Voe até Grom'gol|r
    .fly Grom'gol, >>Voe para Grom'gol
step
    .se complete,2932
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    >>O voo pousa em {area:117=Grom'gol Base Camp}; Nimboya fica junto a Caldeirão Borbulhante.
    .goto 1434,32.1,27.75
    .turnin -2932 >>Entregue Recado sinistro - |cMC_FRIENDLY_Nimboya|r
step
    .se group
    >>|cffffd100Volte para Grom'gol|r
    .goto 1434,32.18,27.72
    .accept 591 >>Aceite O Olho da Mente - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;pre=589
step
    .se group
    >>|cffffd100O Olho da Mente|r
    >>São monstros elite: vale a pena formar grupo, procure gente para ir junto. Mai'Zoth (elite nível 47) pede um grupo de 2. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros. Cuidado: dois guardas elite lançadores de feitiço, por volta do nível 45, ficam com Mai'Zoth e entram na luta junto com ele.
    .goto 1434,52.9,27.6
    .complete -591,1 >>Colete |cMC_LOOT_Olho da Mente|r (Mai'Zoth) |cff9a9a9a(No subterrâneo)|r
step
    .se group
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -591 >>Entregue O Olho da Mente - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .accept 592 >>Aceite Salvando Yennikan - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;pre=591
step
    .se group
    >>|cffffd100Salvando Yennikan|r
    .goto 1434,39,58.4
    .complete -592,1 >>Use |cMC_LOOT_Gema Anímica|r |cff9a9a9a(enquanto ele estiver vivo: a gema enche; não o mate)|r
    .use 3912
step
    .se group
    >>|cffffd100Nimboya|r
    .goto 1434,32.1,27.75
    .turnin -592 >>Entregue Salvando Yennikan - |cMC_FRIENDLY_Nimboya|r
step
    >>|cffffd100Zepelim para {zone:1454=Orgrimmar}|r
    .goto 1434,31.4,29.9,20
step
    .se onquest,32
    >>|cffffd100Zilzibin Tamborleiro|r
    >>No caminho por {zone:1454=Orgrimmar} até o Mestre de voo, passe no Drag: Zilzibin Tamborleiro recebe o relatório de insetos de {zone:1446=Tanaris}.
    .goto 1454,56.34,46.64
    .turnin -32 >>Entregue A ascensão dos silitídeos - |cMC_FRIENDLY_Zilzibin Tamborleiro|r
step
    .se level,>=,50
    .se available,4494,50,32+7732,,
    >>|cffffd100Zilzibin Tamborleiro|r
    .goto 1454,56.26,46.8
    .accept 4494 >>Aceite A marcha dos silitídeos - |cMC_FRIENDLY_Zilzibin Tamborleiro|r
    .req nivel=50;pre=32+7732
step
    .se onquest,81
    >>|cffffd100Dran Droffers|r
    >>A loja dos Droffers fica alguns passos mais adiante no Drag.
    .goto 1454,59.24,36.99
    .turnin -81 >>Entregue Entrega de suco gami - |cMC_FRIENDLY_Dran Droffers|r
step
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,55.75,33.96
    .accept 4300 >>Aceite Armas de gume de osso - |cMC_FRIENDLY_Sona'rima|r
    .req nivel=48
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,42.77,51.38 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se onquest,1262
    >>|cffffd100Zor Solárbol|r
    .goto 1454,38.98,38.26
    .turnin -1262 >>Entregue Apresente-se a Zor - |cMC_FRIENDLY_Zor Solárbol|r
    .goto 1454,38.98,38.26
    .turnin -7541 >>Entregue Serviço para a Horda - |cMC_FRIENDLY_Zor Solárbol|r
step
    >>|cffffd100{zone:1447=Azshara}|r
    .goto 1447,11.4,78.2,20
step
    >>|cffffd100Siga para {zone:1447=Azshara}|r
    >>Siga para o leste pela estrada que sai do Posto Machadada. Loh'atu espera em {area:1235=Shadowsong Shrine}, logo ao lado da estrada, a poucos passos a oeste de {area:3137=Talrendis Point}, da Aliança: chegue pelo oeste e fique longe das Sentinelas de Azshara e de Jarrodenes (elite).
    .goto 1447,11.29,78.07
    .accept 5535 >>Aceite Perturbação espiritual - |cMC_FRIENDLY_Loh'atu|r
    .req nivel=45
    .goto 1447,11.29,78.07
    .accept 5536 >>Aceite Uma terra repleta de ódio - |cMC_FRIENDLY_Loh'atu|r
    .req nivel=45
step
    >>|cffffd100{area:1236=Haldarr Encampment}: vá matando estes pelo caminho|r
    >>As Aparições Altaneiras assombram as ruínas logo ao norte do santuário; os Sátiros Haldarr acampam um pouco mais ao norte.
    .goto 1447,14,72.9,31,0
    .goto 1447,16.7,71.2,16,0
    .goto 1447,17.9,70,15,0
    .goto 1447,17.2,67.5,37,0
    .complete -5535,2 >>Mate |cMC_ENEMY_Sub-lich Altaneiro|r |cff9a9a9a(Sub-lich Altaneiro anda por {area:1235=Shadowsong Shrine}: procure dentro do círculo no mapa)|r
    .goto 1447,14.4,72.5,37,0
    .goto 1447,16.2,73.2,24,0
    .goto 1447,17,69.4,40,0
    .goto 1447,17.5,66.8,38,0
    .complete -5535,1 >>Mate |cMC_ENEMY_Aparição Altaneira|r
    .goto 1447,19.1,64,15,0
    .goto 1447,20,60.9,39,0
    .complete -5536,3 >>Mate |cMC_ENEMY_Devoto Vil Haldarr|r
    .goto 1447,19.7,63.8,15,0
    .goto 1447,19.8,62,26,0
    .goto 1447,20.9,59.9,15,0
    .complete -5536,2 >>Mate |cMC_ENEMY_Trapaceiro Haldarr|r
    .goto 1447,20.4,63.7,15,0
    .goto 1447,19.6,61.9,37,0
    .goto 1447,21,61,27,0
    .complete -5536,1 >>Mate |cMC_ENEMY_Sátiro Haldarr|r
step
    >>|cffffd100Loh'atu|r
    >>Volte até Loh'atu no santuário; fique a oeste dos guardas de {area:3137=Talrendis Point}.
    .goto 1447,11.29,78.07
    .turnin -5535 >>Entregue Perturbação espiritual - |cMC_FRIENDLY_Loh'atu|r
    .goto 1447,11.29,78.07
    .turnin -5536 >>Entregue Uma terra repleta de ódio - |cMC_FRIENDLY_Loh'atu|r
step
    >>|cffffd100{area:1237=Valormok}|r
    >>Siga a estrada para o norte até {area:1237=Valormok}, o acampamento da Horda.
    .goto 1447,21.91,49.67
    .fp Valormok,44 >>Aprenda a rota de voo: {area:1237=Valormok}
step
    .se available,4494,50,32+7732,,
    .se level,>=,50
    >>|cffffd100Voe para {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step
    .se zone,1637
    .se level,>=,50
    .se available,4494,50,32+7732,,
    >>|cffffd100Zilzibin Tamborleiro|r
    .goto 1454,56.34,46.64
    .accept 4494 >>Aceite A marcha dos silitídeos - |cMC_FRIENDLY_Zilzibin Tamborleiro|r
    .req nivel=50;pre=32+7732
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se zone,1637
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step
    .se zone,16
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    >>Voe para {zone:1456=Thunder Bluff}; fica no caminho para {area:1099=Camp Mojache}. Ainda não tem a Rota de voo? Voe para {area:378=Camp Taurajo} e siga para o oeste por {zone:1412=Mulgore}. Hamuul e Magatha ficam em {area:1639=Elder Rise}; Druidas e Paladinos treinam aqui (Turak Runa Totem, Alodor, o Esperançoso).
    .goto 1456,45.73,64.43
    .accept 3762 >>Aceite Auxílio ao Arquidruida Runa Totem - |cMC_FRIENDLY_Estalajadeira Pala|r |cff9a9a9a(Estalajadeira Pala, na estalagem: para Hamuul)|r
    .req nivel=47;fechada=3761+936+3784
    .goto 1456,78.08,29.02
    .turnin -3762 >>Entregue Auxílio ao Arquidruida Runa Totem - |cMC_FRIENDLY_Arquidruida Hamuul Runa Totem|r
    .goto 1456,78.08,29.02
    .accept 3761 >>Aceite Solo de Un'Goro - |cMC_FRIENDLY_Arquidruida Hamuul Runa Totem|r
    .req nivel=47
step
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    .goto 1456,76.89,29.93 << Paladin/Druid
    .goto 1456,25.08,14.54 << Paladin/Druid
    .trainer >>Treine suas magias de classe << Paladin/Druid
    >>Solo de Un'Goro é coletado no próximo Guia.
step
    >>|cffffd100Voe para {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Voe para {area:1099=Camp Mojache}
step
    .se complete,3123
    >>|cffffd100Mandingueiro Uzer'i|r
    .goto 1444,74.4,43.49
    .turnin -3123 >>Entregue O teste do recipiente - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.73,45.26
    .home 1099 >>Defina sua Pedra de Regresso: {area:1099=Camp Mojache}
    .goto 1444,74.35,43.63
    .accept 3124 >>Aceite Muisec de hipogrifo - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .req nivel=40;pre=3123
    .goto 1444,74.35,43.63
    .accept 3128 >>Aceite Caçadores de matérias-primas perdidas - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .req nivel=40;pre=3122
    .goto 1444,74.35,43.63
    .accept 3380 >>Aceite O Templo Submerso - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .req nivel=46
    .goto 1444,76.11,43.7
    .accept 4120 >>Aceite A força da corrupção - |cMC_FRIENDLY_Talo Casco de Espinhos|r |cff9a9a9a(Talo Casco de Espinhos: os ursos ficam em {zone:1448=Felwood})|r
    .req nivel=47
    .goto 1444,76.11,43.7
    .accept 3063 >>Aceite Vingança em Nascente Norte - |cMC_FRIENDLY_Talo Casco de Espinhos|r
    .req nivel=45
step
    .se group
    >>|cffffd100Talo Casco de Espinhos|r
    .goto 1444,76.11,43.7
    .accept 3062 >>Aceite Coração sombrio - |cMC_FRIENDLY_Talo Casco de Espinhos|r
    .req nivel=45
step
    >>|cffffd100Hipogrifos Esfiapluma|r
    .goto 1444,58,62.8,40,0
    .goto 1444,56.7,62.2,40,0
    .goto 1444,55.7,63.5,40,0
    .goto 1444,55.5,65.4,40,0
    .goto 1444,54.1,65.2,40,0
    .goto 1444,54,67.9,40,0
    .goto 1444,55.5,69.1,40,0
    .goto 1444,55.4,71.6,40,0
    .complete -3124,1 >>Colete |cMC_LOOT_Muisec de Hipogrifo|r (Hipogrifo Esfiapluma, Cervalado Esfiapluma, Arrojacéu Esfiapluma)
    .goto 1444,58,62.8
    .complete -3124,1 >>Use |cMC_LOOT_Recipiente de Muisec de Hipogrifo|r
    .use 9619
    .goto 1444,57.64,62.66,34,0
    .goto 1444,56.7,62.2,40,0
    .goto 1444,56.9,64,40,0
    .goto 1444,57,65.8,40,0
    .goto 1444,55.5,65.4,40,0
    .goto 1444,55.5,66.8,40,0
    .goto 1444,55.36,67.59,37,0
    .goto 1444,54,67.9,40,0
    .complete -3128,3 >>Colete |cMC_LOOT_Tendão Resiliente|r (Hipogrifo Esfiapluma, Cervalado Esfiapluma, Arrojacéu Esfiapluma)
    .goto 1444,57.79,62.51,26,0
    .goto 1444,56.2,63.6,40,0
    .goto 1444,55.5,61.8,40,0
    .goto 1444,54.9,65.4,40,0
    .goto 1444,56.5,65.9,40,0
    .goto 1444,55.6,68.3,40,0
    .goto 1444,53.9,67.9,40,0
    .goto 1444,53.9,71,40,0
    .complete -3128,4 >>Colete |cMC_LOOT_Fragmentos Metálicos|r (Hipogrifo Esfiapluma, Cervalado Esfiapluma, Patriarca Esfiapluma)
step
    .se available,2741,42,,,
    >>|cffffd100Ninhos de hipogrifo|r
    >>Os ninhos de hipogrifo ficam nas colinas ao sul, em volta de {area:2522=Ruins of Isildien}; cada um guarda um ovo para o Ovomático.
    .goto 1444,53.64,74.33,8,0
    .goto 1444,55.91,76.03,8,0
    .goto 1444,56.61,75.94,8,0
    .goto 1444,56.7,76.65,8,0
    .goto 1444,57.01,78.22,8,0
    .goto 1444,57.31,77.35,8,0
    .goto 1444,57.98,76.3,8,0
    .goto 1444,58.27,76.71,8,0
    .collect 8564,1 >>Colete |cMC_LOOT_Ovo de Hipogrifo|r (1)
step
    >>|cffffd100Mandingueiro Uzer'i|r
    .goto 1444,74.35,43.63
    .turnin -3124 >>Entregue Muisec de hipogrifo - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3125 >>Aceite Muisec de Dragoleta - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .req nivel=40;pre=3124
step
    >>|cffffd100Dardejantes|r
    .goto 1444,69.7,46.8,40,0
    .goto 1444,69.5,45,40,0
    .goto 1444,68.9,48.7,40,0
    .goto 1444,68.4,44.5,40,0
    .goto 1444,67.7,47.8,40,0
    .goto 1444,66,47.7,40,0
    .goto 1444,64.7,48.4,40,0
    .complete -3125,1 >>Colete |cMC_LOOT_Muisec de Dragoleta|r (Dardejante, Dragão-íris)
    .goto 1444,70.2,46.6
    .complete -3125,1 >>Use |cMC_LOOT_Recipiente de Muisec de Dragoleta|r
    .use 9620
    .goto 1444,69.7,46.8,40,0
    .goto 1444,68.5,48.4,40,0
    .goto 1444,66.3,47.4,40,0
    .goto 1444,64.7,48.4,40,0
    .goto 1444,68.9,44.7,40,0
    .goto 1444,50.7,33.8,40,0
    .goto 1444,43.8,22.4,40,0
    .goto 1444,39.9,22.2,40,0
    .complete -3128,2 >>Colete |cMC_LOOT_Minerais Incrustados|r (Dardejante, Dragão-íris, Dardejante Capturado)
step
    >>|cffffd100Mandingueiro Uzer'i|r
    .goto 1444,74.35,43.63
    .turnin -3125 >>Entregue Muisec de Dragoleta - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3126 >>Aceite Muisec de Arvoroso - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .req nivel=40;pre=3125
step
    >>|cffffd100Andarilhos Errantes da Floresta|r
    .goto 1444,73.9,38.8,15,0
    .goto 1444,73.5,54.6,15,0
    .goto 1444,54,47.2,15,0
    .goto 1444,57.4,73.3,15,0
    .goto 1444,44,23,15,0
    .complete -3126,1 >>Colete |cMC_LOOT_Muisec de Arvoroso|r (Andarilho Errante da Floresta)
    .goto 1444,73.9,38.8
    .complete -3126,1 >>Use |cMC_LOOT_Recipiente de Muisec de Arvoroso|r
    .use 9606
    .goto 1444,73.9,38.8,15,0
    .goto 1444,73.5,54.6,15,0
    .goto 1444,54,47.2,15,0
    .goto 1444,57.4,73.3,15,0
    .goto 1444,44,23,15,0
    .complete -3128,1 >>Colete |cMC_LOOT_Pedaço de Lenha|r (Andarilho Errante da Floresta)
step
    >>|cffffd100Mandingueiro Uzer'i|r
    .goto 1444,74.44,43.34
    .turnin -3126 >>Entregue Muisec de Arvoroso - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .goto 1444,74.44,43.34
    .accept 3127 >>Aceite Muisec de Gigante da Montanha - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .req nivel=40;pre=3126
    .goto 1444,74.44,43.34
    .turnin -3128 >>Entregue Caçadores de matérias-primas perdidas - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
step
    >>|cffffd100Zorbin Cegasvista|r
    >>Siga para o noroeste até {area:1108=Forgotten Coast}; Zorbin Cegasvista espera no cais.
    .goto 1444,44.74,43.38
    .accept 7003 >>Aceite Querida, encolhi os gigantes - |cMC_FRIENDLY_Zorbin Cegasvista|r
    .req nivel=45
    .goto 1444,44.74,43.38
    .accept 7721 >>Aceite Bota dez aí, chefia! - |cMC_FRIENDLY_Zorbin Cegasvista|r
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
    .complete -7721,1 >>Colete |cMC_LOOT_Âmago do Elemental de Água|r (Borrifo do Mar, Elemental do Mar) |cff9a9a9a(Âmago do Elemental de Água, dos Borrifos do Mar)|r
    .goto 1444,44.12,49.08
    .complete -7003,1 >>Use |cMC_LOOT_Ultra-encolhedor de Zorbin|r |cff9a9a9a(Ultra-encolhedor de Zorbin, nos Andarilhos das Ondas e Fundívagos na água)|r
    .use 18904
    .goto 1444,44.1,49.6,40,0
    .goto 1444,44.63,46.75,39,0
    .goto 1444,42.42,46.86,18,0
    .goto 1444,43.1,53,40,0
    .goto 1444,45.2,52.9,40,0
    .goto 1444,46.3,57.9,40,0
    .goto 1444,46.5,59.6,40,0
    .goto 1444,46.8,62.2,40,0
    .complete -7003,1 >>Colete |cMC_LOOT_Resíduo de Miniaturização|r (Fundívago Irradiado, Costívago Irradiado, Terrâmbulo Irradiado)
step
    >>|cffffd100Zorbin Cegasvista|r
    .goto 1444,44.74,43.38
    .turnin -7003 >>Entregue Querida, encolhi os gigantes - |cMC_FRIENDLY_Zorbin Cegasvista|r
    .goto 1444,44.74,43.38
    .turnin -7721 >>Entregue Bota dez aí, chefia! - |cMC_FRIENDLY_Zorbin Cegasvista|r
    .goto 1444,44.74,43.38
    .accept 7725 >>Aceite Querida, encolhi mais gigantes - |cMC_FRIENDLY_Zorbin Cegasvista|r
    .req nivel=45;pre=7003
    .goto 1444,44.74,43.38
    .accept 7726 >>Aceite Completa o tanque, chefia! - |cMC_FRIENDLY_Zorbin Cegasvista|r
    .req nivel=45;pre=7721
step
    .goto 1444,39.9,22.2
    .complete -3127,1 >>Colete |cMC_LOOT_Muisec de Gigante da Montanha|r (Terrâmbulo Irradiado, Gigante Irradiado do Penhasco)
    .goto 1444,39.9,22.2
    .complete -3127,1 >>Use |cMC_LOOT_Recipiente de Muisec de Gigante da Montanha|r
    .use 9621
    .goto 1444,37.7,33.3,40,0
    .goto 1444,34.6,34.6,40,0
    .goto 1444,40.4,37.5,40,0
    .goto 1444,44.2,39.1,40,0
    .goto 1444,44.6,49.1,40,0
    .goto 1444,47.1,53.1,40,0
    .goto 1444,49.2,52.4,40,0
    .goto 1444,46.5,56.2,40,0
    .complete -7726,1 >>Colete |cMC_LOOT_Âmago do Elemental de Água|r (Borrifo do Mar, Elemental do Mar)
    .goto 1444,38,34.7,40,0
    .goto 1444,36.4,36.1,40,0
    .goto 1444,34.5,34,40,0
    .goto 1444,40.2,38.7,40,0
    .goto 1444,42.5,46.9,40,0
    .goto 1444,44.3,46.6,40,0
    .goto 1444,44.1,49.6,40,0
    .goto 1444,45.2,52.9,40,0
    .complete -7725,1 >>Colete |cMC_LOOT_Resíduo de Miniaturização|r (Ondarilho Fulminado, Costívago Irradiado, Terrâmbulo Irradiado)
    .goto 1444,44.3,46.6
    .complete -7725,1 >>Use |cMC_LOOT_Ultra-encolhedor de Zorbin|r
    .use 18904
step
    >>|cffffd100Zorbin Cegasvista|r
    .goto 1444,44.74,43.38
    .turnin -7725 >>Entregue Querida, encolhi mais gigantes - |cMC_FRIENDLY_Zorbin Cegasvista|r
    .goto 1444,44.74,43.38
    .turnin -7726 >>Entregue Completa o tanque, chefia! - |cMC_FRIENDLY_Zorbin Cegasvista|r
step
    >>|cffffd100Harpias da Nascente Norte|r
    >>As harpias Fonte Norte fazem ninho nas cristas no extremo noroeste, depois das colinas dos gigantes. As Chamaventos curam, então mate-as primeiro e puxe uma de cada vez.
    .goto 1444,39.17,15.28,40,0
    .goto 1444,40.06,13.14,28,0
    .goto 1444,38.57,11.66,40,0
    .complete -3063,1 >>Mate |cMC_ENEMY_Harpia da Nascente Norte|r
    .goto 1444,37.44,15.62,8,0
    .goto 1444,38.18,12.08,8,0
    .goto 1444,38.57,16.13,8,0
    .goto 1444,39.74,10.42,8,0
    .goto 1444,41.55,14.39,8,0
    .goto 1444,42.07,12.53,8,0
    .complete -3063,2 >>Mate |cMC_ENEMY_Plumerrante da Nascente Norte|r
    .goto 1444,39.04,13.83,40,0
    .goto 1444,39.64,10.47,22,0
    .complete -3063,3 >>Mate |cMC_ENEMY_Matadora da Nascente Norte|r
    .goto 1444,38.6,13.5,40,0
    .goto 1444,39.7,14.2,21,0
    .goto 1444,39.2,15.5,15,0
    .goto 1444,39.4,11.6,27,0
    .complete -3063,4 >>Mate |cMC_ENEMY_Arauto do Vento da Nascente Norte|r
step
    .se group
    >>|cffffd100Edana Iragarra|r
    .goto 1444,40.5,8.6
    .complete -3062,1 >>Colete |cMC_LOOT_Coração Sombrio de Edana|r (Edana Iragarra)
step
    >>|cffffd100Yetis Cortifúria|r
    .goto 1444,52.4,30.3,40,0
    .goto 1444,52.9,31.9,27,0
    .goto 1444,54.74,32.54,40,0
    .complete -7734,1 >>Colete |cMC_LOOT_Pelego de Yeti Cortifúria|r (Yeti Cortifúria, Furtivo Abominável, Feraz de Cortifúria)
step
    >>|cffffd100Volte para {area:1099=Camp Mojache}|r
    .goto 1444,74.35,43.63
    .turnin -3127 >>Entregue Muisec de Gigante da Montanha - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3129 >>Aceite Armas de espírito - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .req nivel=40;todas=3127+3128
    .goto 1444,74.35,43.63
    .turnin -3129 >>Entregue Armas de espírito - |cMC_FRIENDLY_Mandingueiro Uzer'i|r
    .goto 1444,74.39,42.92
    .turnin -7734 >>Entregue Melhoria de qualidade - |cMC_FRIENDLY_Jangdor Passo Veloz|r
    .goto 1444,74.39,42.92
    .turnin -7738 >>Entregue O pelego perfeito de yeti - |cMC_FRIENDLY_Jangdor Passo Veloz|r
    .req pronta=1
    .goto 1444,76.11,43.7
    .turnin -3063 >>Entregue Vingança em Nascente Norte - |cMC_FRIENDLY_Talo Casco de Espinhos|r
step
    .se onquest,3062
    >>|cffffd100Talo Casco de Espinhos|r
    .goto 1444,76.11,43.7
    .turnin -3062 >>Entregue Coração sombrio - |cMC_FRIENDLY_Talo Casco de Espinhos|r
step
    >>|cffffd100Voar para {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Voe para {area:976=Gadgetzan}
step
    .se onquest,4494
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,50.88,26.96
    .turnin -4494 >>Entregue A marcha dos silitídeos - |cMC_FRIENDLY_Alquimista Almofarrista|r
step
    .se available,4496,50,4493+4494,,
    >>|cffffd100Alquimista Almofarrista|r
    .goto 1446,50.88,26.96
    .accept 4496 >>Aceite Sururu na selva - |cMC_FRIENDLY_Alquimista Almofarrista|r |cff9a9a9a(Alquimista Almofarrista, lá dentro)|r
    .req nivel=50;pre=4493+4494
step
    .se complete,2641
    >>|cffffd100Sguisha|r
    .goto 1446,51.02,26.91
    .turnin -2641 >>Entregue O Ingrediente Secreto de Sguisha - |cMC_FRIENDLY_Sguisha|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>A Casa de Leilões de {area:976=Gadgetzan} é a última antes de Un'Goro. Lá, A-Me 01 (Perseguindo A-Me 01) pede um Carcaça de Mithril, um item de Engineering, antes da escolta dela: compre um aqui se quiser essa cadeia.
    .goto 1446,51.02,26.91
    .accept 2661 >>Aceite Uma entrega para Marin - |cMC_FRIENDLY_Sguisha|r
    .req nivel=44;pre=2641
    .goto 1446,51.5,26.73
    .accept 4504 >>Aceite Supergrudento - |cMC_FRIENDLY_Tran'rek|r |cff9a9a9a(Tran'rek, ao lado do mestre de voo)|r
    .req nivel=48
    .goto 1446,52.43,27.92
    .home 976 >>Defina sua Pedra de Regresso: {area:976=Gadgetzan}
step
    .se has,8564,1
    >>|cffffd100O Ovomático|r
    .goto 1446,52.34,26.97
    .turnin -2741 >>Entregue O super ovomático - |cMC_FRIENDLY_Ovomático|r
step
    >>|cffffd100Marin Nublacuca|r
    .goto 1446,51.74,28.61
    .turnin -2661 >>Entregue Uma entrega para Marin - |cMC_FRIENDLY_Marin Nublacuca|r
    .goto 1446,51.74,28.61
    .accept 2662 >>Aceite O Elixir Nublacuca - |cMC_FRIENDLY_Marin Nublacuca|r
    .req nivel=44;pre=2661
    .goto 1446,51.74,28.61
    .turnin -2662 >>Entregue O Elixir Nublacuca - |cMC_FRIENDLY_Marin Nublacuca|r
    >>As amostras de Almofarrista vêm de {zone:1449=Un'Goro Crater}.
step
    >>|cffffd100Marlon Catarrebite|r
    >>Siga a estrada para o sul até {area:1938=Broken Pillar}; Marlon Catarrebite acampa ao lado. Daqui a estrada para o oeste desce até {zone:1449=Un'Goro Crater}, onde começa o próximo guia.
    .goto 1446,52.65,45.87
    .turnin -3380 >>Entregue O Templo Submerso - |cMC_FRIENDLY_Marlon Catarrebite|r
    .goto 1446,52.65,45.87
    .accept 3444 >>Aceite O círculo de pedra - |cMC_FRIENDLY_Marlon Catarrebite|r
    .req nivel=46;pre=3380+3445
    >>Guarde O círculo de pedra: o baú de Marlon Catarrebite é aberto numa visita futura.
]===])

MagraoRegisterGuide("pt", [===[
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
    >>|cffffd100Para {zone:1449=Un'Goro Crater}|r
    >>De {area:1938=Broken Pillar}, siga para o oeste até a longa rampa que desce para {zone:1449=Un'Goro Crater} e então acompanhe a parede norte da cratera até {area:541=Marshal's Refuge}, um acampamento nas cavernas do penhasco. Todos aqui são neutros.
    .goto 1449,45.13,5.89
    .fp Marshal's Refuge,79 >>Aprenda a rota de voo: {area:541=Marshal's Refuge}
    .goto 1449,41.83,2.57
    .accept 4284 >>Aceite Cristais de poder - |cMC_FRIENDLY_J.D. Neri|r |cff9a9a9a(J.D. Neri, no fundo da caverna; no subterrâneo)|r
    .req nivel=47
    .goto 1449,43.43,7.54
    .accept 3882 >>Aceite Osso duro de roer - |cMC_FRIENDLY_Chispa Minanilo|r
    .req nivel=49
    .goto 1449,43.78,7.35
    .accept 3883 >>Aceite Ecologia forânea
    .req nivel=48
    .goto 1449,43.82,7.24
    .accept 3881 >>Aceite A salvação da expedição
    .req nivel=48
    .goto 1449,45.54,8.56
    .accept 4145 >>Aceite Lário e Melco - |cMC_FRIENDLY_Lário|r
    .req nivel=47
    .goto 1449,43.54,8.28
    .accept 4501 >>Aceite Cuidado com os pterrordaxes - |cMC_FRIENDLY_Cuidado com o Pterrordax|r |cff9a9a9a(a placa de madeira ao lado de Espraga Froque, junto ao mestre de voo: os Pterrordax Frenético (51-54) ficam no circuito dos pilares)|r
    .req nivel=49
step
    >>|cffffd100Saindo do refúgio|r
    .goto 1449,44.2,11.39
    .accept 4503 >>Aceite O Chislo quer voar! - |cMC_FRIENDLY_Chislo|r |cff9a9a9a(Chislo, na entrada do refúgio)|r
    .req nivel=49
    .goto 1449,46.23,13.44
    .accept 4243 >>Aceite Procura-se A-Me 01 - |cMC_FRIENDLY_Karna Trilheiro|r |cff9a9a9a(Karna Trilheiro, logo do lado de fora)|r
    .req nivel=48
    >>Daqui em diante, pegue todo Power Crystal (azul, verde, vermelho, amarelo) e todo monte de Solo de Un'Goro pelo caminho: 20 para Hamuul, e mais 5 para Almofarrista se você tiver Sururu na selva.
step
    >>|cffffd100{area:538=Lakkari Tar Pits}|r
    >>Os poços de piche ficam logo ao sul do refúgio. Monstros, Tocaieiros e Rastejantes de Piche deixam cair Piche Supergrudento. Cuidado: os Tocaieiros chegam ao nível 54 e os Senhores do Piche ficam no meio deles: mate os Monstros de Piche (50-51) e os Rastejantes (51-52).
    .goto 1449,46.7,16.4,40,0
    .goto 1449,44.2,17.8,40,0
    .goto 1449,42.8,20.9,40,0
    .goto 1449,47.9,20.7,40,0
    .goto 1449,49.3,18.3,40,0
    .goto 1449,50.5,24.5,40,0
    .goto 1449,53.13,26.1,40,0
    .goto 1449,54.6,23.7,40,0
    .complete -4504,1 >>Colete |cMC_LOOT_Piche Supergrudento|r (Senhor do Piche, Monstro de Piche, Tocaieiro de Piche)
step
    >>|cffffd100Pterrordax|r
    >>Os Pterrordax (50-52) voam sobre o leste da cratera, a partir das encostas abaixo do refúgio, rumo ao sul; as escamas membranosas deles são para Chislo, e a placa de Espraga Froque pede dez deles. Deixe os Pterrordax Frenético do oeste para o circuito dos pilares.
    .goto 1449,50.56,10.59,15,0
    .goto 1449,56.8,11.7,40,0
    .goto 1449,57.2,8.5,40,0
    .goto 1449,66.37,29.23,40,0
    .goto 1449,67.94,33.74,40,0
    .goto 1449,72.64,31.7,34,0
    .goto 1449,70.82,27.12,30,0
    .goto 1449,79.12,40.3,40,0
    .complete -4503,2 >>Colete |cMC_LOOT_Escama de Pterrordax Palmado|r (Pterrordax, Pterrordax Jovem, Pterrordax Frenético)
    .goto 1449,50.51,11.09,23,0
    .goto 1449,56.8,11.7,40,0
    .goto 1449,57.2,8.5,40,0
    .goto 1449,57.3,87.4,40,0
    .goto 1449,56.9,90.7,40,0
    .goto 1449,50.5,88.69,20,0
    .goto 1449,43.6,87.1,40,0
    .goto 1449,43.6,91.3,40,0
    .complete -4501,1 >>Mate |cMC_ENEMY_Pterrordax|r
step
    >>|cffffd100Cristais de Poder e solo|r
    >>Os aglomerados de cristais estão por toda a cratera, muitos em volta de {area:537=Fire Plume Ridge}. Pegue alguns a mais de cada cor para os pilares.
    .goto 1449,54.1,18.1,40,0
    .goto 1449,45.4,38.6,40,0
    .goto 1449,62.1,40.4,40,0
    .goto 1449,74.7,29.7,40,0
    .goto 1449,80.7,61.2,40,0
    .goto 1449,69.5,69.5,40,0
    .goto 1449,62,85.2,40,0
    .goto 1449,45.7,92.5,40,0
    .complete -4284,1 >>Colete |cMC_LOOT_Cristal de Poder Vermelho|r (Cristal de Poder Vermelho)
    .goto 1449,54.1,18.1,40,0
    .goto 1449,45.4,38.5,40,0
    .goto 1449,33.8,44.4,40,0
    .goto 1449,20.7,50,40,0
    .goto 1449,37.8,66.4,40,0
    .goto 1449,56.2,60.6,40,0
    .goto 1449,62.1,40.5,40,0
    .goto 1449,74.7,29.6,40,0
    .complete -4284,2 >>Colete |cMC_LOOT_Cristal de Poder Amarelo|r (Cristal de Poder Amarelo)
    .goto 1449,54.1,18.1,40,0
    .goto 1449,45.4,38.6,40,0
    .goto 1449,33.8,44.4,40,0
    .goto 1449,20.7,50,40,0
    .goto 1449,37.8,66.4,40,0
    .goto 1449,56.2,60.6,40,0
    .goto 1449,62.05,40.53,15,0
    .goto 1449,74.8,29.6,40,0
    .complete -4284,3 >>Colete |cMC_LOOT_Cristal de Poder Verde|r (Cristal de Poder Verde)
    .goto 1449,54.14,18.22,15,0
    .goto 1449,56.05,18.56,15,0
    .goto 1449,51.58,13.63,15,0
    .goto 1449,45.4,38.6,40,0
    .goto 1449,33.8,44.4,40,0
    .goto 1449,20.7,50,40,0
    .goto 1449,37.8,66.4,40,0
    .goto 1449,56.2,60.6,40,0
    .complete -4284,4 >>Colete |cMC_LOOT_Cristal de Poder Azul|r (Cristal de Poder Azul)
step
    >>|cffffd100{area:538=Lakkari Tar Pits}: vá matando estes pelo caminho|r
    >>Cavalgue para sudoeste até {area:537=Fire Plume Ridge}, o vulcão no meio da cratera. As Esfoladoras Pétala Sangrenta crescem em volta do pé dele. Ao sul das fontes termais, Ossos de Dinossauro estão no chão entre os Estegodons e caem dos Dimetrodontes ali perto, que também têm as escamas que Chislo quer. Cuidado: os Estegodons são elite (52-53): pegue os ossos em volta deles sem puxá-los; os Dimetrodontes Anciãos são 53-55, mate os menores.
    .goto 1449,53.03,14.43,40,0
    .goto 1449,56.16,16.35,32,0
    .goto 1449,57.93,20.36,40,0
    .goto 1449,51.93,20.63,28,0
    .goto 1449,46.5,21.35,38,0
    .goto 1449,53.36,30.44,21,0
    .goto 1449,56.51,30.32,40,0
    .goto 1449,50.8,34.5,40,0
    .complete -4145,3 >>Mate |cMC_ENEMY_Esfoladora Pétala Sangrenta|r
    .goto 1449,36.26,65.16
    .complete -3882,1 >>Colete |cMC_LOOT_Osso de Dinossauro|r (Osso de Dinossauro)
    .goto 1449,34.9,62.8,40,0
    .goto 1449,43.93,61.75,15,0
    .goto 1449,46.75,63.81,17,0
    .goto 1449,50.87,62.59,34,0
    .goto 1449,50.3,71.27,23,0
    .goto 1449,56.48,71.7,40,0
    .goto 1449,57.2,80.4,40,0
    .goto 1449,60.1,62.1,40,0
    .complete -4503,1 >>Colete |cMC_LOOT_Escama de Dimetrodonte Palmado|r (Dimetrodonte Ancião, Dimetrodonte Jovem, Dimetrodonte)
    .goto 1449,36.1,66.9,40,0
    .goto 1449,33.8,76.1,40,0
    .goto 1449,39.4,80.2,40,0
    .goto 1449,40.2,52.1,40,0
    .goto 1449,41.91,42.85,23,0
    .goto 1449,40.91,38.4,40,0
    .goto 1449,40.05,30.62,40,0
    .goto 1449,39.9,25.14,40,0
    .complete -4145,2 >>Mate |cMC_ENEMY_Laçadora Pétala Sangrenta|r
step
    >>|cffffd100Equipamento de Pesquisa|r
    >>O equipamento perdido da expedição está na selva a sudoeste.
    .goto 1449,38.34,65.87,8,0
    .goto 1449,38.47,66.31,8,0
    .complete -3881,2 >>Colete |cMC_LOOT_Equipamento de Pesquisa|r (Equipamento de Pesquisa)
step
    .se onquest,4496
    >>|cffffd100{area:540=The Slithering Scar}|r
    >>Cuidado: as Gorishi Trabalhadoras que caem abaixo de 45% de vida têm 50% de chance de chamar ajuda de aliados num raio de 25 metros. As Guardas da Colmeia (54) e a Rainha ficam dentro da colmeia: mate as Trabalhadoras e as Vespas do lado de fora.
    .goto 1449,46.4,73.4,40,0
    .goto 1449,44.4,76.7,40,0
    .goto 1449,47.7,76.5,40,0
    .goto 1449,44,80.8,40,0
    .goto 1449,51.6,73.1,26,0
    .goto 1449,50.9,76.9,40,0
    .complete -4496,1 >>Colete |cMC_LOOT_Glândula Odorífera Gorishi|r (Gorishi Aniquiladora, Vespa Gorishi, Gorishi Aguilhante)
step
    >>|cffffd100{area:540=The Slithering Scar}|r
    .goto 1449,48.7,85.3
    .complete -3883,1 >>Use |cMC_LOOT_Frasco para Amostra Vazio|r
    .use 11132
    .goto 1449,48.7,85.3
    .complete -3883,1 >>Colete |cMC_LOOT_Amostra de Parede de Colmeia|r (Gorishi Hive Hatchery)
step
    >>|cffffd100Torwa Mateiro|r
    >>Torwa Mateiro acampa no canto sudeste da cratera.
    .goto 1449,71.51,76.01
    .accept 4290 >>Aceite A dieta de Lar'korwi - |cMC_FRIENDLY_Torwa Mateiro|r
    .req nivel=48
    .goto 1449,71.51,76.01
    .accept 87492 >>Aceite Uncanny Crystal - |cMC_FRIENDLY_Torwa Mateiro|r |cff9a9a9a(Torwa Mateiro: Uncanny Crystal, a uma curta cavalgada a oeste do acampamento dele)|r
    .req nivel=50
    .goto 1449,71.51,76.01
    .accept 4289 >>Aceite Os macacos de Un'Goro - |cMC_FRIENDLY_Torwa Mateiro|r |cff9a9a9a(Torwa Mateiro: Os macacos de Un'Goro, os gorilas do platô a nordeste no circuito dos pilares)|r
    .req nivel=47
step
    .se onquest,87494
    >>|cffffd100Torwa Mateiro|r
    .goto 1449,71.51,76.01
    .turnin -87494 >>Entregue Microcrystal Contamination - |cMC_FRIENDLY_Torwa Mateiro|r
step
    >>|cffffd100Carcaça de Manguadonte Fresca|r
    >>Ao norte de Torwa, um Debulhadon morto jaz junto à água. O Cristal Azul Danificado está no chão a uma curta cavalgada a oeste do acampamento de Torwa Mateiro.
    .goto 1449,68.39,56.87,8,0
    .goto 1449,68.43,57.59,8,0
    .goto 1449,68.54,57.18,8,0
    .goto 1449,68.63,56.44,8,0
    .goto 1449,68.83,57.07,8,0
    .goto 1449,68.87,57.64,8,0
    .goto 1449,69.12,57.16,8,0
    .complete -4290,1 >>Colete |cMC_LOOT_Pedaço de Carcaça de Manguadonte|r (Carcaça de Manguadonte Fresca)
    .goto 1449,66.3,75.2
    .complete -87492,1 >>Colete |cMC_LOOT_Cristal Azul Danificado|r (Damaged Blue Crystal)
step
    >>|cffffd100Torwa Mateiro|r
    .goto 1449,71.51,76.01
    .turnin -4290 >>Entregue A dieta de Lar'korwi - |cMC_FRIENDLY_Torwa Mateiro|r
    .goto 1449,71.51,76.01
    .turnin -87492 >>Entregue Uncanny Crystal - |cMC_FRIENDLY_Torwa Mateiro|r
    .goto 1449,71.51,76.01
    .accept 4291 >>Aceite O olfato de Lar'korwi - |cMC_FRIENDLY_Torwa Mateiro|r
    .req nivel=48;pre=4290
step
    >>|cffffd100Fêmeas de Lar'korwi|r
    >>As Fêmeas de Lar'korwi rondam a selva a noroeste de Torwa Mateiro.
    .goto 1449,67,73,40,0
    .goto 1449,61.72,71.35,22,0
    .goto 1449,62.42,65.91,20,0
    .goto 1449,67.3,60.61,40,0
    .goto 1449,62.5,78.5,40,0
    .goto 1449,58.38,77.8,15,0
    .complete -4291,1 >>Colete |cMC_LOOT_Glândula de Feromônio de Ravassauro|r (Lar'korwi Fêmea)
step
    >>|cffffd100Bote Naufragado|r
    >>A jangada está na margem do lago a sudeste; a pequena mochila fica na água ao lado dela.
    .goto 1449,63.22,68.8
    .accept 3844 >>Aceite É segredo para todo mundo - |cMC_FRIENDLY_Bote Naufragado|r
    .req nivel=47
    .goto 1449,63,69.04
    .turnin -3844 >>Entregue É segredo para todo mundo - |cMC_FRIENDLY_Um Pacote Pequeno|r
    .goto 1449,63,69.04
    .accept 3845 >>Aceite É segredo para todo mundo - |cMC_FRIENDLY_Um Pacote Pequeno|r
    .req nivel=47;pre=3844
    .goto 1449,63.1,69.1
    .complete -3845,1 >>Colete |cMC_LOOT_Bússola Grande|r
    .goto 1449,63.1,69.1
    .complete -3845,2 >>Colete |cMC_LOOT_Mapa em de Pergaminho Enrolado|r
    .goto 1449,63.1,69.1
    .complete -3845,3 >>Colete |cMC_LOOT_Chave de Cabeça de Leão|r
step
    >>|cffffd100Torwa Mateiro|r
    .goto 1449,71.51,76.01
    .turnin -4291 >>Entregue O olfato de Lar'korwi - |cMC_FRIENDLY_Torwa Mateiro|r
step
    >>|cffffd100Açoitadeiras e Látegas|r
    >>Siga para o norte pelo lado leste. Açoitadeiras e Látegas Pétala Sangrenta enchem a selva.
    .goto 1449,75.1,48.6,40,0
    .goto 1449,72.3,39.2,40,0
    .goto 1449,67.78,33.35,40,0
    .goto 1449,65.35,35.65,40,0
    .goto 1449,65.82,29.31,40,0
    .goto 1449,61.1,27.6,40,0
    .goto 1449,57.77,36.44,40,0
    .goto 1449,60.4,40.1,40,0
    .complete -4145,4 >>Mate |cMC_ENEMY_Látega Pétala Sangrenta|r
step
    >>|cffffd100{zone:1449=Un'Goro Crater}: vá matando estes pelo caminho|r
    >>O caixote da expedição está num acampamento abandonado na selva a leste.
    .goto 1449,74.5,44.1,40,0
    .goto 1449,74.3,37.5,40,0
    .goto 1449,68.8,33.85,40,0
    .goto 1449,64.68,30.64,40,0
    .goto 1449,67.43,25.35,32,0
    .goto 1449,69.42,22.64,40,0
    .goto 1449,61.1,38.8,40,0
    .goto 1449,56.5,35.67,40,0
    .complete -4145,1 >>Mate |cMC_ENEMY_Açoitadeira Pétala Sangrenta|r
    .goto 1449,68.5,36.5
    .complete -3881,1 >>Colete |cMC_LOOT_Caixote de Comestíveis|r (Caixote de Comestíveis)
step
    >>|cffffd100{area:541=Marshal's Refuge}|r
    .goto 1449,44.12,11.68
    .turnin -4503 >>Entregue O Chislo quer voar! - |cMC_FRIENDLY_Chislo|r
    .goto 1449,45.48,8.88
    .turnin -4145 >>Entregue Lário e Melco - |cMC_FRIENDLY_Lário|r
    .goto 1449,45.48,8.88
    .accept 4147 >>Aceite Oficina do Marlon - |cMC_FRIENDLY_Lário|r
    .req nivel=47;pre=4145
    .goto 1449,44.77,8.02
    .turnin -3845 >>Entregue É segredo para todo mundo - |cMC_FRIENDLY_Linken|r
    .goto 1449,44.77,8.02
    .accept 3908 >>Aceite É segredo para todo mundo - |cMC_FRIENDLY_Linken|r
    .req nivel=47;pre=3845
    .goto 1449,43.82,7.24
    .turnin -3881 >>Entregue A salvação da expedição
    .goto 1449,43.82,7.24
    .turnin -3884 >>Entregue Diário de Williden
    .req pronta=1
    .goto 1449,43.78,7.35
    .turnin -3883 >>Entregue Ecologia forânea
    .goto 1449,43.43,7.54
    .turnin -3882 >>Entregue Osso duro de roer - |cMC_FRIENDLY_Chispa Minanilo|r
    .goto 1449,41.83,2.57
    .turnin -4284 >>Entregue Cristais de poder - |cMC_FRIENDLY_J.D. Neri|r
    .goto 1449,41.83,2.57
    .accept 4285 >>Aceite A torre norte - |cMC_FRIENDLY_J.D. Neri|r
    .req nivel=47;pre=4284
    .goto 1449,41.83,2.57
    .accept 4287 >>Aceite A torre leste - |cMC_FRIENDLY_J.D. Neri|r
    .req nivel=47;pre=4284
    .goto 1449,41.83,2.57
    .accept 4288 >>Aceite A torre oeste - |cMC_FRIENDLY_J.D. Neri|r
    .req nivel=47;pre=4284
    .goto 1449,43.57,8.33
    .accept 4492 >>Aceite Perdido! - |cMC_FRIENDLY_Espraga Froque|r
    .req nivel=50
    >>Guarde Oficina do Marlon de Lário e a carta de Linken para guias futuros.
step
    >>|cffffd100Pilar do Norte|r
    >>O pilar fica na encosta a leste do refúgio.
    .goto 1449,56.52,12.54
    .complete -4285,1 >>Interaja com |cMC_PICK_Torre de Cristal Norte|r
step
    >>|cffffd100Gorilas|r
    >>Os gorilas vivem no platô a nordeste: Torwa Mateiro quer duas peles de cada tipo, e os Trovejantes (52-53) são os maiores. Fique fora da caverna mais funda: U'cha mora lá.
    .goto 1449,67.52,16.75
    .turnin -4243 >>Entregue Procura-se A-Me 01 - |cMC_FRIENDLY_A-Me 01|r
    .goto 1449,68.5,16.9,40,0
    .goto 1449,67.9,14.9,40,0
    .goto 1449,65.5,15.9,40,0
    .goto 1449,62.6,19.7,15,0
    .goto 1449,62.2,17.4,40,0
    .complete -4289,1 >>Colete |cMC_LOOT_Pelagem de Gorila de Un'Goro|r (Gorila de Un'Goro)
    .goto 1449,68.5,16.9,40,0
    .goto 1449,67.9,14.9,40,0
    .goto 1449,65.5,15.9,40,0
    .goto 1449,62.2,17.4,40,0
    .complete -4289,2 >>Colete |cMC_LOOT_Pelagem de Pisoteador de Un'Goro|r (Pisoteador de Un'Goro)
    .goto 1449,68.5,16.9,40,0
    .goto 1449,67.9,14.9,40,0
    .goto 1449,65.5,15.9,40,0
    .goto 1449,62.2,17.4,40,0
    .complete -4289,3 >>Colete |cMC_LOOT_Pelagem de Trovejador de Un'Goro|r (Trovejador de Un'Goro)
    >>Depois A-Me 01 quer Carcaça de Mithril, um item de Engineering. Pule, a menos que tenha um.
step
    >>|cffffd100{zone:1449=Un'Goro Crater}: vá matando estes pelo caminho|r
    >>Cuidado: as Gorishi Trabalhadoras podem chamar ajuda num raio de 25 m quando ficam abaixo de 45% de vida; os silitídeos soltam {spell:8137=Silithid Pox}, e as Escavadoras e a Guarda da Colmeia usam {spell:14120=Tunneler Acid}.
    .goto 1449,69.4,21.8,40,0
    .goto 1449,59.7,34.7,40,0
    .goto 1449,57.4,36.6,40,0
    .goto 1449,50.3,47.7,40,0
    .goto 1449,39.9,38.1,40,0
    .goto 1449,33.1,22.4,40,0
    .goto 1449,49.7,15.9,40,0
    .goto 1449,40.8,59.7,40,0
    .complete -4496,2 >>Colete |cMC_LOOT_Solo de Un'Goro|r (Látega Pétala Sangrenta, Guarda da Colmeia Gorishi, Gorishi Trabalhadora)
step
    >>|cffffd100Pilar do Leste|r
    >>Desça pelo lado leste da cratera até o pilar nos penhascos a leste.
    .goto 1449,77.16,49.98
    .complete -4287,1 >>Interaja com |cMC_PICK_Torre de Cristal Leste|r
step
    >>|cffffd100Torwa Mateiro|r
    >>O acampamento de Torwa Mateiro fica no canto sudeste, a uma curta cavalgada de {area:1942=The Marshlands}.
    .goto 1449,71.51,76.01
    .turnin -4289 >>Entregue Os macacos de Un'Goro - |cMC_FRIENDLY_Torwa Mateiro|r
step
    .se onquest,87494
    >>|cffffd100Torwa Mateiro|r
    .goto 1449,71.51,76.01
    .turnin -87494 >>Entregue Microcrystal Contamination - |cMC_FRIENDLY_Torwa Mateiro|r
step
    >>|cffffd100Pilar do Oeste|r
    >>Atravesse o sul da cratera até o pilar nos penhascos a oeste.
    .goto 1449,23.86,59.19
    .complete -4288,1 >>Interaja com |cMC_PICK_Torre de Cristal Oeste|r
step
    >>|cffffd100Pterrordax Frenético: vá matando estes pelo caminho|r
    >>Os Pterrordax Frenético voam sobre os penhascos a oeste, em volta do pilar. Cuidado: os maiores têm nível 54: puxe um de cada vez.
    .goto 1449,21.3,60,40,0
    .goto 1449,23.8,59.8,40,0
    .goto 1449,27.7,55,40,0
    .goto 1449,28.5,46.9,40,0
    .goto 1449,32.5,42.7,40,0
    .goto 1449,34.4,44.9,40,0
    .goto 1449,34.6,39.7,40,0
    .goto 1449,32.6,37.2,40,0
    .complete -4501,2 >>Mate |cMC_ENEMY_Pterrordax Frenético|r
step
    >>|cffffd100Gualter|r
    >>O goblin Gualter fica em {area:543=Golakka Hot Springs}, logo a leste do pilar.
    .goto 1449,30.83,50.54
    .accept 974 >>Aceite Morno... morno... quente! - |cMC_FRIENDLY_Gualter|r
    .req nivel=51
step
    >>|cffffd100Termômetro do Gualter|r
    .goto 1449,49.7,45.6
    .complete -974 >>Complete Morno... morno... quente!
step
    >>|cffffd100Gualter|r
    .goto 1449,30.94,50.25
    .turnin -974 >>Entregue Morno... morno... quente! - |cMC_FRIENDLY_Gualter|r
    .goto 1449,30.94,50.25
    .accept 980 >>Aceite As novas fontes - |cMC_FRIENDLY_Gualter|r
    .req nivel=51;pre=974
    >>Gualter manda você até Bruna Covaneve em {zone:1452=Winterspring}: guarde.
step
    >>|cffffd100Ringo|r
    .goto 1449,51.84,49.92
    .turnin -4492 >>Entregue Perdido! - |cMC_FRIENDLY_Ringo|r
    .goto 1449,51.84,49.92
    .accept 4491 >>Aceite O calor tá de matar - |cMC_FRIENDLY_Ringo|r
    .req nivel=50;pre=4492
step
    >>|cffffd100Escolte Ringo|r
    >>Leve Ringo para o norte até {area:541=Marshal's Refuge}. Quando ele desmaiar, use Cantil da Espraga nele para acordá-lo.
    .complete -4491 >>Complete O calor tá de matar
step
    >>|cffffd100J.D. Neri|r
    .goto 1449,43.57,8.33
    .turnin -4491 >>Entregue O calor tá de matar - |cMC_FRIENDLY_Espraga Froque|r
    .goto 1449,43.57,8.33
    .turnin -4501 >>Entregue Cuidado com os pterrordaxes - |cMC_FRIENDLY_Espraga Froque|r
    .goto 1449,41.83,2.57
    .turnin -4285 >>Entregue A torre norte - |cMC_FRIENDLY_J.D. Neri|r
    .goto 1449,41.83,2.57
    .turnin -4287 >>Entregue A torre leste - |cMC_FRIENDLY_J.D. Neri|r
    .goto 1449,41.83,2.57
    .turnin -4288 >>Entregue A torre oeste - |cMC_FRIENDLY_J.D. Neri|r
    .goto 1449,41.83,2.57
    .accept 4321 >>Aceite Entendendo tudo - |cMC_FRIENDLY_J.D. Neri|r
    .req nivel=47;todas=4285+4287+4288
    .goto 1449,41.83,2.57
    .turnin -4321 >>Entregue Entendendo tudo - |cMC_FRIENDLY_J.D. Neri|r
step
    >>|cffffd100Para {area:976=Gadgetzan}|r
    .goto 1446,52.5,27.9,20
step
    .se complete,5863
    >>|cffffd100Andi Lynn|r
    >>A Pedra de Regresso deixa você em {area:976=Gadgetzan}: Andi Lynn recebe {area:983=Dunemaul Compound}.
    .goto 1446,52.74,27.44
    .turnin -5863 >>Entregue O Complexo Dunamalho - |cMC_FRIENDLY_Andi Lynn|r
step
    .se complete,3362
    >>|cffffd100Tran'rek|r
    >>Tran'rek fica ao lado do mestre de mantícoras.
    .goto 1446,51.5,26.73
    .turnin -3362 >>Entregue Vale Moitagulhas - |cMC_FRIENDLY_Tran'rek|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,51.5,26.73
    .turnin -4504 >>Entregue Supergrudento - |cMC_FRIENDLY_Tran'rek|r
step
    .se onquest,4496
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,50.88,26.96
    .turnin -4496 >>Entregue Sururu na selva - |cMC_FRIENDLY_Alquimista Almofarrista|r
step << Hunter/Shaman
    >>|cffffd100{area:1637=Orgrimmar}|r
    >>Voe para {area:1637=Orgrimmar} e treine antes do barco para {area:16727=Powderfuse Port}: a parada em {zone:1458=Undercity} mais adiante neste guia não tem instrutor de Caçador nem de Xamã.
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
    .goto 1454,38.68,36.64 << Shaman
    .goto 1454,66.91,19.95 << Hunter
    .trainer >>Treine suas magias de classe
step << Hunter/Shaman
    >>|cffffd100De volta a {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Voe para {area:976=Gadgetzan}
step
    >>|cffffd100Barco para {area:16727=Powderfuse Port}|r
    .goto 1446,67,23.91
    .accept 4324 >>Aceite Yuka Parafuseta - |cMC_FRIENDLY_Yorba Parafuseta|r |cff9a9a9a(Yorba Parafuseta, junto ao cais: para Yuka Parafuseta em {area:251=Flame Crest}, mais adiante neste guia)|r
    .req nivel=48;fechada=4136
step
    >>|cffffd100{zone:1418=Badlands}|r
    >>Saia de {zone:2548=Riverglades} a pé para noroeste, ao norte de {area:16685=Twilight's Shroud}, rumo a {zone:1418=Badlands}.
    .goto 1418,3.4,48.1,20
step
    >>|cffffd100{area:340=Kargath}|r
    >>{area:340=Kargath} é construída nos penhascos, na borda oeste de {zone:1418=Badlands}.
    .goto 1418,3.5,48
    .accept 3821 >>Aceite Rochedo Malhorrendo - |cMC_FRIENDLY_Thal'trak Altapresa|r
    .req nivel=48
step
    .se group
    >>|cffffd100Coração Trovejante|r
    .goto 1418,3.25,48.23
    .accept 3906 >>Aceite Desarmonia das chamas - |cMC_FRIENDLY_Coração Trovejante|r
    .req nivel=48
step
    .se turnedin,3443
    .se level,>=,52
    >>|cffffd100Para {zone:1427=Searing Gorge}|r
    .goto 1427,39.1,39,20
step
    .se level,>=,52
    >>|cffffd100Kalaran Finalâmina|r
    .goto 1427,39.13,38.99
    .accept 3452 >>Aceite O invólucro da chama - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .req nivel=40;pre=3443
step
    .se onquest,3452
    .se level,>=,52
    >>|cffffd100O invólucro da chama|r
    .goto 1427,23.5,36.5
    .complete -3452,1 >>Colete |cMC_LOOT_Símbolo de Ragnaros|r (Xamã Sombrio do Crepúsculo, Guarda das Chamas do Crepúsculo)
step
    >>|cffffd100Kalaran Finalâmina|r
    .goto 1427,38.82,39.03
    .turnin -3452 >>Entregue O invólucro da chama - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .goto 1427,38.82,39.03
    .accept 3453 >>Aceite A Tocha da Retribuição - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .req nivel=40;pre=3452
step
    .se onquest,3453
    >>|cffffd100A Tocha da Retribuição|r
    >>Ouça a história de Kalaran Finalâmina mais uma vez.
    .goto 1427,39.1,39
    .complete -3453,1 >>Fale com |cMC_FRIENDLY_Kalaran Finalâmina|r
step
    >>|cffffd100Kalaran Finalâmina|r
    >>A Tocha da Retribuição está no chão aos pés de Kalaran Finalâmina; Escudeiro Maltraque está ao lado dele.
    .goto 1427,39.13,38.99
    .turnin -3453 >>Entregue A Tocha da Retribuição - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .goto 1427,39.13,38.99
    .accept 3454 >>Aceite A Tocha da Retribuição - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .req nivel=40;pre=3453
    .goto 1427,39.02,39.21
    .turnin -3454 >>Entregue A Tocha da Retribuição - |cMC_FRIENDLY_Tocha da Retribuição|r
    .goto 1427,38.97,39.29
    .accept 3462 >>Aceite Escudeiro Maltraque - |cMC_FRIENDLY_Kalaran Finalâmina|r
    .req nivel=40;pre=3454
    .goto 1427,39.09,39.26
    .turnin -3462 >>Entregue Escudeiro Maltraque - |cMC_FRIENDLY_Escudeiro Maltraque|r
    .goto 1427,39.09,39.26
    .accept 3463 >>Aceite Taca fogo neles! - |cMC_FRIENDLY_Escudeiro Maltraque|r
    .req nivel=40;pre=3462
step
    >>|cffffd100Braseiros Sentinela|r
    .goto 1427,33.3,54.5
    .complete -3463,4 >>Interaja com |cMC_PICK_Braseiro Sentinela|r
    .goto 1427,35.7,60.7
    .complete -3463,1 >>Interaja com |cMC_PICK_Braseiro Sentinela|r
    .goto 1427,44,60.9
    .complete -3463,2 >>Interaja com |cMC_PICK_Braseiro Sentinela|r
    .goto 1427,50.1,54.8
    .complete -3463,3 >>Interaja com |cMC_PICK_Braseiro Sentinela|r
step
    >>|cffffd100Escudeiro Maltraque|r
    .goto 1427,39.4,38.95
    .turnin -3463 >>Entregue Taca fogo neles! - |cMC_FRIENDLY_Escudeiro Maltraque|r
    .goto 1427,39.02,38.68
    .accept 3481 >>Aceite Berloques... - |cMC_FRIENDLY_Tesouro da Revoada Negra|r
    .req nivel=40;pre=3463
    .goto 1427,39.02,38.68
    .turnin -3481 >>Entregue Berloques... - |cMC_FRIENDLY_Tesouro da Revoada Negra|r
step
    .se !taxi,70
    .goto 1427,34.8,83,20
step
    .se onquest,3906
    >>|cffffd100Mestre Supremo Piro|r
    .goto 1427,25.4,80.1
    .complete -3906,1 >>Mate |cMC_ENEMY_Mestre Supremo Piro|r
step
    >>|cffffd100{area:251=Flame Crest}|r
    >>A montanha sai ao lado de {area:252=Blackrock Stronghold}, cheia de orcs de nível 55-57. Siga a estrada para o leste pelos penhascos ao norte até o acampamento da Horda em {area:251=Flame Crest}.
    .goto 1428,65.56,24.21
    .fp Flame Crest,70 >>Aprenda a rota de voo: {area:251=Flame Crest}
    .goto 1428,65.22,24.05
    .accept 4296 >>Aceite Tabuletas dos Sete - |cMC_FRIENDLY_Maxwort Uberraio|r
    .req nivel=50
    .goto 1428,65.17,23.97
    .accept 4726 >>Aceite Essência da Reprodução - |cMC_FRIENDLY_Vera Brequim|r
    .req nivel=50
    .goto 1428,65.92,22.02
    .turnin -4324 >>Entregue Yuka Parafuseta - |cMC_FRIENDLY_Yuka Parafuseta|r
step
    >>|cffffd100Sha'ni Altapresa|r
    >>Siga os penhascos para o sul até Rochedo Malhorrendo, a colina dos ogros Pirobucho. Os restos de Sha'ni Altapresa estão no sopé.
    .goto 1428,79.91,45.38
    .turnin -3821 >>Entregue Rochedo Malhorrendo - |cMC_FRIENDLY_Sha'ni Altapresa|r
step
    .se level,>=,53
    >>|cffffd100Sha'ni Altapresa|r
    >>Só a partir do nível 53: a próxima tarefa dela é Krom'Grul (54), que anda pelas cavernas de Rochedo Malhorrendo entre ogros de nível 50-53.
    .goto 1428,79.91,45.38
    .accept 3822 >>Aceite Krom'Grul - |cMC_FRIENDLY_Sha'ni Altapresa|r
    .req nivel=48;pre=3821
step
    .se onquest,3822
    >>|cffffd100Krom'Grul|r
    >>Krom'Grul anda pelas cavernas e túneis de mina de Rochedo Malhorrendo; se ele não estiver lá, limpe os ogros em volta das entradas até ele voltar.
    .goto 1428,79.66,47.43
    .complete -3822,1 >>Colete |cMC_LOOT_Argola Nasal de Sha'ni|r (Krom'Grul) |cff9a9a9a(No subterrâneo)|r
step
    .se turnedin,3481
    >>|cffffd100Ciro Terepento|r
    .goto 1428,94.89,31.6
    .accept 4022 >>Aceite O gosto das chamas - |cMC_FRIENDLY_Ciro Terepento|r |cff9a9a9a(No subterrâneo)|r
    .req nivel=52;pre=3481;fechada=4023
    .goto 1428,94.4,31.8
    .complete -4022,1 >>Colete |cMC_LOOT_Muda de Pele da Revoada Negra|r (Draco Negro Frenético) |cff9a9a9a(Muda de Pele da Revoada Negra, do tesouro)|r
    .goto 1428,95.1,31.6
    .complete -4022,2 >>Fale com |cMC_FRIENDLY_Ciro Terepento|r
    .goto 1428,95.22,31.64
    .turnin -4022 >>Entregue O gosto das chamas - |cMC_FRIENDLY_Ciro Terepento|r
step
    >>|cffffd100{area:250=Ruins of Thaurissan}: vá matando estes pelo caminho|r
    .goto 1428,80.23,28.97,40,0
    .goto 1428,85.6,32.2,40,0
    .goto 1428,89.3,32.1,40,0
    .goto 1428,91.8,31.9,40,0
    .goto 1428,91.9,36.9,40,0
    .complete -4726,1 >>Colete |cMC_LOOT_Essência da Reprodução|r (Essência da Reprodução)
    .goto 1428,81,28
    .complete -4726,1 >>Use |cMC_LOOT_Draco-incarcinatrix 900|r
    .use 12284
    .goto 1428,54.1,40.8
    .complete -4296,1 >>Colete |cMC_LOOT_Transcrição de Tabuleta|r (Tabuletas dos Sete)
step
    >>|cffffd100{area:251=Flame Crest}|r
    >>Volte para o nordeste até {area:251=Flame Crest}.
    .goto 1428,65.22,24.05
    .turnin -4296 >>Entregue Tabuletas dos Sete - |cMC_FRIENDLY_Maxwort Uberraio|r
    .goto 1428,65.17,23.97
    .turnin -4726 >>Entregue Essência da Reprodução - |cMC_FRIENDLY_Vera Brequim|r
    .goto 1428,65.17,23.97
    .accept 4808 >>Aceite Felnok Molaço - |cMC_FRIENDLY_Vera Brequim|r
    .req nivel=50;pre=4726
    >>Guarde a carta de Vera Brequim: Felnok Molaço fica em {area:2255=Everlook}, {zone:1452=Winterspring}.
step
    >>|cffffd100{area:340=Kargath}|r
    .fly Kargath,340 >>Voe para {area:340=Kargath}
step
    .se onquest,3822
    >>|cffffd100Thal'trak Altapresa|r
    .goto 1418,3.37,48.08
    .turnin -3822 >>Entregue Krom'Grul - |cMC_FRIENDLY_Thal'trak Altapresa|r
step
    .se complete,3906
    >>|cffffd100Coração Trovejante|r
    .goto 1418,3.25,48.23
    .turnin -3906 >>Entregue Desarmonia das chamas - |cMC_FRIENDLY_Coração Trovejante|r
step
    >>|cffffd100Voe para {area:1497=Undercity}|r
    .fly Undercity,1497 >>Voe para {area:1497=Undercity}
step
    >>|cffffd100Emissário Baltazar|r
    .goto 1458,67.01,42.74
    .accept 5094 >>Aceite Um chamado às armas: as Terras Pestilentas! - |cMC_FRIENDLY_Emissário Baltazar|r |cff9a9a9a(Emissário Baltazar, Trade Quarter, ao lado do mestre de voo)|r
    .req nivel=50;fechada=5096+5093+5095
step
    >>|cffffd100Urraca Convulserpe|r
    >>Urraca Convulserpe fica no Magic Quarter.
    .goto 1458,73.09,33.29
    .turnin -2782 >>Entregue O segredo de Rin'ji - |cMC_FRIENDLY_Urraca Convulserpe|r
    .goto 1458,73.09,33.29
    .turnin -8273 >>Entregue A gratidão de Urraca - |cMC_FRIENDLY_Urraca Convulserpe|r
step
    .se complete,2995
    >>|cffffd100Urraca Convulserpe|r
    >>Urraca Convulserpe fica no Magic Quarter.
    .goto 1458,73.09,33.29
    .turnin -2995 >>Entregue Linhas de comunicação - |cMC_FRIENDLY_Urraca Convulserpe|r
step
    >>|cffffd100{zone:1458=Undercity}|r
    .goto 1458,48.89,70.94
    .accept 3568 >>Aceite Corrupção líquida - |cMC_FRIENDLY_Químico Arnaldo|r
    .req nivel=45
    .goto 1458,49.8,68.65
    .turnin -864 >>Entregue Fale novamente com a Boticária Zilda - |cMC_FRIENDLY_Boticária Zilda|r
    .goto 1458,47.49,19.26 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,83.91,72.08 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.08,17.04 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Paladin/Rogue/Priest/Mage/Warlock
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83.3,72.3,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>Saia de {zone:1458=Undercity} e siga para o leste pela estrada através de {zone:1420=Tirisfal Glades} até o {area:152=The Bulwark}, o forte dos Renegados na fronteira.
    >>Equipe Ordem da Aurora Argêntea: as Pedras do Flagelo só caem enquanto você o usa.
    .goto 1420,83.04,68.88
    .turnin -5094 >>Entregue Um chamado às armas: as Terras Pestilentas! - |cMC_FRIENDLY_Alto-executor Arcabuz|r
    .goto 1420,83.04,68.88
    .accept 5096 >>Aceite Distrações escarlate - |cMC_FRIENDLY_Alto-executor Arcabuz|r
    .req nivel=50
    .goto 1420,83.08,69.09
    .collect 12814,1 >>Colete |cMC_LOOT_Chama Engarrafada|r (1) |cff9a9a9a(Chama Engarrafada, de Caixa de Explosivos ao lado de Arcabuz: Distrações escarlate, feita na volta)|r
    .goto 1420,83.11,68.58
    .turnin -5405 >>Entregue Ordem da Aurora Argêntea - |cMC_FRIENDLY_Oficial Argênteo Garush|r
step
    >>|cffffd100Janice Pedravil|r
    >>Volte alguns passos para o oeste até a Fazenda Pedravil, a primeira fazenda ao longo da estrada; Janice Pedravil espera na casa.
    .goto 1422,38.31,54.07
    .accept 5021 >>Aceite Antes tarde do que nunca - |cMC_FRIENDLY_Janice Pedravil|r |cff9a9a9a(No andar de cima)|r
    .req nivel=50
    .goto 1422,38.69,55.33
    .turnin -5021 >>Entregue Antes tarde do que nunca - |cMC_FRIENDLY_Embrulho da Janice|r
    .goto 1422,38.69,55.33
    .accept 5023 >>Aceite Antes tarde do que nunca - |cMC_FRIENDLY_Embrulho da Janice|r
    .req nivel=50;pre=5021
    >>Guarde o embrulho: Feitor Real Mesquita fica em {zone:1458=Undercity}. O próximo guia começa com Mulgris Riofundo, junto a {area:202=Writhing Haunt}, a sudeste daqui.
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/50-60/02-felwood
#levels 53-54
#name 53-54 {zone:1447=Azshara} & {zone:1448=Felwood}
#group Magrão Community
#next P:horde/50-60/03-winterspring

step
    >>|cffffd100Mulgris Riofundo|r
    >>Ele acampa junto a {area:202=Writhing Haunt}, a sudeste de {area:200=Dalson's Tears}.
    .goto 1422,53.58,64.66
    .accept 4984 >>Aceite A vida selvagem também sofre - |cMC_FRIENDLY_Mulgris Riofundo|r |cff9a9a9a(Lá dentro)|r
    .req nivel=51
step
    >>|cffffd100Lobos Doentes|r
    >>Os lobos vagam pelos campos entre Andorhal, {area:200=Dalson's Tears} e {area:202=Writhing Haunt}. Termine-os na volta para o leste. Cuidado: os maiores têm nível 54: puxe um de cada vez.
    .goto 1422,50.7,63.9,40,0
    .goto 1422,51.7,60.8,40,0
    .goto 1422,51.3,57.97,26,0
    .goto 1422,46.02,59.04,37,0
    .goto 1422,42.91,56.77,23,0
    .goto 1422,45.3,48.9,40,0
    .goto 1422,44.6,46.1,40,0
    .goto 1422,47.3,47.2,40,0
    .complete -4984,1 >>Mate |cMC_ENEMY_Lobo Doente|r
step
    >>|cffffd100Casa da fazenda de {area:200=Dalson's Tears}|r
    >>O diário fica na casa da fazenda, o armário fica lá dentro e a casinha fica atrás dela. Um Esqueleto Errante leva a chave da casinha; Fazendeiro Dalson sai quando você abre a casinha e leva a chave do armário.
    .goto 1422,47.74,50.73
    .turnin -5058 >>Entregue Diário da Sra. Dalson - |cMC_FRIENDLY_Diário da Sra. Dalson|r
    .goto 1422,47.7,49.9
    .collect 12738,1 >>Colete |cMC_LOOT_Chave da Casinha dos Dalson|r (1)
    .goto 1422,48.1,49.7
    .collect 12739,1 >>Colete |cMC_LOOT_Chave do Armário dos Dalson|r (1)
    .goto 1422,47.98,49.61
    .turnin -5059 >>Entregue Trancafiado - |cMC_FRIENDLY_Casinha|r
    .goto 1422,47.34,49.69
    .turnin -5060 >>Entregue Trancafiado - |cMC_FRIENDLY_Armário Trancado|r
step
    >>|cffffd100Mulgris Riofundo|r
    .goto 1422,53.56,64.51
    .turnin -4984 >>Entregue A vida selvagem também sofre - |cMC_FRIENDLY_Mulgris Riofundo|r
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83.2,68.5,20
step
    .se !onquest,5096
    .se !turnedin,5096
    >>|cffffd100Alto-executor Arcabuz|r
    >>Você perdeu isto na visita anterior da rota a esta região: vem primeiro agora. É rápido e abre as missões seguintes.
    .goto 1420,83.04,68.88
    .accept 5096 >>Aceite Distrações escarlate - |cMC_FRIENDLY_Alto-executor Arcabuz|r
    .req nivel=50
    .goto 1420,83.08,69.09
    .collect 12814,1 >>Colete |cMC_LOOT_Chama Engarrafada|r (1) |cff9a9a9a(Chama Engarrafada, de Caixa de Explosivos ao lado de Arcabuz)|r
step
    .se onquest,5096
    .se !has,12814,1
    .se !complete,5096
    >>|cffffd100Caixa de Explosivos|r
    >>Distrações escarlate precisa de uma Chama Engarrafada para incendiar a tenda de comando: pegue uma de Caixa de Explosivos ao lado de Alto-executor Arcabuz.
    .goto 1420,83.08,69.09
    .collect 12814,1 >>Colete |cMC_LOOT_Chama Engarrafada|r (1) |cff9a9a9a(Chama Engarrafada, de Caixa de Explosivos)|r
step
    .se !turnedin,5096
    >>|cffffd100Acampamento avançado Escarlate|r
    >>De {area:152=Bulwark}, siga a estrada para leste até {zone:1422=Western Plaguelands}. As tendas da Cruzada Escarlate ficam logo depois da fazenda Pedravil, entre {area:199=Felstone Field} e {area:200=Dalson's Tears}. Incendeie a tenda de comando com Chama Engarrafada e finque o estandarte do Flagelo.
    .complete -5096 >>Complete Distrações escarlate
step
    >>|cffffd100{area:152=Bulwark}|r
    >>Cavalgue para sudoeste, passando pela fazenda Pedravil, e siga a estrada para o oeste de volta a {area:152=Bulwark}.
    .goto 1420,83.11,68.58
    .turnin -5407 >>Entregue Pedra do Flagelo do Invasor - |cMC_FRIENDLY_Oficial Argênteo Garush|r
    .req pronta=1
    .goto 1420,83.11,68.58
    .turnin -5408 >>Entregue Pedra do Flagelo do Lacaio - |cMC_FRIENDLY_Oficial Argênteo Garush|r
    .req pronta=1
    .goto 1420,83.04,68.88
    .turnin -5096 >>Entregue Distrações escarlate - |cMC_FRIENDLY_Alto-executor Arcabuz|r
    .goto 1420,83.04,68.88
    .accept 5098 >>Aceite Você não vê as torres? - |cMC_FRIENDLY_Alto-executor Arcabuz|r
    .req nivel=50;pre=5096
    .goto 1420,83.04,68.88
    .accept 5228 >>Aceite Os caldeirões do Flagelo - |cMC_FRIENDLY_Alto-executor Arcabuz|r
    .req nivel=50;pre=5096
    .goto 1420,82.95,71.84
    .turnin -5228 >>Entregue Os caldeirões do Flagelo - |cMC_FRIENDLY_Sacerdotisa Sombria Vandis|r
    .goto 1420,82.95,71.84
    .accept 5229 >>Aceite Alvo: Campo Pedravil - |cMC_FRIENDLY_Sacerdotisa Sombria Vandis|r
    .req nivel=50;pre=5228
    >>As torres de vigia de Arcabuz e o caldeirão de Vandis ficam para uma visita posterior: guarde-as.
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,61.8,59.2,20
step << Paladin
    .se level,>=,54
    >>|cffffd100Instrutor de paladino|r
    .goto 1420,60.15,52.6 << Paladin
    .trainer >>Treine suas magias de classe |cff9a9a9a(Shária Calmafonte em {zone:1420=Tirisfal Glades}; {zone:1454=Orgrimmar} não tem instrutor de paladino)|r << Paladin
step
    >>|cffffd100Zepelim para {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.9,20
step
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,51.5,45.6,20
step
    .se complete,4300
    >>|cffffd100Sona'rima|r
    .goto 1454,55.49,34.12
    .turnin -4300 >>Entregue Armas de gume de osso - |cMC_FRIENDLY_Sona'rima|r
step
    >>|cffffd100Voe para {area:1237=Valormok}|r
    .fly Valormok,1237 >>Voe para {area:1237=Valormok}
step
    >>|cffffd100{area:1237=Valormok}|r
    .goto 1447,22.43,51.46
    .accept 3517 >>Aceite Roubando conhecimento - |cMC_FRIENDLY_Jediga|r
    .req nivel=45
    .goto 1447,22.27,51.55
    .accept 3505 >>Aceite Traição - |cMC_FRIENDLY_Ag'tor Punho de Sangue|r
    .req nivel=44
    .goto 1447,22.4,51.88
    .accept 91568 >>Aceite Long Walks on the Beach - |cMC_FRIENDLY_Izvi Dourafitz|r
    .req nivel=45
    .goto 1447,22.4,51.88
    .accept 91569 >>Aceite Blue Gold - |cMC_FRIENDLY_Izvi Dourafitz|r |cff9a9a9a(Izvi Dourafitz: Blue Gold, uma varinha dos arcanistas elfos sangrentos)|r
    .req nivel=45
step
    >>|cffffd100{area:1221=Ruins of Eldarath}: vá matando estes pelo caminho|r
    >>Siga para o leste até as ruínas na costa. As quatro tábuas estão entre as ruínas, guardadas por nagas Açoitadores (52-55): puxe um de cada vez.
    .goto 1447,34.2,57.8,8,0
    .goto 1447,34.65,55.61,8,0
    .goto 1447,34.78,51.35,8,0
    .goto 1447,35.7,56.51,8,0
    .goto 1447,35.9,59,8,0
    .goto 1447,36.11,59.86,8,0
    .goto 1447,36.2,52.6,8,0
    .goto 1447,36.4,53.94,8,0
    .complete -3517,3 >>Colete |cMC_LOOT_Tabuleta de Markri|r (Tabuleta de Markri)
    .goto 1447,34.1,50.5,8,0
    .goto 1447,34.3,55.2,8,0
    .goto 1447,35.15,55.98,8,0
    .goto 1447,35.19,58.02,8,0
    .goto 1447,35.79,56.43,8,0
    .goto 1447,35.9,59,8,0
    .goto 1447,35.93,53.58,8,0
    .goto 1447,36,57.6,8,0
    .complete -3517,1 >>Colete |cMC_LOOT_Tabuleta de Beth'Amara|r (Tabuleta de Beth'Amara)
    .goto 1447,34.59,55.64,8,0
    .goto 1447,34.62,57.08,8,0
    .goto 1447,35.6,55.9,8,0
    .goto 1447,35.9,53.5,8,0
    .goto 1447,36.1,59.9,8,0
    .goto 1447,36.44,53.91,8,0
    .goto 1447,36.74,56.33,8,0
    .goto 1447,36.9,49.6,8,0
    .complete -3517,4 >>Colete |cMC_LOOT_Tabuleta de Sael'hai|r (Tabuleta de Sael'hai)
    .goto 1447,34,59.9,8,0
    .goto 1447,34.8,53.3,8,0
    .goto 1447,35.4,58.5,8,0
    .goto 1447,35.5,52.3,8,0
    .goto 1447,35.6,49.6,8,0
    .goto 1447,35.79,55.27,8,0
    .goto 1447,35.9,51.2,8,0
    .goto 1447,36,56.9,8,0
    .complete -3517,2 >>Colete |cMC_LOOT_Tabuleta de Jin'yael|r (Tabuleta de Jin'yael)
step
    >>|cffffd100Escavadores Makrinni|r
    .goto 1447,44.08,56.25,8,0
    .goto 1447,44.2,58.01,8,0
    .goto 1447,44.25,52.88,8,0
    .goto 1447,44.69,48.85,8,0
    .goto 1447,44.78,61.9,8,0
    .goto 1447,44.87,47.33,8,0
    .goto 1447,45.47,54.03,8,0
    .goto 1447,45.55,45.45,8,0
    .complete -91568,1 >>Colete |cMC_LOOT_Fragmento de Tesouro Altaneiro|r (Loose Sand)
step
    >>|cffffd100Ekkal|r
    >>Continue para nordeste pelo centro de {zone:1447=Azshara}: Ekkal acampa junto à estrada.
    .goto 1447,41.9,38.87
    .accept 86746 >>Aceite The Legashi Threat - |cMC_FRIENDLY_Ekkal|r |cff9a9a9a(Ekkal: The Legashi Threat, os sátiros ao norte do acampamento dos elfos sangrentos)|r
step
    >>|cffffd100Kam'arawn|r
    >>Siga para nordeste até o acampamento do goblin nos penhascos acima da {area:1227=Bay of Storms}, logo ao norte dos elfos sangrentos.
    .goto 1447,53.37,21.8
    .accept 3601 >>Aceite Kam'arawn é a mãe! - |cMC_FRIENDLY_Kam'arawn|r
    .req nivel=47
step
    >>|cffffd100{area:1220=Thalassian Base Camp}|r
    >>Os elfos sangrentos acampam nos penhascos a nordeste, junto à {area:1227=Bay of Storms}. As quatro peças de equipamento de Kam'arawn estão nos caixotes em volta do acampamento; os Arcanistas Elfos Sangrentos carregam a varinha de Izvi Dourafitz. Cuidado: um Blackmaw Thrall, elite de nível 55-57, fica na borda oeste do acampamento: enfrente os elfos sangrentos pelo lado leste dele.
    .goto 1447,55.9,27.3,40,0
    .goto 1447,57,25.9,25,0
    .goto 1447,56.3,29.8,38,0
    .goto 1447,58.3,28,25,0
    .goto 1447,58.8,29.3,40,0
    .complete -3505,1 >>Mate |cMC_ENEMY_Recuperador Sanguinélfico|r
    .goto 1447,56.2,29.9
    .complete -3505,2 >>Mate |cMC_ENEMY_Topógrafo Sanguinélfico|r
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,1 >>Colete |cMC_LOOT_Bússola do Kam'arawn|r (Equipamento de Kam'arawn)
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,2 >>Colete |cMC_LOOT_Telescópio do Kam'arawn|r (Equipamento de Kam'arawn)
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,4 >>Colete |cMC_LOOT_Chinforímpola do Kam'arawn|r (Equipamento de Kam'arawn)
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,3 >>Colete |cMC_LOOT_Frango Recheado do Kam'arawn|r (Equipamento de Kam'arawn)
    .goto 1447,65.9,26.1,40,0
    .goto 1447,67.3,28.7,40,0
    .goto 1447,68.2,27,40,0
    .goto 1447,70,28.4,40,0
    .goto 1447,69.7,30.5,40,0
    .goto 1447,71.2,30.7,40,0
    .complete -91569,1 >>Colete |cMC_LOOT_Varinha Sifonadora de Mana|r (Blood Elf Arcanist) |cff9a9a9a(Varinha Sifonadora de Mana, dos Arcanistas Elfos Sangrentos)|r
step
    >>|cffffd100O acampamento da Maga Rimtori|r
    >>O acampamento de Rimtori fica no extremo leste do acampamento-base. Leia o Tomo Kaldorei da Evocação lá: no Forever, o Tomo Sin'dorei ao lado pede então os selos dos três oficiais do acampamento.
    .goto 1447,59.53,31.47
    .complete -3505 >>Complete Traição
    .goto 1447,59.51,31.3
    .turnin -3505 >>Entregue Traição - |cMC_FRIENDLY_Tomo Kaldorei da Evocação|r
    .goto 1447,59.44,31.36
    .accept 91497 >>Aceite Seals of the Sin'dorei - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r
    .req nivel=44;pre=3505
step
    >>|cffffd100Seals of the Sin'dorei|r
    >>Cada um dos três oficiais do acampamento (53) carrega um selo: Lieutenant Suncrest no centro do acampamento, Ranger Lydrea no extremo leste e Magister Hawkhelm, que patrulha a metade oeste: enfrente-o no lado leste da patrulha, onde a Seta aponta. Cuidado: o Blackmaw Thrall, elite de nível 55-57, fica na borda oeste do acampamento, perto do fim da patrulha de Hawkhelm: espere Hawkhelm voltar para o leste.
    .goto 1447,65.1,26.7,40,0
    .goto 1447,67.01,29.42,20,0
    .complete -91497,1 >>Colete |cMC_LOOT_Selo do Guardião|r (Lieutenant Suncrest) |cff9a9a9a(Selo do Guardião, de Lieutenant Suncrest)|r
    .goto 1447,57.9,29.4,16,0
    .goto 1447,56.75,27.29,20,0
    .complete -91497,2 >>Colete |cMC_LOOT_Selo do Guerreiro|r (Magister Hawkhelm) |cff9a9a9a(Selo do Guerreiro, de Magister Hawkhelm)|r
    .goto 1447,69.4,30,40,0
    .goto 1447,69.7,28.2,38,0
    .goto 1447,70.8,31.1,40,0
    .goto 1447,71.4,29.4,40,0
    .complete -91497,3 >>Colete |cMC_LOOT_Selo do Patrulheiro|r (Ranger Lydrea) |cff9a9a9a(Selo do Patrulheiro, de Ranger Lydrea)|r
step
    >>|cffffd100Maga Rimtori|r
    .goto 1447,59.44,31.36
    .turnin -91497 >>Entregue Seals of the Sin'dorei - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r
    .goto 1447,59.44,31.36
    .accept 91500 >>Aceite An Explosive Gambit - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r |cff9a9a9a(An Explosive Gambit)|r
    .req nivel=44;pre=91497
    .goto 1447,59.51,31.37
    .complete -91500,1 >>Colete |cMC_LOOT_Cabeça da Maga Rimtori|r (Maga Rimtori)
    .goto 1447,59.44,31.36
    .accept 91538 >>Aceite Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r |cff9a9a9a(Sin'dorei Tome of Summoning: para Jediga em {area:1237=Valormok})|r
    .req nivel=44;pre=91497
step
    >>|cffffd100Os sátiros Legashi|r
    .goto 1447,57.69,21.6
    .complete -86746,1 >>Mate |cMC_ENEMY_Sátiro Legashi|r
    .goto 1447,57.68,21.15
    .complete -86746,2 >>Mate |cMC_ENEMY_Ladino Legashi|r
    .goto 1447,57.71,21
    .complete -86746,3 >>Mate |cMC_ENEMY_Infernarauto Legashi|r
step
    >>|cffffd100Kam'arawn|r
    >>Volte para noroeste até Kam'arawn.
    .goto 1447,53.37,21.8
    .turnin -3601 >>Entregue Kam'arawn é a mãe! - |cMC_FRIENDLY_Kam'arawn|r
    .goto 1447,53.37,21.8
    .accept 5534 >>Aceite Equipamento "Sumido" de Kam'arawn - |cMC_FRIENDLY_Kam'arawn|r
    .req nivel=47;pre=3601
step
    >>Siga para o sul até a borda norte das {area:1221=Ruins of Eldarath}. As Sirenas e os Mirmidões Iralisca (50-52) dali carregam a runa de Kam'arawn; ela não cai com frequência, então avance pela borda até conseguir.
    .goto 1447,47.5,44.5
    .complete -5534,1 >>Colete |cMC_LOOT_Essa Tal Runa|r (Sirena Iralisca, Mirmidão Iralisca)
step
    >>|cffffd100Kam'arawn|r
    >>Volte para o norte até Kam'arawn com a runa e depois siga para sudoeste pela estrada.
    .goto 1447,53.37,21.8
    .turnin -5534 >>Entregue Equipamento "Sumido" de Kam'arawn - |cMC_FRIENDLY_Kam'arawn|r
step
    >>|cffffd100Ekkal|r
    >>Para sudoeste pela estrada: Ekkal recebe os sátiros.
    .goto 1447,41.9,38.87
    .turnin -86746 >>Entregue The Legashi Threat - |cMC_FRIENDLY_Ekkal|r
step
    >>|cffffd100Ag'tor Punho de Sangue|r
    >>Volte para oeste até {area:1237=Valormok}.
    .goto 1447,22.27,51.55
    .turnin -91500 >>Entregue An Explosive Gambit - |cMC_FRIENDLY_Ag'tor Punho de Sangue|r
    .goto 1447,22.27,51.55
    .accept 91531 >>Aceite Revenge Exacted - |cMC_FRIENDLY_Ag'tor Punho de Sangue|r |cff9a9a9a(Ag'tor Punho de Sangue: Revenge Exacted, para Belgrom Pedramalho em {zone:1454=Orgrimmar})|r
    .req nivel=44;pre=91500
    .goto 1447,22.43,51.46
    .turnin -3517 >>Entregue Roubando conhecimento - |cMC_FRIENDLY_Jediga|r
    .goto 1447,22.43,51.46
    .turnin -91538 >>Entregue Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Jediga|r
    .goto 1447,22.43,51.46
    .accept 91547 >>Aceite Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Jediga|r |cff9a9a9a(Jediga: o tomo vai para Zevrost em {zone:1454=Orgrimmar})|r
    .req nivel=44;pre=91538
    .goto 1447,22.4,51.88
    .turnin -91568 >>Entregue Long Walks on the Beach - |cMC_FRIENDLY_Izvi Dourafitz|r
    .goto 1447,22.4,51.88
    .turnin -91569 >>Entregue Blue Gold - |cMC_FRIENDLY_Izvi Dourafitz|r
    .goto 1447,22.43,51.46
    .accept 3541 >>Aceite Entrega para Sona'rima - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
    .goto 1447,22.43,51.46
    .accept 3542 >>Aceite Entrega para Andron Gante - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
    .goto 1447,22.43,51.46
    .accept 3561 >>Aceite Entrega para o Arquimago Tauriel - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
    .goto 1447,22.43,51.46
    .accept 3518 >>Aceite Entrega para Magatha - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
step
    >>|cffffd100Sanath Lim-yo|r
    .goto 1447,28.1,50.1,20
step
    >>|cffffd100Arquimago Tauriel|r
    >>O aprendiz no alto da torre manda você de volta para baixo.
    .goto 1447,29.27,40.26
    .turnin -3561 >>Entregue Entrega para o Arquimago Tauriel - |cMC_FRIENDLY_Arquimago Tauriel|r
    .goto 1447,29.27,40.26
    .accept 3565 >>Aceite O pagamento de Tauriel para Jediga - |cMC_FRIENDLY_Arquimago Tauriel|r
    .req nivel=45;pre=3561
step
    >>|cffffd100Jediga|r
    .goto 1447,22.43,51.46
    .turnin -3565 >>Entregue O pagamento de Tauriel para Jediga - |cMC_FRIENDLY_Jediga|r
step
    >>|cffffd100Voe para {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step
    >>|cffffd100Belgrom Pedramalho|r
    .goto 1454,75.11,34.13
    .turnin -91531 >>Entregue Revenge Exacted - |cMC_FRIENDLY_Belgrom Pedramalho|r
    .goto 1454,48.35,45.64
    .turnin -91547 >>Entregue Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Zevrost|r
    .goto 1454,55.49,34.12
    .turnin -3541 >>Entregue Entrega para Sona'rima - |cMC_FRIENDLY_Sona'rima|r
    .goto 1454,55.49,34.12
    .accept 3563 >>Aceite O pagamento de Sona'rima para Jediga - |cMC_FRIENDLY_Sona'rima|r
    .req nivel=45;pre=3541
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se level,>=,54
    >>|cffffd100Instrutor de classe|r
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,42.77,51.38 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step << Druid
    .se level,>=,54
    >>|cffffd100Instrutor de druida|r
    .goto 1456,76.88,27.24 << Druid
    .trainer >>Treine suas magias de classe |cff9a9a9a(Sheal Runa Totem em {zone:1412=Mulgore}; {zone:1454=Orgrimmar} não tem instrutor de druida)|r << Druid
step
    >>|cffffd100Voe para {area:1237=Valormok}|r
    .fly Valormok,1237 >>Voe para {area:1237=Valormok}
step
    >>|cffffd100Jediga|r
    .goto 1447,22.43,51.46
    .turnin -3563 >>Entregue O pagamento de Sona'rima para Jediga - |cMC_FRIENDLY_Jediga|r
step
    >>|cffffd100Voe para {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Voe para {area:431=Splintertree Post}
step
    >>|cffffd100{zone:1448=Felwood}|r
    .goto 1448,50.9,81.6,20
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    >>O acampamento dos druidas fica logo depois da fronteira.
    .goto 1448,50.87,81.6
    .accept 5156 >>Aceite Verificar a corrupção - |cMC_FRIENDLY_Taronn Pena Vermelha|r
    .req nivel=48
    .goto 1448,51.07,81.81
    .accept 86577 >>Aceite A Sampling of Putrescence - |cMC_FRIENDLY_Kelek Guardacéus|r |cff9a9a9a(Kelek Guardacéus, ao lado de Taronn Pena Vermelha: A Sampling of Putrescence, os órgãos dos ursos e lobos de {zone:1448=Felwood})|r
    .req nivel=48
    .goto 1448,51.03,82.18
    .accept 5155 >>Aceite Forças de Jaedenar - |cMC_FRIENDLY_Greta Musgo no Casco|r
    .req nivel=48
    .goto 1448,50.88,84.83
    .accept 8460 >>Aceite Aliando-se aos Presamatos - |cMC_FRIENDLY_Grazle|r |cff9a9a9a(Grazle, na borda sul do acampamento)|r
    .req nivel=45
    .goto 1448,46.73,83.18
    .accept 4102 >>Aceite Purificar Selva Maleva - |cMC_FRIENDLY_Maibess Brisa do Rio|r |cff9a9a9a(Maibess Brisa do Rio, no lado oeste do acampamento)|r
    .req nivel=48
step
    >>|cffffd100{area:1761=Deadwood Village}|r
    >>A aldeia dos furbolgs Lenha Morta fica logo ao sul do Santuário. Cada morte de Lenha Morta também aumenta sua reputação com {area:1769=Timbermaw Hold}; guarde as penas de cocar.
    .goto 1448,48.7,91,40,0
    .goto 1448,49.2,88.6,35,0
    .goto 1448,48.3,93.5,40,0
    .complete -8460,1 >>Mate |cMC_ENEMY_Guerreiro de Lenha Morta|r
    .goto 1448,46.4,89.6,40,0
    .goto 1448,48.3,89.2,40,0
    .goto 1448,48.5,92,40,0
    .complete -8460,3 >>Mate |cMC_ENEMY_Jardineiro de Lenha Morta|r
    .goto 1448,46.3,89.4,21,0
    .goto 1448,48.3,89.5,15,0
    .goto 1448,47.4,93.4,15,0
    .goto 1448,49.2,91.7,15,0
    .complete -8460,2 >>Mate |cMC_ENEMY_Desbravador de Lenha Morta|r
step
    >>|cffffd100Sul de {area:1763=Jaedenar}|r
    .goto 1448,38.7,60.8,40,0
    .goto 1448,36.5,61.9,15,0
    .goto 1448,35.1,60.3,40,0
    .complete -5155,1 >>Mate |cMC_ENEMY_Cão de Jaedenar|r
    .goto 1448,38.5,60.4,40,0
    .goto 1448,36.7,61.8,40,0
    .goto 1448,38.5,57.7,15,0
    .goto 1448,35.5,59.7,40,0
    .complete -5155,2 >>Mate |cMC_ENEMY_Guardião de Jaedenar|r
    .goto 1448,38.2,61.2,40,0
    .goto 1448,35.9,61.4,30,0
    .complete -5155,3 >>Mate |cMC_ENEMY_Adepto de Jaedenar|r
    .goto 1448,38.3,61.7,40,0
    .goto 1448,35.6,60.9,40,0
    .complete -5155,4 >>Mate |cMC_ENEMY_Sectário de Jaedenar|r
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    .goto 1448,51.03,82.18
    .turnin -5155 >>Entregue Forças de Jaedenar - |cMC_FRIENDLY_Greta Musgo no Casco|r
    .goto 1448,51.03,82.18
    .accept 5157 >>Aceite Coletar a água corrompida - |cMC_FRIENDLY_Greta Musgo no Casco|r
    .req nivel=48;pre=5155
    .goto 1448,50.88,84.83
    .turnin -8460 >>Entregue Aliando-se aos Presamatos - |cMC_FRIENDLY_Grazle|r
    .goto 1448,50.88,84.83
    .accept 8462 >>Aceite Fale com Nafien - |cMC_FRIENDLY_Grazle|r
    .req nivel=45;pre=8460
    .goto 1448,50.88,84.83
    .turnin -8466 >>Entregue Penas para Grazle - |cMC_FRIENDLY_Grazle|r
    .req pronta=1
step
    >>|cffffd100{area:1997=Bloodvenom Post}|r
    >>O acampamento da Horda logo ao norte de {area:1763=Jaedenar}.
    .goto 1448,34.4,53.92
    .fp Bloodvenom Post,48 >>Aprenda a rota de voo: Bloodvenom Post
    .goto 1448,34.71,52.72
    .accept 6162 >>Aceite A última batalha de um marido
    .req nivel=46
    .goto 1448,34.68,52.76
    .accept 4521 >>Aceite Guardiões selvagens - |cMC_FRIENDLY_Trull Ruinazar|r |cff9a9a9a(Trull Ruinazar: os corujursos ficam em {zone:1452=Winterspring})|r
    .req nivel=52
    .goto 1448,34.22,52.29
    .accept 4505 >>Aceite Poço da Corrupção - |cMC_FRIENDLY_Winna Perícon|r
    .req nivel=49
step
    >>|cffffd100Statue of Malorne|r
    >>A Estátua de Malorne fica logo ao sul do vale, junto à estrada para o norte: o bibelô dela inicia uma missão para Winna Perícon em {area:1997=Bloodvenom Post}.
    .goto 1448,42,47.3
    .accept 86612 >>Aceite Stag Lord's Bauble - |cMC_FRIENDLY_Statue of Malorne|r
    .req nivel=48
step
    >>|cffffd100Nafien|r
    >>A estrada termina em Nafien, do lado de fora do túnel de {area:1769=Timbermaw Hold}, no extremo nordeste.
    .goto 1448,64.7,8.12
    .turnin -8462 >>Entregue Fale com Nafien - |cMC_FRIENDLY_Nafien|r
    .goto 1448,64.7,8.12
    .accept 8461 >>Aceite Lenha Morta do Norte - |cMC_FRIENDLY_Nafien|r
    .req nivel=45
step
    >>|cffffd100{area:1762=Felpaw Village}|r
    .goto 1448,63.7,6.1,15,0
    .goto 1448,61.1,6.8,40,0
    .goto 1448,62.4,9.6,40,0
    .complete -8461,1 >>Mate |cMC_ENEMY_Vigia do Covil de Lenha Morta|r
    .goto 1448,63.1,8.2,35,0
    .goto 1448,61.1,8.4,26,0
    .goto 1448,63.1,10.8,37,0
    .goto 1448,60.3,5.91,21,0
    .complete -8461,2 >>Mate |cMC_ENEMY_Vingador de Lenha Morta|r
    .goto 1448,63,6.7,40,0
    .goto 1448,63.6,9.1,15,0
    .goto 1448,60.3,7.4,40,0
    .goto 1448,62.2,10.8,40,0
    .goto 1448,63,12.5,39,0
    .complete -8461,3 >>Mate |cMC_ENEMY_Xamã de Lenha Morta|r
step
    >>|cffffd100Nafien|r
    .goto 1448,64.7,8.12
    .turnin -8461 >>Entregue Lenha Morta do Norte - |cMC_FRIENDLY_Nafien|r
    .goto 1448,64.7,8.12
    .accept 8465 >>Aceite Fale com Salfa - |cMC_FRIENDLY_Nafien|r
    .req nivel=45;pre=8461
    .goto 1448,64.7,8.12
    .turnin -8467 >>Entregue Penas para Nafien - |cMC_FRIENDLY_Nafien|r
    .req pronta=1
    >>Guarde Fale com Salfa para {zone:1452=Winterspring}.
step
    .se onquest,8470
    .se rep,576,4
    >>|cffffd100{area:1769=Timbermaw Hold}|r
    .goto 1448,65.41,2.76
    .turnin -8470 >>Entregue Totem ritual de Lenha Morta - |cMC_FRIENDLY_Kernda|r
    .req pronta=1
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/50-60/03-winterspring
#levels 53-54
#name 53-54 {zone:1452=Winterspring} & {zone:1448=Felwood}
#group Magrão Community
#next P:horde/50-60/04-azshara

step
    >>|cffffd100Rumo a {zone:1452=Winterspring}|r
    .goto 1452,28,34.6,20
step
    >>|cffffd100Salfa|r
    >>Salfa fica bem na saída de {zone:1452=Winterspring} do túnel de {area:1769=Timbermaw Hold}, por onde você sai.
    .goto 1452,27.71,34.48
    .turnin -8465 >>Entregue Fale com Salfa - |cMC_FRIENDLY_Salfa|r
step
    >>|cffffd100Bruna Covaneve|r
    >>Siga para o sul saindo do túnel: Bruna Covaneve acampa entre as poças fumegantes de {area:2246=Frostfire Hot Springs}, no oeste do vale.
    .goto 1452,31.2,45.13
    .turnin -3908 >>Entregue É segredo para todo mundo - |cMC_FRIENDLY_Bruna Covaneve|r
    .goto 1452,31.2,45.13
    .accept 3909 >>Aceite O elixir Videre - |cMC_FRIENDLY_Bruna Covaneve|r
    .req nivel=47;pre=3908
    .goto 1452,31.2,45.13
    .accept 5082 >>Aceite A ameaça dos Invernosos - |cMC_FRIENDLY_Bruna Covaneve|r
    .req nivel=52
    .goto 1452,31.2,45.13
    .turnin -980 >>Entregue As novas fontes - |cMC_FRIENDLY_Bruna Covaneve|r
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,60.7,38.2,20
step
    >>|cffffd100{area:2255=Everlook}|r
    >>{area:2255=Everlook} é a cidade goblin no lado leste do vale, depois das colinas das Ferujas.
    .goto 1452,60.43,36.31
    .fp Everlook,53 >>Aprenda a rota de voo: {area:2255=Everlook}
    >>As missões de Gregor levam a outras zonas: guarde-as.
    .goto 1452,60.88,37.69
    .accept 3783 >>Aceite Eu yeti falar uma coisa... - |cMC_FRIENDLY_Umi Zombarruga|r
    .req nivel=52
    .goto 1452,61.3,38.9
    .accept 6029 >>Aceite O relatório de Visteterna - |cMC_FRIENDLY_Gregor Pedragris|r |cff9a9a9a(Gregor Pedragris, lá dentro)|r
    .req nivel=50
    .goto 1452,61.3,38.9
    .accept 6030 >>Aceite Duque Nicolau Zverenhoff - |cMC_FRIENDLY_Gregor Pedragris|r
    .req nivel=50
    .goto 1452,61.56,38.57
    .turnin -4808 >>Entregue Felnok Molaço - |cMC_FRIENDLY_Felnok Molaço|r
    .goto 1452,61.56,38.57
    .accept 4809 >>Aceite Chifres de ventogelante - |cMC_FRIENDLY_Felnok Molaço|r
    .req nivel=50;pre=4808
step
    >>|cffffd100Yetis Cardo de Gelo|r
    .goto 1452,64.9,40.2,40,0
    .goto 1452,67.7,46.3,40,0
    .goto 1452,71.5,40.2,40,0
    .goto 1452,57.8,29,40,0
    .goto 1452,55.67,30.04,40,0
    .goto 1452,53.39,35.89,15,0
    .goto 1452,52.05,37.39,28,0
    .goto 1452,50.8,40.1,40,0
    .complete -3783,1 >>Colete |cMC_LOOT_Pele Grossa de Yeti|r (Yeti Cardo de Gelo, Ladino Cardo de Gelo, Matriarca Cardo de Gelo)
step
    >>|cffffd100Quimeras Ventogelante|r
    .goto 1452,60.4,41.8,40,0
    .goto 1452,57.36,39.99,22,0
    .goto 1452,55.84,37.31,17,0
    .goto 1452,55.6,47.3,40,0
    .goto 1452,48.5,42.9,40,0
    .goto 1452,46.35,38.54,18,0
    .goto 1452,44.89,41.95,15,0
    .goto 1452,43.9,35.6,40,0
    .complete -4809,1 >>Colete |cMC_LOOT_Chifre Inteiriço de Quimera Ventogelante|r (Quimera Ventogelante, Assolador de Ventogelante)
step
    >>|cffffd100{area:2255=Everlook}|r
    .goto 1452,60.88,37.69
    .turnin -3783 >>Entregue Eu yeti falar uma coisa... - |cMC_FRIENDLY_Umi Zombarruga|r
    .goto 1452,60.88,37.69
    .accept 977 >>Aceite Eu yeti falar uma coisa... - |cMC_FRIENDLY_Umi Zombarruga|r
    .req nivel=52;pre=3783
    .goto 1452,61.56,38.57
    .turnin -4809 >>Entregue Chifres de ventogelante - |cMC_FRIENDLY_Felnok Molaço|r
    >>As Matriarcas e os Patriarcas que carregam os chifres de Umi são de nível 56-58: deixe-os para essa parada posterior.
step
    >>|cffffd100Ferujas Furiosas|r
    .goto 1452,59.7,36.8,40,0
    .goto 1452,58.4,34.5,40,0
    .goto 1452,58.17,32.76,28,0
    .goto 1452,60.2,33,40,0
    .goto 1452,62.2,31.8,40,0
    .goto 1452,60.9,29.9,40,0
    .goto 1452,59.1,28,40,0
    .goto 1452,56.27,29.81,40,0
    .complete -4521,1 >>Mate |cMC_ENEMY_Feruja Furiosa|r
step
    >>|cffffd100{area:2246=Frostfire Hot Springs}: vá matando estes pelo caminho|r
    .goto 1452,42.4,42.8,40,0
    .goto 1452,42.2,44.4,40,0
    .goto 1452,40.8,43.1,40,0
    .goto 1452,39.23,43.13,23,0
    .goto 1452,34.7,37,40,0
    .goto 1452,33.3,37,40,0
    .goto 1452,30.9,35.7,40,0
    .complete -5082,1 >>Mate |cMC_ENEMY_Desbravador Invernoso|r
    .goto 1452,41.4,42.7,40,0
    .goto 1452,39.9,43,40,0
    .goto 1452,39.6,44.3,40,0
    .goto 1452,32.84,36.99,40,0
    .goto 1452,30.1,36.4,40,0
    .complete -5082,3 >>Mate |cMC_ENEMY_Totêmico Invernoso|r
    .goto 1452,41.6,42.6,40,0
    .goto 1452,40,43.23,40,0
    .goto 1452,32.87,36.99,40,0
    .goto 1452,30.5,36.3,40,0
    .goto 1452,66.5,34.9,40,0
    .goto 1452,67.6,35.9,40,0
    .goto 1452,68.3,34.7,40,0
    .complete -5082,2 >>Mate |cMC_ENEMY_Vigia do Covil dos Invernosos|r
    .goto 1452,44.76,42.61,40,0
    .goto 1452,45.78,46.31,18,0
    .goto 1452,48.2,46.4,40,0
    .goto 1452,49.77,40.57,32,0
    .goto 1452,51.4,38.45,16,0
    .goto 1452,54.55,37.2,18,0
    .goto 1452,47.87,35.58,39,0
    .goto 1452,45.15,38.22,40,0
    .complete -4521,2 >>Mate |cMC_ENEMY_Feruja Maltrapilha|r
    .goto 1452,42.4,42.8,40,0
    .goto 1452,39.6,43.5,40,0
    .goto 1452,34.7,37,40,0
    .goto 1452,32.8,37.3,40,0
    .goto 1452,31.4,36.3,40,0
    .goto 1452,27.9,34.5,40,0
    .goto 1452,65.5,37.8,40,0
    .goto 1452,67.3,39.5,40,0
    .collect 12771,1 >>Colete |cMC_LOOT_Frasco Vazio de Aguardente|r (1) |cff9a9a9a(Frasco Vazio de Aguardente: cerca de um furbolg Invernoso em dez carrega um; continue matando-os até cair)|r
    .accept 5083 >>Aceite Aguardente Invernosa
    .req nivel=52;item=12771
step
    >>|cffffd100Bruna Covaneve|r
    .goto 1452,31.2,45.13
    .turnin -5082 >>Entregue A ameaça dos Invernosos - |cMC_FRIENDLY_Bruna Covaneve|r
    .goto 1452,31.2,45.13
    .turnin -5083 >>Entregue Aguardente Invernosa - |cMC_FRIENDLY_Bruna Covaneve|r
    .goto 1452,31.2,45.13
    .accept 5084 >>Aceite Cedendo à corrupção - |cMC_FRIENDLY_Bruna Covaneve|r
    .req nivel=52;pre=5083
    >>Cedendo à corrupção é entregue no Caldeirão de Lenha Morta em {zone:1448=Felwood}, numa viagem posterior.
step
    >>|cffffd100Voe para {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Voe para {area:431=Splintertree Post}
step
    >>|cffffd100Suserano Ror|r
    .goto 1448,48.2,94.3
    .complete -6162,1 >>Colete |cMC_LOOT_Garra do Suserano Ror|r (Suserano Ror)
step
    .se complete,5156
    >>|cffffd100Taronn Pena Vermelha|r
    .goto 1448,50.87,81.6
    .turnin -5156 >>Entregue Verificar a corrupção - |cMC_FRIENDLY_Taronn Pena Vermelha|r
step
    .se complete,5157
    >>|cffffd100Greta Musgo no Casco|r
    .goto 1448,51.03,82.18
    .turnin -5157 >>Entregue Coletar a água corrompida - |cMC_FRIENDLY_Greta Musgo no Casco|r
step
    .se complete,4102
    >>|cffffd100Maibess Brisa do Rio|r
    .goto 1448,46.73,83.18
    .turnin -4102 >>Entregue Purificar Selva Maleva - |cMC_FRIENDLY_Maibess Brisa do Rio|r
step
    .se complete,86577
    >>|cffffd100Kelek Guardacéus|r
    .goto 1448,51.07,81.81
    .turnin -86577 >>Entregue A Sampling of Putrescence - |cMC_FRIENDLY_Kelek Guardacéus|r
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    .goto 1448,51.03,82.18
    .accept 5158 >>Aceite À procura de auxílio espiritual - |cMC_FRIENDLY_Greta Musgo no Casco|r
    .req nivel=48;pre=5157
step
    >>|cffffd100O poço lunar Flamejade|r
    .goto 1448,32.3,66.6
    .complete -4505,1 >>Use |cMC_LOOT_Frasquinho Endurecido|r
    .use 12566
    .goto 1448,32.3,66.6
    .complete -4505,1 >>Colete |cMC_LOOT_Frasquinho Cheio|r (Poço Lunar Corrompido)
step
    >>|cffffd100{area:1997=Bloodvenom Post}|r
    .goto 1448,34.71,52.72
    .turnin -6162 >>Entregue A última batalha de um marido
    .goto 1448,34.22,52.29
    .turnin -4505 >>Entregue Poço da Corrupção - |cMC_FRIENDLY_Winna Perícon|r
    .goto 1448,34.22,52.29
    .turnin -86612 >>Entregue Stag Lord's Bauble - |cMC_FRIENDLY_Winna Perícon|r
    .goto 1448,34.22,52.29
    .accept 4506 >>Aceite Dentes-de-sabre corrompidos - |cMC_FRIENDLY_Winna Perícon|r
    .req nivel=49;pre=4505
    .goto 1448,34.68,52.76
    .turnin -4521 >>Entregue Guardiões selvagens - |cMC_FRIENDLY_Trull Ruinazar|r
    .goto 1448,34.68,52.76
    .accept 4741 >>Aceite Guardiões selvagens - |cMC_FRIENDLY_Trull Ruinazar|r
    .req nivel=52;pre=4521
step
    >>|cffffd100O gatinho da Winna Perícon|r
    .goto 1448,32.3,66.6
    .complete -4506,1 >>Use |cMC_LOOT_Porta-gato da Winna|r |cff9a9a9a(Porta-gato da Winna, no poço lunar Flamejade)|r
    .use 12565
    .goto 1448,34.26,52.32
    .complete -4506 >>Complete Dentes-de-sabre corrompidos |cff9a9a9a(Leve Dente-de-sabre Corrompido até Winna Perícon em {area:1997=Bloodvenom Post} e clique nele para entregá-lo.)|r
step
    >>|cffffd100Winna Perícon|r
    .goto 1448,34.22,52.29
    .turnin -4506 >>Entregue Dentes-de-sabre corrompidos - |cMC_FRIENDLY_Winna Perícon|r
step
    >>|cffffd100Voe para {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Voe para {area:1099=Camp Mojache}
step
    .se complete,4120
    >>|cffffd100Talo Casco de Espinhos|r
    .goto 1444,76.11,43.7
    .turnin -4120 >>Entregue A força da corrupção - |cMC_FRIENDLY_Talo Casco de Espinhos|r
step
    .se onquest,3909
    >>|cffffd100Raiz do Mal|r
    .goto 1444,44.5,10.2
    .collect 11242,1 >>Colete |cMC_LOOT_Raiz do Mal|r (1)
step
    .se has,11242,1
    >>|cffffd100O elixir Videre|r
    >>Volte para o sul até Gregan Cospechope. Guarde o elixir e não o beba ainda: ele mata você, e é assim que você encontra Gaeriyan perto de {area:976=Gadgetzan} mais tarde.
    .goto 1444,45.06,25.51
    .turnin -4041 >>Entregue O elixir Videre - |cMC_FRIENDLY_Gregan Cospechope|r
step
    >>|cffffd100{zone:1443=Desolace}|r
    .goto 1443,21.6,74,20
step
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step
    >>|cffffd100Mensageiro do Penhasco Andaventos|r
    .goto 1456,45.95,56.39
    .accept 1000 >>Aceite Uma nova fronteira - |cMC_FRIENDLY_Mensageiro do Penhasco Andaventos|r
    .req nivel=54;fechada=1004+1018
    .goto 1456,43.23,43.24
    .turnin -7820 >>Entregue Uma doação de lã - |cMC_FRIENDLY_Rumstag Anda Altivo|r
    .req pronta=1
    .goto 1456,43.23,43.24
    .turnin -7821 >>Entregue Uma doação de seda - |cMC_FRIENDLY_Rumstag Anda Altivo|r
    .req pronta=1
    .goto 1456,43.23,43.24
    .turnin -7822 >>Entregue Uma doação de magitrama - |cMC_FRIENDLY_Rumstag Anda Altivo|r
    .req pronta=1
step
    .se complete,3761
    >>|cffffd100Ghede|r
    >>Ghede fica em {area:1639=Elder Rise}.
    .goto 1456,77.13,22.4
    .turnin -3761 >>Entregue Solo de Un'Goro - |cMC_FRIENDLY_Ghede|r
step
    >>|cffffd100{area:1639=Elder Rise}|r
    .goto 1456,78.46,28.19
    .accept 3782 >>Aceite Pesquisa de grão-matinal - |cMC_FRIENDLY_Arquidruida Hamuul Runa Totem|r
    .req nivel=47;pre=3761
    .goto 1456,78.46,28.19
    .turnin -1000 >>Entregue Uma nova fronteira - |cMC_FRIENDLY_Arquidruida Hamuul Runa Totem|r
    .goto 1456,78.46,28.19
    .accept 1123 >>Aceite Ravine Saturna - |cMC_FRIENDLY_Arquidruida Hamuul Runa Totem|r
    .req nivel=54;pre=1000+1004+1018
    .goto 1456,76.88,27.24 << Paladin/Druid
    .goto 1456,25.08,14.54 << Paladin/Druid
    .trainer >>Treine suas magias de classe |cff9a9a9a(Turak Runa Totem em {area:1639=Elder Rise}; Alodor, o Esperançoso)|r << Paladin/Druid
    >>Ravine Saturna espera em {zone:1450=Moonglade}: guarde-a para depois.
step
    >>|cffffd100Bashana Runa Totem|r
    .goto 1456,71.09,33.82
    .turnin -3782 >>Entregue Pesquisa de grão-matinal - |cMC_FRIENDLY_Bashana Runa Totem|r
    .goto 1456,71.09,33.82
    .turnin -3786 >>Entregue Pesquisa de grão-matinal - |cMC_FRIENDLY_Bashana Runa Totem|r
    .req pronta=1
step
    .se has,11040,10
    >>|cffffd100Bashana Runa Totem|r
    .goto 1456,71.09,33.82
    .turnin -3804 >>Entregue Grãos-matinais para o Penhasco do Trovão - |cMC_FRIENDLY_Bashana Runa Totem|r
step
    .se onquest,3518
    >>|cffffd100Magatha Temível Totem|r
    .goto 1456,70.19,31.09
    .turnin -3518 >>Entregue Entrega para Magatha - |cMC_FRIENDLY_Magatha Temível Totem|r
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/50-60/04-azshara
#levels 54-55
#name 54-55 {zone:1413=The Barrens} & {zone:1422=Western Plaguelands}
#group Magrão Community
#next P:horde/50-60/05-eastern-plaguelands

step
    >>|cffffd100Voe para {area:392=Ratchet}|r
    .fly Ratchet,392 >>Voe para {area:392=Ratchet}
step
    >>|cffffd100Fanny Quito|r
    >>A oficina de Liv fica no extremo norte das docas de {area:392=Ratchet}; Baú do Marlon está lá dentro.
    .goto 1413,62.44,38.74
    .turnin -4147 >>Entregue Oficina do Marlon - |cMC_FRIENDLY_Fanny Quito|r
step
    >>|cffffd100Islen Vidente da Água|r
    .goto 1413,65.77,43.76
    .turnin -5158 >>Entregue À procura de auxílio espiritual - |cMC_FRIENDLY_Islen Vidente da Água|r
    .goto 1413,65.77,43.76
    .accept 5159 >>Aceite O retorno da água purificada à Selva Maleva - |cMC_FRIENDLY_Islen Vidente da Água|r
    .req nivel=48;pre=5158
    >>A Água Purificada vai para o {area:2479=Emerald Sanctuary} em {zone:1448=Felwood}: guarde-a para depois.
step
    >>|cffffd100Voe para {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step
    .se complete,4300
    >>|cffffd100Sona'rima|r
    .goto 1454,55.52,33.98
    .turnin -4300 >>Entregue Armas de gume de osso - |cMC_FRIENDLY_Sona'rima|r
step
    >>|cffffd100{area:1637=Orgrimmar}|r
    .goto 1454,54.06,68.16
    .home 1637 >>Defina sua Pedra de Regresso: {area:1637=Orgrimmar}
    .goto 1454,47.77,65.91
    .accept 8276 >>Aceite A retomada de Silithus - |cMC_FRIENDLY_Emissário Cenariano Casco Negro|r
    .req nivel=54;fechada=8280+8275
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,48.27,47.08 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se onquest,32
    >>|cffffd100Zilzibin Tamborleiro|r
    >>Zilzibin Tamborleiro trabalha no Arrasto.
    .goto 1454,56.26,46.8
    .turnin -32 >>Entregue A ascensão dos silitídeos - |cMC_FRIENDLY_Zilzibin Tamborleiro|r
step
    .se available,4494,50,32+7732,,
    >>|cffffd100Zilzibin Tamborleiro|r
    .goto 1454,56.26,46.8
    .accept 4494 >>Aceite A marcha dos silitídeos - |cMC_FRIENDLY_Zilzibin Tamborleiro|r
    .req nivel=50;pre=32+7732
step
    >>|cffffd100Vehena|r
    >>Em Valley of Spirits. Cada doação leva sessenta unidades de Lã, Seda ou Magitrama da sua bolsa: entregue o que tiver, ignore o resto.
    .goto 1454,37.93,87.43
    .turnin -7833 >>Entregue Uma doação de lã - |cMC_FRIENDLY_Vehena|r
    .req pronta=1
    .goto 1454,37.93,87.43
    .turnin -7834 >>Entregue Uma doação de seda - |cMC_FRIENDLY_Vehena|r
    .req pronta=1
    .goto 1454,37.93,87.43
    .turnin -7835 >>Entregue Uma doação de magitrama - |cMC_FRIENDLY_Vehena|r
    .req pronta=1
step
    >>|cffffd100Rashana Strangulaço|r
    .goto 1454,63.29,51.12
    .turnin -7826 >>Entregue Uma doação de lã - |cMC_FRIENDLY_Rashana Strangulaço|r
    .req pronta=1
    .goto 1454,63.29,51.12
    .turnin -7827 >>Entregue Uma doação de seda - |cMC_FRIENDLY_Rashana Strangulaço|r
    .req pronta=1
    .goto 1454,63.29,51.12
    .turnin -7831 >>Entregue Uma doação de magitrama - |cMC_FRIENDLY_Rashana Strangulaço|r
    .req pronta=1
    >>As duas doações de Runatrama são entregues mais adiante na rota: guarde sessenta Runatrama para cada uma, se quiser fazê-las.
step << Paladin
    .se level,>=,56
    >>|cffffd100Instrutor de paladino|r
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Treine suas magias de classe |cff9a9a9a(Alodor, o Esperançoso em {zone:1456=Thunder Bluff}; {zone:1454=Orgrimmar} não tem instrutor de paladino)|r << Paladin
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se level,>=,56
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>Voe para {zone:1454=Orgrimmar} e treine.
    .goto 1454,48.27,47.08 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    >>|cffffd100Rumo a {zone:1411=Durotar}|r
    .goto 1411,45.5,12.3,20
step
    >>|cffffd100Zepelim para {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step
    .se complete,3568
    >>|cffffd100Químico Arnaldo|r
    >>Químico Arnaldo trabalha no Apothecarium.
    .goto 1458,48.68,71.45
    .turnin -3568 >>Entregue Corrupção líquida - |cMC_FRIENDLY_Químico Arnaldo|r
step
    >>|cffffd100Químico Arnaldo|r
    >>Químico Arnaldo e Thersa Cantéolo trabalham no Apothecarium.
    .goto 1458,48.6,71.38
    .accept 3569 >>Aceite Corrupção líquida - |cMC_FRIENDLY_Químico Arnaldo|r
    .req nivel=45;pre=3568
    .goto 1458,49.04,70.8
    .turnin -3569 >>Entregue Corrupção líquida - |cMC_FRIENDLY_Thersa Cantéolo|r
    .goto 1458,48.89,70.94
    .turnin -3570 >>Entregue Corrupção líquida - |cMC_FRIENDLY_Químico Arnaldo|r
step
    >>|cffffd100Andron Gante|r
    .goto 1458,54.6,75.73
    .turnin -3542 >>Entregue Entrega para Andron Gante - |cMC_FRIENDLY_Andron Gante|r
step
    >>|cffffd100The Undercity|r
    >>Lady Sylvanas fica no Royal Quarter.
    .goto 1458,58.05,91.79
    .accept 5961 >>Aceite O campeão da Rainha Banshees - |cMC_FRIENDLY_Grande Dama Sylvana Correventos|r
    .req nivel=54
step
    >>|cffffd100Royal Quarter|r
    .goto 1458,69.49,43.78
    .turnin -5023 >>Entregue Antes tarde do que nunca - |cMC_FRIENDLY_Feitor Real Mesquita|r
step
    .se available,5049,50,5023,,
    >>|cffffd100Feitor Real Mesquita|r
    .goto 1458,69.49,43.78
    .accept 5049 >>Aceite O fado de Jeremias - |cMC_FRIENDLY_Feitor Real Mesquita|r
    .req nivel=50;pre=5023
step
    .se onquest,5049
    >>|cffffd100Jeremias Mascotte|r
    .goto 1458,67.65,43.66
    .turnin -5049 >>Entregue O fado de Jeremias - |cMC_FRIENDLY_Jeremias Mascotte|r
step
    .se available,5050,50,5048+5049,,
    >>|cffffd100Jeremias Mascotte|r
    .goto 1458,67.65,43.66
    .accept 5050 >>Aceite Pingente da Sorte - |cMC_FRIENDLY_Jeremias Mascotte|r
    .req nivel=50;pre=5048+5049
    >>Pingente da Sorte volta para Janice Pedravil nas {zone:1422=Western Plaguelands}: guarde-a.
step
    >>|cffffd100Royal Quarter|r
    .goto 1458,73.04,33.32
    .turnin -79095 >>Entregue The Apothecary's Metaphysical Primer - |cMC_FRIENDLY_Adélio Tadeu|r
    .req pronta=1
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83,71.9,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>Siga a cavalo para leste, saindo da {zone:1458=Undercity}, pela estrada; {area:152=The Bulwark} guarda o caminho para {zone:1422=Western Plaguelands}.
    .goto 1420,83.11,68.58
    .turnin -6029 >>Entregue O relatório de Visteterna - |cMC_FRIENDLY_Oficial Argênteo Garush|r
    .goto 1420,83.18,72.33
    .accept 5901 >>Aceite Praga de cupins! - |cMC_FRIENDLY_Guel Levine|r |cff9a9a9a(Guel Levine: os cupins estão em {area:2627=Terrordale}, no próximo guia)|r
    .req nivel=48
step
    >>|cffffd100{zone:1422=Western Plaguelands}|r
    .goto 1422,36.9,57.4,20
step
    >>|cffffd100{area:199=Felstone Field}|r
    .goto 1422,36.9,57.4
    .complete -5229,1 >>Colete |cMC_LOOT_Chave do Caldeirão do Campo Pedravil|r (Mestre da Caldeira Bilevil)
    .goto 1422,37.3,57.22
    .turnin -5229 >>Entregue Alvo: Campo Pedravil - |cMC_FRIENDLY_Caldeirão do Flagelo|r
    .goto 1422,37.3,57.22
    .accept 5230 >>Aceite Retorno a Baluarte - |cMC_FRIENDLY_Caldeirão do Flagelo|r
    .req nivel=50;pre=5229
step
    .se onquest,5050
    >>|cffffd100Janice Pedravil|r
    .goto 1422,38.31,54.07
    .turnin -5050 >>Entregue Pingente da Sorte - |cMC_FRIENDLY_Janice Pedravil|r
step
    .se available,5051,50,5050,,
    >>|cffffd100Janice Pedravil|r
    .goto 1422,38.31,54.07
    .accept 5051 >>Aceite Um só coração - |cMC_FRIENDLY_Janice Pedravil|r |cff9a9a9a(No andar de cima)|r
    .req nivel=50;pre=5050
step
    .se onquest,5051
    >>|cffffd100Outra Metade do Pingente da Sorte|r
    .goto 1422,38.4,55.4
    .collect 12722,1 >>Colete |cMC_LOOT_Outra Metade do Pingente da Sorte|r (1)
    .complete -5051 >>Complete Um só coração
    .goto 1422,38.31,54.07
    .turnin -5051 >>Entregue Um só coração - |cMC_FRIENDLY_Janice Pedravil|r
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:horde/50-60/05-eastern-plaguelands
#levels 55-56
#name 55-56 Terras Pestilentas Ocidentais, {zone:1423=Eastern Plaguelands} & {zone:1448=Felwood}
#group Magrão Community
#next P:50-60/mount-hyjal

step
    >>|cffffd100{area:152=The Bulwark}|r
    .goto 1420,82.95,71.84
    .turnin -5230 >>Entregue Retorno a Baluarte - |cMC_FRIENDLY_Sacerdotisa Sombria Vandis|r
    .goto 1420,82.95,71.84
    .accept 5231 >>Aceite Alvo: Lágrimas de Dalson - |cMC_FRIENDLY_Sacerdotisa Sombria Vandis|r
    .req nivel=50;pre=5230
    .goto 1420,83.18,72.33
    .accept 5901 >>Aceite Praga de cupins! - |cMC_FRIENDLY_Guel Levine|r
    .req nivel=48
step
    >>|cffffd100{area:200=Dalson's Tears}|r
    .goto 1422,46.11,52.61
    .complete -5231,1 >>Colete |cMC_LOOT_Chave do Caldeirão das Lágrimas de Dalson|r (Mestre da Caldeira Malvínio)
    .goto 1422,46.02,51.95
    .turnin -5231 >>Entregue Alvo: Lágrimas de Dalson - |cMC_FRIENDLY_Caldeirão do Flagelo|r
step
    >>|cffffd100Retorno a Baluarte|r
    .goto 1422,46.02,51.95
    .accept 5232 >>Aceite Retorno a Baluarte - |cMC_FRIENDLY_Caldeirão do Flagelo|r
    .req nivel=50;pre=5231
step
    >>|cffffd100Torres de vigia e silos de Andorhal|r
    >>Cavalgue para sudoeste até Andorhal. Crona espera na estalagem em ruínas no lado oeste da cidade. Fique na porta de cada uma das quatro torres com Tocha Sinalizadora para marcá-la; mantenha-se nas bordas da cidade. Use Deslocador Temporal junto a cada silo de grãos no lado norte da cidade, um depois do outro, para atrair Parasitas Temporais (Parasita Temporal, 55-57): lute com eles um de cada vez e deixe os maiores irem.
    .goto 1422,39.42,66.82
    .accept 4971 >>Aceite É questão de tempo - |cMC_FRIENDLY_Crona|r |cff9a9a9a(Crona, no andar de cima)|r
    .req nivel=53
    .goto 1422,42.3,66.2
    .complete -5098,2 >>Use |cMC_LOOT_Tocha Sinalizadora|r
    .use 12815
    .goto 1422,42.33,66.24
    .complete -5098,2 >>Mate |cMC_ENEMY_Torre Dois de Andorhal|r
    .goto 1422,45.15,62.28,8,0
    .goto 1422,46.38,62.33,8,0
    .goto 1422,47.83,63.45,8,0
    .goto 1422,48.45,62.81,8,0
    .complete -4971,1 >>Use |cMC_LOOT_Deslocador Temporal|r
    .use 12627
    .goto 1422,45.15,62.28,8,0
    .goto 1422,46.38,62.33,8,0
    .goto 1422,47.83,63.45,8,0
    .goto 1422,48.45,62.81,8,0
    .complete -4971,1 >>Mate |cMC_ENEMY_Parasita Temporal|r
    .goto 1422,44.3,63.25
    .complete -5098,3 >>Mate |cMC_ENEMY_Torre Três de Andorhal|r
    .goto 1422,46.62,71.05
    .complete -5098,4 >>Mate |cMC_ENEMY_Torre Quatro de Andorhal|r
    .goto 1422,40.05,71.6
    .complete -5098,1 >>Mate |cMC_ENEMY_Torre Um de Andorhal|r
step
    >>|cffffd100Crona|r
    .goto 1422,39.42,66.82
    .turnin -4971 >>Entregue É questão de tempo - |cMC_FRIENDLY_Crona|r
    .goto 1422,39.42,66.82
    .accept 4972 >>Aceite Contando o tempo - |cMC_FRIENDLY_Crona|r
    .req nivel=53;pre=4971
step
    >>|cffffd100Contando o tempo|r
    .goto 1422,38.27,69.63,8,0
    .goto 1422,38.82,68.1,8,0
    .goto 1422,40.2,68.05,8,0
    .goto 1422,40.23,66.56,8,0
    .goto 1422,40.75,67.12,8,0
    .goto 1422,41.27,69.78,8,0
    .goto 1422,41.75,73.39,8,0
    .goto 1422,41.88,72.3,8,0
    .complete -4972,1 >>Colete |cMC_LOOT_Relógio de Andorhal|r (Cofre Pequeno)
step
    >>|cffffd100Crona|r
    .goto 1422,39.42,66.82
    .turnin -4972 >>Entregue Contando o tempo - |cMC_FRIENDLY_Crona|r
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83,71.9,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>Volte para oeste até a {area:152=The Bulwark}.
    .goto 1420,82.95,71.84
    .turnin -5232 >>Entregue Retorno a Baluarte - |cMC_FRIENDLY_Sacerdotisa Sombria Vandis|r
    .goto 1420,82.95,71.84
    .accept 5233 >>Aceite Alvo: Antro Repelente - |cMC_FRIENDLY_Sacerdotisa Sombria Vandis|r
    .req nivel=50;pre=5232
    .goto 1420,83.04,68.88
    .turnin -5098 >>Entregue Você não vê as torres? - |cMC_FRIENDLY_Alto-executor Arcabuz|r
step
    .se level,>=,55
    >>|cffffd100Boticário Trépido|r
    .goto 1420,83.04,68.88
    .accept 838 >>Aceite Scolomântia - |cMC_FRIENDLY_Alto-executor Arcabuz|r
    .req nivel=55;pre=5098
    .goto 1420,83.18,69.27
    .turnin -838 >>Entregue Scolomântia - |cMC_FRIENDLY_Boticário Trépido|r
    .goto 1420,83.18,69.27
    .accept 964 >>Aceite Fragmentos de Ossos - |cMC_FRIENDLY_Boticário Trépido|r
    .req nivel=55;pre=838
step
    .se onquest,964
    >>|cffffd100Fragmentos de Ossos|r
    .goto 1422,37.4,55.1
    .complete -964,1 >>Colete |cMC_LOOT_Fragmentos de Ossos|r
step
    >>|cffffd100Alvo: Antro Repelente|r
    .goto 1422,52.9,66.1
    .complete -5233,1 >>Colete |cMC_LOOT_Chave do Caldeirão do Antro Repelente|r (Mestre da Caldeira Rainério)
    .goto 1422,52.84,65.83
    .turnin -5233 >>Entregue Alvo: Antro Repelente - |cMC_FRIENDLY_Caldeirão do Flagelo|r
    .goto 1422,52.84,65.83
    .accept 5234 >>Aceite Retorno a Baluarte - |cMC_FRIENDLY_Caldeirão do Flagelo|r
    .req nivel=50;pre=5233
step
    .se !onquest,4984
    .se !turnedin,4984
    >>|cffffd100Mulgris Riofundo|r
    >>Você perdeu isto na visita anterior da rota a esta região: vem primeiro agora. É rápido e abre as missões seguintes.
    .goto 1422,53.6,64.81
    .accept 4984 >>Aceite A vida selvagem também sofre - |cMC_FRIENDLY_Mulgris Riofundo|r |cff9a9a9a(Lá dentro)|r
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
    .complete -4984,1 >>Mate |cMC_ENEMY_Lobo Doente|r
step
    .se !turnedin,4984
    >>|cffffd100Mulgris Riofundo|r
    .goto 1422,53.56,64.51
    .turnin -4984 >>Entregue A vida selvagem também sofre - |cMC_FRIENDLY_Mulgris Riofundo|r
step
    >>|cffffd100Mulgris Riofundo|r
    .goto 1422,53.56,64.51
    .accept 4985 >>Aceite A vida selvagem também sofre - |cMC_FRIENDLY_Mulgris Riofundo|r |cff9a9a9a(Lá dentro)|r
    .req nivel=51;pre=4984
step
    >>|cffffd100Ursos-cinzentos Doentes|r
    .goto 1422,55.5,64.1,40,0
    .goto 1422,54.2,61.8,40,0
    .goto 1422,53,59.2,40,0
    .goto 1422,52.2,54.3,40,0
    .goto 1422,53.5,50.2,40,0
    .goto 1422,55.9,50.6,40,0
    .goto 1422,56.5,53,40,0
    .goto 1422,60,53.9,40,0
    .complete -4985,1 >>Mate |cMC_ENEMY_Urso-cinzento Doente|r
step
    >>|cffffd100Mulgris Riofundo|r
    .goto 1422,53.6,64.81
    .turnin -4985 >>Entregue A vida selvagem também sofre - |cMC_FRIENDLY_Mulgris Riofundo|r
step
    >>|cffffd100Rumo a {zone:1423=Eastern Plaguelands}|r
    .goto 1423,8.8,66.2,20
step
    >>|cffffd100Tirion Fordring|r
    >>Siga a cavalo para leste pela estrada até as {zone:1423=Eastern Plaguelands}. Tirion Fordring mora numa casinha junto ao {area:2619=Thondroril River}, logo ao norte da estrada na fronteira; suas três caçadas ficam na área deste guia.
    .goto 1423,5.04,35.71
    .accept 5542 >>Aceite Cães demoníacos - |cMC_FRIENDLY_Tirion Fordring|r
    .req nivel=52
    .goto 1423,5.04,35.71
    .accept 5543 >>Aceite Céu tingido de sangue - |cMC_FRIENDLY_Tirion Fordring|r
    .req nivel=52
    .goto 1423,5.04,35.71
    .accept 5544 >>Aceite Carne de verme carniceiro - |cMC_FRIENDLY_Tirion Fordring|r
    .req nivel=52
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}|r
    .goto 1423,71,52,20
step
    >>|cffffd100{area:2268=Light's Hope Chapel}|r
    >>Siga a estrada para leste a partir de {zone:1422=Western Plaguelands}, atravesse o rio e cruze todo o {zone:1423=Eastern Plaguelands} até a capela da Aurora Argêntea, no extremo leste. (Argent Dawn)
    .goto 1423,70.46,47.63
    .fp Light's Hope Chapel,68 >>Aprenda a rota de voo: {area:2268=Light's Hope Chapel}
    .goto 1423,71.8,48.52 << Mage
    .home 2268 >>Defina sua Pedra de Regresso: {area:2268=Light's Hope Chapel} << Mage
    .goto 1423,69.94,53.52
    .accept 6021 >>Aceite Zaeldarr, o Proscrito - |cMC_FRIENDLY_Zelador Alen|r
    .req nivel=50
    .goto 1423,71.54,49.96
    .turnin -6030 >>Entregue Duque Nicolau Zverenhoff - |cMC_FRIENDLY_Duque Nicolau Zverenhoff|r
step
    >>|cffffd100Pâmela Trilharrubra|r
    >>O fantasma de Pâmela Trilharrubra fica nas ruínas de {area:2262=Darrowshire}, no sudoeste.
    .goto 1423,31.09,77.99
    .accept 5149 >>Aceite A boneca de Pâmela - |cMC_FRIENDLY_Pâmela Trilharrubra|r
    .req nivel=50
step
    >>|cffffd100A boneca de Pâmela|r
    >>A cabeça da boneca e suas duas metades estão nas casas em volta de Pâmela Trilharrubra; junte-as pela bolsa.
    .goto 1423,32.58,79.56,8,0
    .goto 1423,33.95,77.35,8,0
    .goto 1423,33.96,79.47,8,0
    .collect 12886,1 >>Colete |cMC_LOOT_Cabeça da Boneca de Pâmela|r (1) |cff9a9a9a(Lá dentro)|r
    .goto 1423,32.72,79.12,8,0
    .goto 1423,33.89,79.61,8,0
    .goto 1423,33.95,77.35,8,0
    .collect 12887,1 >>Colete |cMC_LOOT_Parte Esquerda da Boneca de Pâmela|r (1)
    .goto 1423,32.62,79.57,8,0
    .goto 1423,33.05,79.65,8,0
    .goto 1423,33.88,77.39,8,0
    .goto 1423,33.89,79.51,8,0
    .collect 12888,1 >>Colete |cMC_LOOT_Parte Direita da Boneca de Pâmela|r (1) |cff9a9a9a(Lá dentro)|r
    .goto 1423,38.5,91.4
    .complete -5149,1 >>Colete |cMC_LOOT_Boneca de Pâmela|r
step
    >>|cffffd100Pâmela Trilharrubra|r
    .goto 1423,31.09,77.99
    .turnin -5149 >>Entregue A boneca de Pâmela - |cMC_FRIENDLY_Pâmela Trilharrubra|r
    .goto 1423,31.09,77.99
    .accept 5152 >>Aceite Tia Marlene - |cMC_FRIENDLY_Pâmela Trilharrubra|r
    .req nivel=50;pre=5149
    .goto 1423,31.09,77.99
    .accept 5241 >>Aceite Tio Carlin - |cMC_FRIENDLY_Pâmela Trilharrubra|r |cff9a9a9a(uma mensagem para Carlin Trilharrubra na {area:2268=Light's Hope Chapel})|r
    .req nivel=50;pre=5149;fechada=5211
    >>Guarde Tia Marlene: Marlene Trilharrubra mora em {area:197=Sorrow Hill}, em {zone:1422=Western Plaguelands}.
step
    >>|cffffd100Zaeldarr, o Proscrito|r
    >>Zaeldarr espreita logo a oeste de {area:2262=Darrowshire}.
    .goto 1423,23.07,72.63
    .complete -6021,1 >>Colete |cMC_LOOT_Cabeça de Zaeldarr|r (Zaeldarr, o Proscrito) |cff9a9a9a(Debaixo da terra)|r
step
    >>|cffffd100De volta à {area:2268=Light's Hope Chapel}|r
    .goto 1423,69.73,53.79
    .turnin -6021 >>Entregue Zaeldarr, o Proscrito - |cMC_FRIENDLY_Zelador Alen|r
    .goto 1423,71.6,49.95
    .turnin -5241 >>Entregue Tio Carlin - |cMC_FRIENDLY_Carlin Trilharrubra|r
    .goto 1423,71.6,49.95
    .accept 5211 >>Aceite Defensores da Vila das Flechas - |cMC_FRIENDLY_Carlin Trilharrubra|r
    .req nivel=50
    >>Os espíritos de Defensores da Vila das Flechas vêm com a parada em {area:2264=Corin's Crossing} mais adiante neste guia: guarde-a.
    .goto 1423,71.54,49.96
    .turnin -5510 >>Entregue Pedra do Flagelo do Lacaio - |cMC_FRIENDLY_Duque Nicolau Zverenhoff|r
    .req pronta=1
step
    .se level,>=,55
    >>|cffffd100Zelador Alen|r
    .goto 1423,69.94,53.52
    .accept 5281 >>Aceite As almas inquietas - |cMC_FRIENDLY_Zelador Alen|r
    .req nivel=55
step
    >>|cffffd100Voe para {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Voe para {area:272=Tarren Mill}
step
    >>|cffffd100Para {area:197=Sorrow Hill}|r
    .goto 1422,49.2,78.6,20
step
    >>|cffffd100{area:197=Sorrow Hill}|r
    >>Siga a estrada para o norte a partir de {area:272=Tarren Mill}. A casa de Marlene Trilharrubra fica junto à estrada em {area:197=Sorrow Hill}, e o monumento de Josefo Trilharrubra está no cemitério atrás dela.
    .goto 1422,49.22,78.53
    .turnin -5152 >>Entregue Tia Marlene - |cMC_FRIENDLY_Marlene Trilharrubra|r
    .goto 1422,49.22,78.53
    .accept 5153 >>Aceite Uma historiadora estranha - |cMC_FRIENDLY_Marlene Trilharrubra|r
    .req nivel=50;pre=5152
    .goto 1422,49.7,76.8
    .complete -5153,1 >>Colete |cMC_LOOT_Anel de Casamento do Josefo|r (Monumento do Josefo Trilharrubra)
step
    >>|cffffd100Crona|r
    >>Cavalgue para noroeste até Andorhal. Crona espera na estalagem em ruínas no lado oeste da cidade; os esqueletos lá dentro são de nível 54-57, então fique pelas bordas.
    .goto 1422,39.42,66.82
    .turnin -5153 >>Entregue Uma historiadora estranha - |cMC_FRIENDLY_Crona|r
    .goto 1422,39.42,66.82
    .accept 5154 >>Aceite Os Anais da Vila das Flechas - |cMC_FRIENDLY_Crona|r
    .req nivel=50;pre=5153
step
    >>|cffffd100Os Anais da Vila das Flechas|r
    >>Os Anais estão entre os Tomos Mofados na prefeitura de Andorhal; abra-os até encontrar o certo. Cuidado: um Herói Caído, Elite de nível 58-59, pode estar em Andorhal, como em vários outros pontos das {zone:1422=Western Plaguelands}: mantenha distância.
    .goto 1422,43.37,69.51,8,0
    .goto 1422,43.38,69.97,8,0
    .goto 1422,43.41,68.85,8,0
    .complete -5154,1 >>Colete |cMC_LOOT_Anais da Vila das Flechas|r (Tomo Mofado)
step
    >>|cffffd100Crona|r
    .goto 1422,39.42,66.82
    .turnin -5154 >>Entregue Os Anais da Vila das Flechas - |cMC_FRIENDLY_Crona|r
    .goto 1422,39.42,66.82
    .accept 5210 >>Aceite Irmão Carlin - |cMC_FRIENDLY_Crona|r
    .req nivel=50;pre=5154
step
    >>|cffffd100Voe para a {area:2268=Light's Hope Chapel}|r
    >>Volte para o sul até {area:272=Tarren Mill} e voe para a {area:2268=Light's Hope Chapel}.
    .fly Light's Hope Chapel,2268 >>Voe para {area:2268=Light's Hope Chapel}
step
    >>|cffffd100{area:2268=Light's Hope Chapel}|r
    .goto 1423,71.6,49.95
    .turnin -5210 >>Entregue Irmão Carlin - |cMC_FRIENDLY_Carlin Trilharrubra|r
    .goto 1423,71.6,49.95
    .accept 5181 >>Aceite Vilões da Vila das Flechas - |cMC_FRIENDLY_Carlin Trilharrubra|r
    .req nivel=50;pre=5210
    .goto 1423,69.94,53.52
    .accept 5281 >>Aceite As almas inquietas - |cMC_FRIENDLY_Zelador Alen|r
    .req nivel=55
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}: vá matando estes pelo caminho|r
    .goto 1423,67.3,54.2,40,0
    .goto 1423,66.3,59.5,40,0
    .goto 1423,70.3,60.4,40,0
    .goto 1423,61.8,61.6,40,0
    .goto 1423,58.23,57.66,39,0
    .goto 1423,62.3,51.3,40,0
    .goto 1423,64.3,45,40,0
    .goto 1423,56.8,48,40,0
    .complete -5542,2 >>Mate |cMC_ENEMY_Cão Pestilento|r
    .goto 1423,61.4,69.4,40,0
    .goto 1423,55.2,62.8,40,0
    .goto 1423,42.73,65.41,40,0
    .goto 1423,38.79,64,36,0
    .goto 1423,36.7,55.2,40,0
    .goto 1423,28.27,58.98,40,0
    .goto 1423,28.58,63.65,40,0
    .goto 1423,26.8,71.2,40,0
    .complete -5542,1 >>Mate |cMC_ENEMY_Cão Pestilento Miúdo|r
    .goto 1423,46.77,55.45
    .complete -5181,2 >>Colete |cMC_LOOT_Espada Estilhaçada de Marduk|r (Espada Estilhaçada de Marduk)
    .goto 1423,46.72,65.8,40,0
    .goto 1423,40.58,59.48,36,0
    .goto 1423,38.26,66.03,26,0
    .goto 1423,35.77,70.82,40,0
    .goto 1423,38.5,76.3,40,0
    .goto 1423,28.2,71.7,40,0
    .goto 1423,29.86,62.57,40,0
    .goto 1423,30.7,59.3,40,0
    .complete -5543,1 >>Mate |cMC_ENEMY_Quiróprago|r
    .goto 1423,48.3,67.6,40,0
    .goto 1423,62.82,63.74,29,0
    .goto 1423,67.3,51.4,40,0
    .goto 1423,65.9,26.1,40,0
    .goto 1423,53,18.7,40,0
    .goto 1423,49.4,40.4,40,0
    .goto 1423,30.6,31.9,40,0
    .goto 1423,14.9,21.6,40,0
    .complete -5544,1 >>Colete |cMC_LOOT_Naco de Carne de Verme Carniceiro|r (Verme Carniceiro, Devorador de Carniça)
step
    >>|cffffd100Nathanos Arauto da Praga|r
    .goto 1423,22.23,63.51
    .accept 6022 >>Aceite Matar com propósito - |cMC_FRIENDLY_Nathanos Arauto da Praga|r
    .req nivel=54
    .goto 1423,22.23,63.51
    .accept 6042 >>Aceite Pequenos transtornos da Morte-em-Vida - |cMC_FRIENDLY_Nathanos Arauto da Praga|r
    .req nivel=54
    .goto 1423,22.23,63.51
    .turnin -5961 >>Entregue O campeão da Rainha Banshees - |cMC_FRIENDLY_Nathanos Arauto da Praga|r
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}: vá matando estes pelo caminho|r
    >>Cães Pestilentos Miúdos e Quirópragos vagam pelas colinas ao norte de {area:2260=Marris Stead}, e Vermes Carniceiros rastejam entre eles; avance para o norte rumo a {area:2627=Terrordale}.
    .goto 1423,20.9,60.08,27,0
    .goto 1423,18.81,63.08,32,0
    .goto 1423,16.6,59.5,40,0
    .goto 1423,18.24,55.53,40,0
    .goto 1423,13.1,54,40,0
    .goto 1423,8.21,49.14,40,0
    .goto 1423,5.79,45.79,17,0
    .goto 1423,3.9,35.2,40,0
    .complete -5542,1 >>Mate |cMC_ENEMY_Cão Pestilento Miúdo|r
    .goto 1423,17.82,62.19,40,0
    .goto 1423,24.69,58.9,25,0
    .goto 1423,35.7,70.7,40,0
    .goto 1423,39.46,67.57,36,0
    .goto 1423,41.1,56.74,40,0
    .goto 1423,44.03,43.94,29,0
    .goto 1423,48.29,47.37,40,0
    .goto 1423,52.1,46.1,40,0
    .complete -5544,1 >>Colete |cMC_LOOT_Naco de Carne de Verme Carniceiro|r (Verme Carniceiro, Devorador de Carniça)
    .goto 1423,18.4,56.2,40,0
    .goto 1423,15,58.8,40,0
    .goto 1423,13.5,55.1,40,0
    .goto 1423,14.7,63.8,40,0
    .goto 1423,12.6,66.8,40,0
    .goto 1423,15.8,68.3,40,0
    .goto 1423,18.6,63.24,15,0
    .goto 1423,24.23,59.35,40,0
    .complete -5543,1 >>Mate |cMC_ENEMY_Quiróprago|r
step
    >>|cffffd100Egan|r
    .goto 1423,11.37,26.52
    .turnin -5281 >>Entregue As almas inquietas - |cMC_FRIENDLY_Egan|r
    .goto 1423,11.33,26.46
    .accept 6164 >>Aceite O livro-caixa do Augustus - |cMC_FRIENDLY_Augustus, o Pirado|r |cff9a9a9a(Augustus, o Pirado, lá dentro)|r
    .req nivel=50
step
    >>|cffffd100{area:2627=Terrordale}: mate-os conforme os encontrar|r
    >>O livro está na estalagem em ruínas da {area:2627=Terrordale}; os mortos-vivos da cidade são de nível 54-56, então puxe um de cada vez. Os Cupinzeiros Grandes estão por todas as colinas a leste da {area:2627=Terrordale}. Use a Jarra de Cupins Vazia em cada cupinzeiro por onde passar. Cuidado: Protetores do Zigurate (58, elite) ficam junto aos zigurates a leste e nordeste da cidade: pegue os cupinzeiros mais perto da cidade e fique longe deles.
    .goto 1423,17.4,31.1
    .complete -6164,1 >>Colete |cMC_LOOT_Livro-caixa do Augustus|r (Livro-caixa do Augustus) |cff9a9a9a(No andar de cima)|r
    .goto 1423,15.9,26.8,40,0
    .goto 1423,20.9,23.1,40,0
    .goto 1423,22.2,17.6,40,0
    .goto 1423,17.8,16.1,40,0
    .goto 1423,28,19.1,40,0
    .goto 1423,34.6,18.1,40,0
    .goto 1423,38.5,19.2,40,0
    .goto 1423,42.2,24,40,0
    .complete -5901,1 >>Colete |cMC_LOOT_Cupins das Terras Pestilentas|r (Cupinzeiro Grande)
step
    >>|cffffd100Augustus, o Pirado|r
    .goto 1423,11.33,26.46
    .turnin -6164 >>Entregue O livro-caixa do Augustus - |cMC_FRIENDLY_Augustus, o Pirado|r
step
    >>|cffffd100{area:2277=Plaguewood}: vá matando estes pelo caminho|r
    .goto 1423,16.5,18.9,40,0
    .goto 1423,19.5,28.2,40,0
    .goto 1423,26.9,33.4,40,0
    .goto 1423,40,30.5,40,0
    .goto 1423,45.5,24.5,40,0
    .goto 1423,50.5,14.9,40,0
    .goto 1423,59.3,19.9,40,0
    .goto 1423,55.1,29.3,40,0
    .complete -5542,3 >>Mate |cMC_ENEMY_Cão Pestilento Frenético|r
    .goto 1423,43.4,45.1,40,0
    .goto 1423,47.1,42.6,40,0
    .goto 1423,52.8,46.6,40,0
    .goto 1423,49,52.2,40,0
    .goto 1423,43.1,51.2,40,0
    .goto 1423,39.6,54.9,40,0
    .goto 1423,56.9,58.4,40,0
    .goto 1423,61,52.8,40,0
    .complete -6042,1 >>Mate |cMC_ENEMY_Quiróprago Nóxio|r
    .goto 1423,45.1,33.8,40,0
    .goto 1423,48.4,25.8,40,0
    .goto 1423,54.4,30.6,40,0
    .goto 1423,56.7,21.4,40,0
    .goto 1423,49.2,15,40,0
    .goto 1423,38.5,33.5,40,0
    .goto 1423,27,33,40,0
    .goto 1423,17,29.4,40,0
    .complete -6042,2 >>Mate |cMC_ENEMY_Quiróprago Monstruoso|r
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}: vá matando estes pelo caminho|r
    >>O crânio está na {area:2622=Pestilent Scar}, entre Horrores Empesteados e Monstruosidades da Peste.
    .goto 1423,44.26,41.11
    .complete -5181,1 >>Colete |cMC_LOOT_Crânio de Horgus|r (Crânio de Horgus) |cff9a9a9a(Debaixo d'água)|r
step
    >>|cffffd100{area:2264=Corin's Crossing}|r
    >>Cavalgue para o sul até {area:2264=Corin's Crossing}, na estrada. Putrefação Viva estraga em dez minutos: mate rápido o Flagelo da vila e moa as sete peças com Almofariz e Pilão de uma vez. Cuidado: Serviçais Evanescentes chamam ajuda num raio de 25 metros quando caem a 40% de vida. Fora de combate, eles também ficam invisíveis com {spell:10228=Greater Invisibility}.
    .goto 1423,57.27,33.65
    .complete -5211,1 >>Fale com |cMC_FRIENDLY_Espírito da Vila das Flechas|r
    .goto 1423,52.1,55.3,40,0
    .goto 1423,52.1,61.7,40,0
    .goto 1423,38,25.7,40,0
    .goto 1423,31.5,24.4,40,0
    .goto 1423,26.8,23.8,40,0
    .goto 1423,25,19.5,40,0
    .goto 1423,27.9,17.1,40,0
    .goto 1423,21.4,21,40,0
    .collect 15447,7 >>Colete |cMC_LOOT_Putrefação Viva|r (7)
    .complete -6022 >>Complete Matar com propósito
step
    >>|cffffd100Carlin Trilharrubra|r
    .goto 1423,71.6,49.95
    .turnin -5181 >>Entregue Vilões da Vila das Flechas - |cMC_FRIENDLY_Carlin Trilharrubra|r
    .goto 1423,71.6,49.95
    .turnin -5211 >>Entregue Defensores da Vila das Flechas - |cMC_FRIENDLY_Carlin Trilharrubra|r
step
    >>|cffffd100Nathanos Arauto da Praga|r
    .goto 1423,22.23,63.51
    .turnin -6022 >>Entregue Matar com propósito - |cMC_FRIENDLY_Nathanos Arauto da Praga|r
    .goto 1423,22.23,63.51
    .turnin -6042 >>Entregue Pequenos transtornos da Morte-em-Vida - |cMC_FRIENDLY_Nathanos Arauto da Praga|r
step
    >>|cffffd100Tirion Fordring|r
    .goto 1423,5.04,35.71
    .turnin -5543 >>Entregue Céu tingido de sangue - |cMC_FRIENDLY_Tirion Fordring|r
    .goto 1423,5.04,35.71
    .turnin -5544 >>Entregue Carne de verme carniceiro - |cMC_FRIENDLY_Tirion Fordring|r
    .goto 1423,5.04,35.71
    .turnin -5542 >>Entregue Cães demoníacos - |cMC_FRIENDLY_Tirion Fordring|r
    .goto 1423,5.04,35.71
    .accept 5742 >>Aceite Redenção - |cMC_FRIENDLY_Tirion Fordring|r
    .req nivel=52;todas=5542+5543+5544
    .goto 1423,5.04,35.71
    .complete -5742,1 >>Fale com |cMC_FRIENDLY_Tirion Fordring|r
    .goto 1423,5.04,35.71
    .turnin -5742 >>Entregue Redenção - |cMC_FRIENDLY_Tirion Fordring|r
    .goto 1423,5.04,35.71
    .accept 5781 >>Aceite Elixir de memórias esquecidas - |cMC_FRIENDLY_Tirion Fordring|r
    .req nivel=52;pre=5742
step
    >>|cffffd100{area:2261=Undercroft}|r
    .goto 1423,23.85,74.22
    .complete -5781,1 >>Colete |cMC_LOOT_Martelo de Taelan|r (Mercutio Devorapodre)
step
    >>|cffffd100Tirion Fordring|r
    .goto 1423,5.04,35.71
    .turnin -5781 >>Entregue Elixir de memórias esquecidas - |cMC_FRIENDLY_Tirion Fordring|r
step
    >>|cffffd100Kirsta Sombrafunda|r
    .goto 1422,51.83,28.1
    .accept 6004 >>Aceite Negócios inacabados - |cMC_FRIENDLY_Kirsta Sombrafunda|r
    .req nivel=50
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83,71.9,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    .goto 1420,82.95,71.84
    .turnin -5234 >>Entregue Retorno a Baluarte - |cMC_FRIENDLY_Sacerdotisa Sombria Vandis|r
    .goto 1420,82.95,71.84
    .accept 5235 >>Aceite Alvo: Aridez de Garrão - |cMC_FRIENDLY_Sacerdotisa Sombria Vandis|r
    .req nivel=50;pre=5234
    .goto 1420,83.18,72.33
    .turnin -5901 >>Entregue Praga de cupins! - |cMC_FRIENDLY_Guel Levine|r
    .goto 1420,83.18,72.33
    .accept 5902 >>Aceite Praga de cupins! - |cMC_FRIENDLY_Guel Levine|r
    .req nivel=48;pre=5901
step
    .se complete,964
    >>|cffffd100Boticário Trépido|r
    .goto 1420,83.18,69.27
    .turnin -964 >>Entregue Fragmentos de Ossos - |cMC_FRIENDLY_Boticário Trépido|r
step
    .se available,838,55,5098,,
    >>|cffffd100Alto-executor Arcabuz|r
    .goto 1420,83.04,68.88
    .accept 838 >>Aceite Scolomântia - |cMC_FRIENDLY_Alto-executor Arcabuz|r
    .req nivel=55;pre=5098
step
    .se onquest,838
    >>|cffffd100Boticário Trépido|r
    .goto 1420,83.18,69.27
    .turnin -838 >>Entregue Scolomântia - |cMC_FRIENDLY_Boticário Trépido|r
    .goto 1420,83.18,69.27
    .accept 964 >>Aceite Fragmentos de Ossos - |cMC_FRIENDLY_Boticário Trépido|r
    .req nivel=55;pre=838
step
    >>|cffffd100Cruzada Escarlate|r
    .goto 1422,50.4,41.2,31,0
    .goto 1422,53.2,36.9,18,0
    .goto 1422,49.2,33.8,27,0
    .goto 1422,46.4,34.4,28,0
    .complete -6004,4 >>Mate |cMC_ENEMY_Cavaleiro Escarlate|r
    .goto 1422,51.9,44.3,40,0
    .goto 1422,47.3,51.4,40,0
    .goto 1422,40.8,52.4,40,0
    .goto 1422,38.6,56,40,0
    .complete -6004,2 >>Mate |cMC_ENEMY_Caçador Escarlate|r
    .goto 1422,51.2,40.3,15,0
    .goto 1422,49.86,41.47,33,0
    .goto 1422,53.1,37.3,24,0
    .goto 1422,57.5,35.9,15,0
    .complete -6004,3 >>Mate |cMC_ENEMY_Mago Escarlate|r
    .goto 1422,51.37,43.54,40,0
    .goto 1422,47.3,51.3,40,0
    .goto 1422,40.1,52.9,40,0
    .complete -6004,1 >>Mate |cMC_ENEMY_Socorrista Escarlate|r
    .goto 1422,48.31,31.91
    .turnin -5902 >>Entregue Praga de cupins! - |cMC_FRIENDLY_Barril de Cupins|r
    .goto 1422,48.31,31.91
    .accept 6390 >>Aceite Praga de cupins! - |cMC_FRIENDLY_Barril de Cupins|r
    .req nivel=48;pre=5902
step
    >>|cffffd100Kirsta Sombrafunda|r
    .goto 1422,51.83,28.1
    .turnin -6004 >>Entregue Negócios inacabados - |cMC_FRIENDLY_Kirsta Sombrafunda|r
    .goto 1422,51.83,28.1
    .accept 6023 >>Aceite Negócios inacabados - |cMC_FRIENDLY_Kirsta Sombrafunda|r
    .req nivel=50;pre=6004
step
    >>|cffffd100Eiras e Durgen|r
    >>Guarda-caça Eiras fica a leste do acampamento madeireiro; Fidalgo Durgen guarda a estrada a nordeste de Kirsta Sombrafunda, rumo a {area:190=Hearthglen}. Cuidado: há guardas na base da torre e mais um patrulhando em volta dela. Limpe-os antes de encarar o Durgen, para eles não entrarem na briga.
    .goto 1422,57.83,36.1
    .complete -6023,1 >>Mate |cMC_ENEMY_Guarda-caça Eiras|r
    .goto 1422,55.15,23.62
    .complete -6023,2 >>Mate |cMC_ENEMY_Fidalgo Durgen|r
step
    >>|cffffd100Kirsta Sombrafunda|r
    .goto 1422,51.83,28.1
    .turnin -6023 >>Entregue Negócios inacabados - |cMC_FRIENDLY_Kirsta Sombrafunda|r
step
    >>|cffffd100Alvo: Aridez de Garrão|r
    .goto 1422,62.2,59.1
    .complete -5235,1 >>Colete |cMC_LOOT_Chave do Caldeirão da Aridez de Garrão|r (Mestre da Caldeira Almafúria)
    .goto 1422,62.37,58.56
    .turnin -5235 >>Entregue Alvo: Aridez de Garrão - |cMC_FRIENDLY_Caldeirão do Flagelo|r
    .goto 1422,62.37,58.56
    .accept 5236 >>Aceite Retorno a Baluarte - |cMC_FRIENDLY_Caldeirão do Flagelo|r
    .req nivel=50;pre=5235
step
    .se onquest,964
    >>|cffffd100Fragmentos de Ossos|r
    .goto 1422,37.4,55.1
    .complete -964,1 >>Colete |cMC_LOOT_Fragmentos de Ossos|r
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>A oeste, até {area:152=The Bulwark}, uma última vez.
    .goto 1420,82.95,71.84
    .turnin -5236 >>Entregue Retorno a Baluarte - |cMC_FRIENDLY_Sacerdotisa Sombria Vandis|r
    .goto 1420,83.04,68.88
    .turnin -5238 >>Entregue Missão cumprida! - |cMC_FRIENDLY_Alto-executor Arcabuz|r
    .goto 1420,83.18,72.33
    .turnin -6390 >>Entregue Praga de cupins! - |cMC_FRIENDLY_Guel Levine|r
step
    .se onquest,964
    >>|cffffd100Boticário Trépido|r
    .goto 1420,83.18,69.27
    .turnin -964 >>Entregue Fragmentos de Ossos - |cMC_FRIENDLY_Boticário Trépido|r
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se level,>=,56
    >>|cffffd100Instrutor de classe|r
    .goto 1454,47.91,46.15 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,42.77,51.38 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.25,18.6 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.3,85.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se available,1000,54,,,1004+1018
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se zone,1637
    >>|cffffd100Voe para {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Voe para {area:431=Splintertree Post}
step << Paladin/Druid
    >>|cffffd100Voe para {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Voe para {area:1638=Thunder Bluff}
step << Paladin/Druid
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    >>Turak Runa Totem (Druidas) treina em {area:1639=Elder Rise}, Alodor, o Esperançoso (Paladinos) também na cidade.
    .goto 1456,76.88,27.24 << Paladin/Druid
    .goto 1456,25.08,14.54 << Paladin/Druid
    .trainer >>Treine suas magias de classe |cff9a9a9a(Turak Runa Totem no {area:1639=Elder Rise}; Alodor, o Esperançoso)|r << Paladin/Druid
step
    .se available,1000,54,,,1004+1018
    >>|cffffd100Mensageiro do Penhasco Andaventos|r
    .goto 1456,45.95,56.39
    .accept 1000 >>Aceite Uma nova fronteira - |cMC_FRIENDLY_Mensageiro do Penhasco Andaventos|r
    .req nivel=54;fechada=1004+1018
step
    .se onquest,1000
    >>|cffffd100Arquidruida Hamuul Runa Totem|r
    .goto 1456,78.08,29.02
    .turnin -1000 >>Entregue Uma nova fronteira - |cMC_FRIENDLY_Arquidruida Hamuul Runa Totem|r
    .goto 1456,78.08,29.02
    .accept 1123 >>Aceite Ravine Saturna - |cMC_FRIENDLY_Arquidruida Hamuul Runa Totem|r
    .req nivel=54;pre=1000+1004+1018
step
    .se zone,1638
    >>|cffffd100Voe para {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Voe para {area:431=Splintertree Post}
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    .goto 1448,51.03,82.18
    .turnin -5159 >>Entregue O retorno da água purificada à Selva Maleva - |cMC_FRIENDLY_Greta Musgo no Casco|r
    .goto 1448,51.03,82.18
    .accept 5165 >>Aceite Extinguindo as chamas da proteção - |cMC_FRIENDLY_Greta Musgo no Casco|r
    .req nivel=48;pre=5159
step
    >>|cffffd100Extinguindo as chamas da proteção|r
    .goto 1448,37.68,52.69
    .complete -5165,2 >>Interaja com |cMC_PICK_Braseiro da Malícia|r |cff9a9a9a(Debaixo da terra)|r
    .goto 1448,36.73,53.27
    .complete -5165,3 >>Interaja com |cMC_PICK_Braseiro do Sofrimento|r |cff9a9a9a(Debaixo da terra)|r
    .goto 1448,36.27,56.3
    .complete -5165,1 >>Interaja com |cMC_PICK_Braseiro da Dor|r |cff9a9a9a(Debaixo da terra)|r
    .goto 1448,36.48,55.19
    .complete -5165,4 >>Interaja com |cMC_PICK_Braseiro do Ódio|r |cff9a9a9a(Debaixo da terra)|r
step
    >>|cffffd100Greta Musgo no Casco|r
    >>Volte para o sul até o Santuário, perto daqui.
    .goto 1448,51.03,82.18
    .turnin -5165 >>Entregue Extinguindo as chamas da proteção - |cMC_FRIENDLY_Greta Musgo no Casco|r
    .goto 1448,51.03,82.18
    .accept 5242 >>Aceite O golpe final - |cMC_FRIENDLY_Greta Musgo no Casco|r
    .req nivel=48;pre=5165
step
    >>|cffffd100O golpe final|r
    .goto 1448,38.81,46.87
    .complete -5242,1 >>Mate |cMC_ENEMY_Moora|r |cff9a9a9a(Debaixo da terra)|r
    .goto 1448,38.79,46.7
    .complete -5242,2 >>Mate |cMC_ENEMY_Salia|r |cff9a9a9a(Debaixo da terra)|r
    .goto 1448,38.82,46.78
    .complete -5242,3 >>Colete |cMC_LOOT_Cabeça do Lorde das Sombras Fel'Dan|r (Senhor das Sombras Fel'dan) |cff9a9a9a(Debaixo da terra)|r
step
    .se onquest,5202
    >>|cffffd100Arko'narin Capturada|r
    .goto 1448,36.16,55.52
    .turnin -5202 >>Entregue Uma estranha chave vermelha - |cMC_FRIENDLY_Arko'narin Capturada|r
    .goto 1448,36.16,55.52
    .accept 5203 >>Aceite Resgate de Jaedenar - |cMC_FRIENDLY_Arko'narin Capturada|r
    .req nivel=49;pre=5202
step
    .se onquest,5203
    >>|cffffd100Resgate de Jaedenar|r
    .goto 1448,35.5,59.1
    .complete -5203 >>Complete Resgate de Jaedenar
step
    .se available,5887,48,4102,,
    .se has,11515,6
    >>|cffffd100Maibess Brisa do Rio|r
    .goto 1448,46.73,83.18
    .turnin -5887 >>Entregue Bálsamo via caça - |cMC_FRIENDLY_Maibess Brisa do Rio|r
step
    >>|cffffd100Greta Musgo no Casco|r
    .goto 1448,51.03,82.18
    .turnin -5242 >>Entregue O golpe final - |cMC_FRIENDLY_Greta Musgo no Casco|r
step
    .se onquest,5203
    >>|cffffd100Jessir Lunarco|r
    .goto 1448,51.28,82.06
    .turnin -5203 >>Entregue Resgate de Jaedenar - |cMC_FRIENDLY_Jessir Lunarco|r
    .goto 1448,51.28,82.06
    .accept 5204 >>Aceite Retaliação da Luz - |cMC_FRIENDLY_Jessir Lunarco|r
    .req nivel=49;pre=5203
step
    >>|cffffd100Caldeirão de Lenha Morta|r
    .goto 1448,60.14,5.84
    .turnin -5084 >>Entregue Cedendo à corrupção - |cMC_FRIENDLY_Caldeirão de Lenha Morta|r
    .goto 1448,60.14,5.84
    .accept 5085 >>Aceite Meleca misteriosa - |cMC_FRIENDLY_Caldeirão de Lenha Morta|r
    .req nivel=52;pre=5084
step
    .se onquest,8471
    .se rep,576,4
    >>|cffffd100Kernda|r
    .goto 1448,65.41,2.76
    .turnin -8471 >>Entregue Totem Ritual Invernoso - |cMC_FRIENDLY_Kernda|r
    .req pronta=1
step
    >>|cffffd100{zone:1450=Moonglade}|r
    .goto 1450,51.7,45.1,20
step
    >>|cffffd100Ravine Saturna|r
    .goto 1450,51.64,44.99
    .turnin -1123 >>Entregue Ravine Saturna - |cMC_FRIENDLY_Ravine Saturna|r
    .goto 1450,51.64,44.99
    .accept 1124 >>Aceite Terras Devastadas - |cMC_FRIENDLY_Ravine Saturna|r
    .req nivel=54;pre=1123+6762
    >>As duas missões levam a {zone:1451=Silithus}: guarde-as.
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,31.3,45.2,20
step
    .se complete,3909
    >>|cffffd100Bruna Covaneve|r
    >>Da saída do túnel para {zone:1452=Winterspring}, cavalgue para o sul até {area:2246=Frostfire Hot Springs}.
    .goto 1452,31.2,45.13
    .turnin -3909 >>Entregue O elixir Videre - |cMC_FRIENDLY_Bruna Covaneve|r
step
    >>|cffffd100Bruna Covaneve|r
    >>Da saída do túnel para {zone:1452=Winterspring}, cavalgue para o sul até {area:2246=Frostfire Hot Springs}.
    .goto 1452,31.2,45.13
    .turnin -5085 >>Entregue Meleca misteriosa - |cMC_FRIENDLY_Bruna Covaneve|r
    .goto 1452,31.2,45.13
    .accept 5086 >>Aceite Horrores tóxicos - |cMC_FRIENDLY_Bruna Covaneve|r
    .req nivel=52;pre=5085
    .goto 1452,31.2,45.13
    .accept 3912 >>Aceite Encontro na sepultura - |cMC_FRIENDLY_Bruna Covaneve|r
    .req nivel=47;pre=3909
    >>Horrores tóxicos fica em {zone:1448=Felwood}, numa viagem futura: guarde-a.
step
    >>|cffffd100Chifres Impolutos de Yeti|r
    >>Os chifres de Umi, trazidos da sua última parada em {area:2255=Everlook}: as colinas dos yetis começam logo a sudeste de {area:2255=Everlook}. Só Matriarcas e Patriarcas deixam cair chifres, e os Patriarcas chegam ao nível 58: puxe um de cada vez.
    .goto 1452,70.7,37.6,40,0
    .goto 1452,70.4,38.9,40,0
    .goto 1452,71.4,39.1,40,0
    .goto 1452,71.3,40.6,40,0
    .goto 1452,70,41.5,40,0
    .goto 1452,68.7,41.2,40,0
    .goto 1452,66.8,41.4,40,0
    .goto 1452,64.8,40.5,40,0
    .complete -977,1 >>Colete |cMC_LOOT_Chifre Impoluto de Yeti|r (Patriarca Cardo de Gelo, Matriarca Cardo de Gelo) |cff9a9a9a(Debaixo da terra)|r
step
    >>|cffffd100Umi Zombarruga|r
    .goto 1452,60.88,37.69
    .turnin -977 >>Entregue Eu yeti falar uma coisa... - |cMC_FRIENDLY_Umi Zombarruga|r
    .goto 1452,60.88,37.69
    .accept 5163 >>Aceite Eu yeti falar uma coisa... - |cMC_FRIENDLY_Umi Zombarruga|r
    .req nivel=52;pre=977
]===])

MagraoRegisterGuide("pt", [===[
#forever
<< Horde
#key P:50-60/mount-hyjal
#levels 56-58
#name 56-58 {area:616=Mount Hyjal}
#group Magrão Community
#next P:horde/50-60/06-silithus

step
    .se !zone,616
    .fly Everlook,2255 >>Voe para {area:2255=Everlook}
    .goto 1452,61.31,38.87
    .home 2255 >>Defina sua Pedra de Regresso: {area:2255=Everlook}
    .goto 2482,85.5,73.2
step
    .goto 2482,79.95,70.81
    .accept 96830 >>Aceite Farsight Guided - |cMC_FRIENDLY_Thark Gorax|r
step
    >>|cffffd100Loose Cog|r
    .goto 2482,75.21,77.3
    .accept 94479 >>Aceite One Person's Trash - |cMC_FRIENDLY_Loose Cog|r |cff9a9a9a(One Person's Trash)|r
step
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -94479 >>Entregue One Person's Trash - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 95568 >>Aceite Seeds for a New Season - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Seeds for a New Season)|r
    .goto 2482,73.26,81.71
    .accept 95569 >>Aceite Hope for Hatchlings - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Hope for Hatchlings)|r
    .goto 2482,73.26,81.71
    .accept 96796 >>Aceite Woods Workshop - |cMC_FRIENDLY_Ketharas|r
    .req pre=94479
step
    .goto 2482,74,79,30,0
    .goto 2482,77.5,75.5,30,0
    .goto 2482,79,70.5,30,0
    .goto 2482,81.5,68,30,0
    .complete -95568,1 >>Colete |cMC_LOOT_Semente Imaculada|r (Untainted Seed)
    .goto 2482,74,79,30,0
    .goto 2482,77.5,75.5,30,0
    .goto 2482,79,70.5,30,0
    .goto 2482,81.5,68,30,0
    .complete -95569,1 >>Colete |cMC_LOOT_Ovo de Coruja de Hyjal|r (Hyjal Owl Egg)
step
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -95568 >>Entregue Seeds for a New Season - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -95569 >>Entregue Hope for Hatchlings - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 93747 >>Aceite Violence Into Verdure - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Violence Into Verdure)|r
    .req nivel=54;pre=95568
    .goto 2482,73.26,81.71
    .accept 93759 >>Aceite The Bounty of Nature - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(The Bounty of Nature)|r
    .req nivel=54;todas=94479+95568+95569
step
    .goto 2482,60.15,62.08
    .turnin -96796 >>Entregue Woods Workshop - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.15,62.08
    .accept 92594 >>Aceite Kindling, Kinda - |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(Kindling, Kinda)|r
    .goto 2482,60.15,62.08
    .accept 92008 >>Aceite Premiere Parts - |cMC_FRIENDLY_Kaylaena Springwhisper|r
step
    >>Para o sul pelo lado oeste do campo de arbustos até o posto dos anciões. Deixe os Tainted Shrubbery por enquanto: as Folhas Verdejantes deles só caem quando Leaves to Ligatures de Hyacinth está no seu registro, e o guia traz você de volta ao campo de arbustos para as folhas e as mortes de Kaylaena Springwhisper juntas. Bluebell, a mestra de voo, espera junto ao posto; Hyacinth e Thylaen ficam com o ancião Fraxinus.
    .goto 2482,54.95,82.8
    .fp Tainted Foothills,3242 >>Aprenda a rota de voo: {area:16853=Tainted Foothills} - |cMC_FRIENDLY_Bluebell|r
    .goto 2482,54.08,84.17
    .accept 91754 >>Aceite Rub Some Dirt In It - |cMC_FRIENDLY_Hyacinth|r
    .goto 2482,54.08,84.17
    .accept 91755 >>Aceite Leaves to Ligatures - |cMC_FRIENDLY_Hyacinth|r |cff9a9a9a(Leaves to Ligatures)|r
    .req nivel=54
step
    .se group
    >>|cffffd100Celastrus the Bitter|r
    .goto 2482,54.73,84.6
    .accept 91923 >>Aceite Celastrus the Bitter - |cMC_FRIENDLY_Thylaen|r
    .req nivel=54
step
    .goto 2482,56.5,83.5,30,0
    .goto 2482,57.2,89.5,30,0
    .goto 2482,61.6,83.3,30,0
    .goto 2482,64.2,83.3,30,0
    .complete -91754,1 >>Colete |cMC_LOOT_Solo Imaculado|r (Untainted Soil)
    .goto 2482,56.5,83.5,30,0
    .goto 2482,57.2,89.5,30,0
    .goto 2482,61.6,83.3,30,0
    .goto 2482,64.2,83.3,30,0
    .complete -93759,1 >>Colete |cMC_LOOT_Corte de Carne de Hyjal|r (Hyjal Stag)
step
    .goto 2482,62.9,82.9
    .complete -93747,2 >>Use |cMC_LOOT_Saco de Sementes Encantadas|r
    .use 269944
    .goto 2482,66.1,83.5
    .complete -93747,3 >>Use |cMC_LOOT_Saco de Sementes Encantadas|r
    .use 269944
    .goto 2482,66.3,79.2
    .complete -93747,1 >>Use |cMC_LOOT_Saco de Sementes Encantadas|r
    .use 269944
step
    .goto 2482,65.6,73.4,40,0
    .goto 2482,66.4,70.2,40,0
    .goto 2482,69.2,69.5,40,0
    .goto 2482,71.7,72.6,40,0
    .goto 2482,72.6,78.1,40,0
    .goto 2482,76.6,76.1,40,0
    .goto 2482,64.8,66.4,40,0
    .goto 2482,63.7,68.7,40,0
    .complete -92594,1 >>Mate |cMC_ENEMY_Tainted Shrubbery|r
    .goto 2482,65.6,73.4,40,0
    .goto 2482,66.4,70.2,40,0
    .goto 2482,69.2,69.5,40,0
    .goto 2482,71.7,72.6,40,0
    .goto 2482,72.6,78.1,40,0
    .goto 2482,76.6,76.1,40,0
    .goto 2482,64.8,66.4,40,0
    .goto 2482,63.7,68.7,40,0
    .complete -91755,1 >>Colete |cMC_LOOT_Folhas Verdejantes|r (Tainted Shrubbery)
    .goto 2482,57.03,74.82,8,0
    .goto 2482,58.22,78.53,8,0
    .goto 2482,59.38,69.97,8,0
    .goto 2482,59.91,73.26,8,0
    .goto 2482,63.89,70.39,8,0
    .goto 2482,74.39,76.45,8,0
    .complete -93759,2 >>Colete |cMC_LOOT_Tubérculo Escarlate|r (Scarlet Dart Tuber)
step
    .se group
    >>|cffffd100Celastrus the Bitter|r
    .goto 2482,60.9,71,40,0
    .goto 2482,63.9,69,40,0
    .goto 2482,65.56,74.15,15,0
    .goto 2482,63.8,79.3,40,0
    .goto 2482,66.6,77.2,40,0
    .complete -91923,1 >>Colete |cMC_LOOT_Fronde Quebrada de Celastrus|r (Celastrus the Bitter)
step
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -93747 >>Entregue Violence Into Verdure - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -93759 >>Entregue The Bounty of Nature - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 95611 >>Aceite Rites of Respect - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Rites of Respect)|r
    .req nivel=54;pre=93759
step
    .goto 2482,66.7,84.3
    .complete -95611 >>Complete Rites of Respect
step
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -95611 >>Entregue Rites of Respect - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 90487 >>Aceite Ancient Allies - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Ancient Allies)|r
    .req todas=93747+95611
step
    .goto 2482,53.59,84.35
    .turnin -90487 >>Entregue Ancient Allies - |cMC_FRIENDLY_Fraxinus|r
    .goto 2482,53.9,84.43
    .turnin -91754 >>Entregue Rub Some Dirt In It - |cMC_FRIENDLY_Hyacinth|r
    .goto 2482,53.9,84.43
    .turnin -91755 >>Entregue Leaves to Ligatures - |cMC_FRIENDLY_Hyacinth|r
    .goto 2482,53.9,84.43
    .accept 91770 >>Aceite Bark Bite - |cMC_FRIENDLY_Hyacinth|r |cff9a9a9a(Bark Bite)|r
    .req todas=91754+91755
    .goto 2482,53.4,84.3
    .complete -91770 >>Complete Bark Bite
    .goto 2482,53.59,84.35
    .turnin -91770 >>Entregue Bark Bite - |cMC_FRIENDLY_Fraxinus|r
step
    .se onquest,91923
    >>|cffffd100Thylaen|r
    .goto 2482,54.73,84.6
    .turnin -91923 >>Entregue Celastrus the Bitter - |cMC_FRIENDLY_Thylaen|r
step
    .se turnedin,91923
    >>|cffffd100Fine Feathered Friend|r
    .goto 2482,53.59,84.35
    .accept 95766 >>Aceite Fine Feathered Friend - |cMC_FRIENDLY_Fraxinus|r |cff9a9a9a(Fine Feathered Friend)|r
    .req todas=91770+91923
step
    .se group
    >>|cffffd100The Dying Ancients|r
    .goto 2482,53.59,84.35
    .accept 92959 >>Aceite The Dying Ancients - |cMC_FRIENDLY_Fraxinus|r
    .req nivel=55;pre=91770
step
    .se group
    >>|cffffd100Sunderbark|r
    .goto 2482,63.1,73.8
    .complete -92959 >>Complete The Dying Ancients
step
    .se onquest,92959
    >>|cffffd100Fraxinus|r
    .goto 2482,53.59,84.35
    .turnin -92959 >>Entregue The Dying Ancients - |cMC_FRIENDLY_Fraxinus|r
step
    .goto 2482,48.3,86.07
    .turnin -95766 >>Entregue Fine Feathered Friend - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.3,86.07
    .accept 95317 >>Aceite Notation, Notation, Notation - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(Notation, Notation, Notation)|r
    .req nivel=54
    .goto 2482,48.3,86.07
    .accept 95320 >>Aceite A Curious Question - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(A Curious Question)|r
step
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95320 >>Entregue A Curious Question - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 95318 >>Aceite Taste of Ash - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(Taste of Ash)|r
    .req pre=95320
step
    .goto 2482,49.32,69.52
    .complete -95318,1 >>Mate |cMC_ENEMY_Ashen Acolyte|r
    .goto 2482,49.32,69.52
    .complete -95317,1 >>Colete |cMC_LOOT_Notas de Experimentos com Cinza Vil|r (Ashen Acolyte)
step
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95318 >>Entregue Taste of Ash - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 95319 >>Aceite Crystalline Collection - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(Crystalline Collection)|r
    .req nivel=54;pre=95318
step
    .goto 2482,42.91,74.91,8,0
    .goto 2482,46.3,74.18,8,0
    .goto 2482,47.13,74.11,8,0
    .goto 2482,47.72,75.3,8,0
    .goto 2482,48.09,82.72,8,0
    .complete -95319,1 >>Colete |cMC_LOOT_Cristal de Visgo-Vil|r (Fel-Slime Crystal)
    .goto 2482,48.1,82.7
    .complete -95319,2 >>Colete |cMC_LOOT_Cristal Imaculado de Visgo-Vil|r (Pristine Fel-Slime Crystal)
step
    .goto 2482,48.24,85.6
    .turnin -95317 >>Entregue Notation, Notation, Notation - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.24,85.6
    .accept 95380 >>Aceite A Prolific Source - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(A Prolific Source)|r
    .req nivel=54;pre=95317
    .goto 2482,48.24,85.6
    .accept 96262 >>Aceite Prickly Pinecones - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(Prickly Pinecones)|r
    .req nivel=54;pre=95317
step
    #completewith crow-ooze
    .goto 2482,46.14,81.24,40,0
    .goto 2482,40.16,80.24,15,0
    .complete -95380,1 >>Colete |cMC_LOOT_Gosma de Visgo-Vil|r (Noxious Slime)
step
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95319 >>Entregue Crystalline Collection - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 95378 >>Aceite The Hydra's Head - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(The Hydra's Head)|r
    .req pre=95319
    .goto 2482,49.3,77.1
    .accept 95379 >>Aceite A Revenge So Sweet - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(A Revenge So Sweet)|r
    .req nivel=54;pre=95319
step
    .goto 2482,48.1,69.2,33,0
    .goto 2482,46.22,67.62,15,0
    .complete -95378,1 >>Colete |cMC_LOOT_Ossos de Tyaeha Augúrea|r (Tyaeha Darkoath)
    .goto 2482,46.6,70.6,30,0
    .goto 2482,44.69,68.24,26,0
    .complete -95378,2 >>Colete |cMC_LOOT_Ossos de Dazka Sombrassono|r (Dazka Shadowsleep)
    .goto 2482,42.47,72.63
    .complete -95378,3 >>Colete |cMC_LOOT_Ossos de Friso Parabris|r (Frezzlie Popwhiz)
    .goto 2482,49.49,69.6,23,0
    .goto 2482,49.6,73.5,40,0
    .complete -95379,1 >>Mate |cMC_ENEMY_Brashann Grimdark|r
step
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95378 >>Entregue The Hydra's Head - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95379 >>Entregue A Revenge So Sweet - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 96435 >>Aceite A Fitting End - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(A Fitting End)|r
    .req nivel=54;pre=95378
step
    .goto 2482,40.8,80.3
    .complete -96435 >>Complete A Fitting End
    .goto 2482,40.63,80.27
    .turnin -96435 >>Entregue A Fitting End
step
    .se group
    >>|cffffd100Amalgamated Marrow|r
    .goto 2482,40.63,80.27
    .accept 96255 >>Aceite Amalgamated Marrow
    .req nivel=54;pre=96435
    .goto 2482,40.71,80.36
    .complete -96255,1 >>Mate |cMC_ENEMY_Awakened Fel Ash Slime|r
step
    .goto 2482,39.9,83.49,8,0
    .goto 2482,39.96,83.03,8,0
    .goto 2482,39.99,84.66,8,0
    .goto 2482,41.65,86.66,8,0
    .goto 2482,42.73,87.87,8,0
    .goto 2482,51.07,86.72,8,0
    .complete -96262,1 >>Colete |cMC_LOOT_Pinha Espinhosa|r (Prickly Pinecone)
step
    .se onquest,96255
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -96255 >>Entregue Amalgamated Marrow - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 96322 >>Aceite A Revenge Now Bitter - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(A Revenge Now Bitter)|r
    .req nivel=54;pre=96255
    .goto 2482,49.3,77.2
    .complete -96322 >>Complete A Revenge Now Bitter
step
    .se !has,273008,8
    .goto 2482,46.14,81.24,40,0
    .goto 2482,40.16,80.24,15,0
    .complete -95380,1 >>Colete |cMC_LOOT_Gosma de Visgo-Vil|r
step
    #label crow-ooze
    .goto 2482,48.03,85.82
    .turnin -95380 >>Entregue A Prolific Source - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.03,85.82
    .turnin -96262 >>Entregue Prickly Pinecones - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.03,85.82
    .accept 95316 >>Aceite The Experimental Method - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(The Experimental Method)|r
    .req nivel=54;todas=95380+96262
step
    .se onquest,96322
    .goto 2482,48.03,85.82
    .turnin -96322 >>Entregue A Revenge Now Bitter - |cMC_FRIENDLY_Curious Crow|r
step
    .complete -95316 >>Complete The Experimental Method
step
    .goto 2482,48.24,85.6
    .turnin -95316 >>Entregue The Experimental Method - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.24,85.6
    .accept 94782 >>Aceite The Western Post - |cMC_FRIENDLY_Curious Crow|r
    .req nivel=54;pre=95316
step
    >>|cffffd100Velician|r
    .goto 2482,36.63,78.29
    .accept 96321 >>Aceite The Dying God - |cMC_FRIENDLY_Velician|r |cff9a9a9a(The Dying God)|r
step
    .goto 2482,48.03,85.82
    .turnin -96321 >>Entregue The Dying God - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.03,85.82
    .accept 96131 >>Aceite An Oldstone But An Old Friend - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(An Oldstone But An Old Friend)|r
    .req pre=96321
step
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -96131 >>Entregue An Oldstone But An Old Friend - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 92612 >>Aceite Aid from Moonglade - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Aid from Moonglade)|r
    .req pre=96131
step
    .se zone,616
    .fly Moonglade,493 >>Voe para {area:493=Moonglade}
step
    .se zone,618
    .fly Moonglade,493 >>Voe para {area:493=Moonglade}
step
    >>|cffffd100Dendrite Stellardor|r
    .goto 1450,56.11,30.53
    .turnin -92612 >>Entregue Aid from Moonglade - |cMC_FRIENDLY_Dendrite Stellardor|r
    .goto 1450,56.15,30.67
    .accept 96209 >>Aceite The Ancient, Orokai - |cMC_FRIENDLY_Dendrite Stellardor|r |cff9a9a9a(The Ancient, Orokai)|r
    .req pre=92612
step
    >>|cffffd100Orokai|r
    .goto 1450,41.77,43.66
    .turnin -96209 >>Entregue The Ancient, Orokai - |cMC_FRIENDLY_Orokai|r
    .goto 1450,41.77,43.66
    .accept 95006 >>Aceite Stolen Power - |cMC_FRIENDLY_Orokai|r |cff9a9a9a(Stolen Power)|r
    .req pre=96209
    .complete -95006 >>Complete Stolen Power
step
    >>|cffffd100Dendrite Stellardor|r
    .goto 1450,56.15,30.67
    .turnin -95006 >>Entregue Stolen Power - |cMC_FRIENDLY_Dendrite Stellardor|r
    .goto 1450,56.15,30.67
    .accept 93773 >>Aceite The Pact - |cMC_FRIENDLY_Dendrite Stellardor|r
    .req pre=95006
step << skip
    .se onquest,6762
    >>|cffffd100Ravine Saturna|r
    .goto 1450,51.64,44.99
    .turnin -6762 >>Entregue Ravine Saturna - |cMC_FRIENDLY_Ravine Saturna|r
    .goto 1450,51.64,44.99
    .accept 1124 >>Aceite Terras Devastadas - |cMC_FRIENDLY_Ravine Saturna|r
    .req nivel=54;pre=1123+6762
step << skip
    .se turnedin,6762
    .se available,1124,54,1123+6762,,
    >>|cffffd100Ravine Saturna|r
    >>A carta de {zone:1457=Darnassus} já está com Ravine Saturna: pegue Terras Devastadas com ela, na casa dela em {area:2361=Nighthaven}.
    .goto 1450,51.64,44.99
    .accept 1124 >>Aceite Terras Devastadas - |cMC_FRIENDLY_Ravine Saturna|r
    .req nivel=54;pre=1123+6762
step
    >>|cffffd100Voe para {area:2255=Everlook}|r
    .goto 1450,32.31,66.57
    .fp Moonglade,69 >>Aprenda a rota de voo: {area:493=Moonglade}
    .fly Everlook,2255 >>Voe para {area:2255=Everlook}
step
    >>|cffffd100Nami|r
    .goto 1452,61.3,36.93
    .turnin -92008 >>Entregue Premiere Parts - |cMC_FRIENDLY_Nami|r
    .goto 1452,61.3,36.93
    .accept 92009 >>Aceite Crate Expectations - |cMC_FRIENDLY_Nami|r |cff9a9a9a(Crate Expectations)|r
    .req nivel=54;pre=92008
step
    .fly Tainted Foothills,16853 >>Voe para {area:16853=Tainted Foothills}
step
    .goto 2482,60.08,61.72
    .complete -92009 >>Fale com |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.01,61.36
    .turnin -92009 >>Entregue Crate Expectations - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.01,61.36
    .turnin -92594 >>Entregue Kindling, Kinda - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.01,61.36
    .accept 92011 >>Aceite Rubble Rummage - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .req pre=92009
step
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -93773 >>Entregue The Pact - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 96930 >>Aceite The Capricious Corvid - |cMC_FRIENDLY_Ketharas|r
    .req pre=93773
    .goto 2482,73.26,81.71
    .accept 92171 >>Aceite Taking to New Heights - |cMC_FRIENDLY_Ketharas|r
    .req nivel=54;pre=93773
step
    .se onquest,96930
    .goto 2482,48.3,86.07
    .turnin -96930 >>Entregue The Capricious Corvid - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.3,86.07
    .accept 96931 >>Aceite Heading Up the Mountain - |cMC_FRIENDLY_Curious Crow|r
    .req nivel=54;pre=96930
step << skip
    >>|cffffd100{area:17144=Malorne's Retreat}|r
    .goto 2482,25.27,76.04
    .accept 92702 >>Aceite Branch Out - |cMC_FRIENDLY_Fenwick Togglespring|r |cff9a9a9a(Branch Out)|r
    .req nivel=54
    .goto 2482,24.9,77.5
    .complete -92702,1 >>Colete |cMC_LOOT_Galho de Árvore Resistente|r (Sturdy Tree Branch)
    .goto 2482,25.15,76.34
    .turnin -92702 >>Entregue Branch Out - |cMC_FRIENDLY_Fenwick Togglespring|r
    .goto 2482,25.15,76.34
    .accept 92064 >>Aceite Tree Free - |cMC_FRIENDLY_Fenwick Togglespring|r |cff9a9a9a(Tree Free)|r
    .req nivel=54;pre=92702
    .goto 2482,25.27,76.34
    .complete -92064,1 >>Mate |cMC_ENEMY_Tree Branch|r
    .goto 2482,25.15,76.34
    .turnin -92064 >>Entregue Tree Free - |cMC_FRIENDLY_Fenwick Togglespring|r
    .goto 2482,25.15,76.34
    .accept 96559 >>Aceite Supply Drop - |cMC_FRIENDLY_Fenwick Togglespring|r |cff9a9a9a(Supply Drop)|r
    .req nivel=54;pre=92064
step << skip
    .goto 2482,25.4,74.49
    .turnin -96559 >>Entregue Supply Drop
    .goto 2482,25.4,74.49
    .accept 93383 >>Aceite Contents Under Pressure |cff9a9a9a(Contents Under Pressure)|r
    .req nivel=54;pre=96559
    .goto 2482,25.4,74.49
    .turnin -93383 >>Entregue Contents Under Pressure
step
    >>|cffffd100Brerufa|r
    .goto 2482,20.55,71.74
    .accept 93952 >>Aceite Balance Through Strength - |cMC_FRIENDLY_Brerufa|r |cff9a9a9a(Balance Through Strength)|r
    .req nivel=54
step
    .goto 2482,23,69.5,30,0
    .goto 2482,22.3,66,30,0
    .goto 2482,23.8,64,30,0
    .goto 2482,25.8,74,30,0
    .complete -93952,1 >>Mate |cMC_ENEMY_Deadwood Den Guardian|r
step
    >>|cffffd100Brerufa|r
    .goto 2482,20.55,71.74
    .turnin -93952 >>Entregue Balance Through Strength - |cMC_FRIENDLY_Brerufa|r
    .goto 2482,20.55,71.74
    .accept 92111 >>Aceite Of Friend and Fur - |cMC_FRIENDLY_Brerufa|r |cff9a9a9a(Of Friend and Fur)|r
    .req pre=93952
step
    >>|cffffd100Osi Mistpaw|r
    .goto 2482,21.04,80.1
    .turnin -92111 >>Entregue Of Friend and Fur - |cMC_FRIENDLY_Osi Mistpaw|r
    .goto 2482,21.04,80.1
    .accept 93831 >>Aceite Sweetpaw Jam - |cMC_FRIENDLY_Osi Mistpaw|r |cff9a9a9a(Sweetpaw Jam)|r
    .req pre=92111
step
    .goto 2482,19.4,66.5,30,0
    .goto 2482,20.3,71.2,30,0
    .goto 2482,23.5,75.5,30,0
    .goto 2482,27.5,77,30,0
    .goto 2482,31,78.9,30,0
    .goto 2482,33.4,76.7,30,0
    .goto 2482,24.8,77.5,30,0
    .complete -93831,1 >>Colete |cMC_LOOT_Frutinhas de Urso|r (Bear Berries)
step
    .goto 2482,21.04,80.1
    .turnin -93831 >>Entregue Sweetpaw Jam - |cMC_FRIENDLY_Osi Mistpaw|r
    .goto 2482,21.04,80.1
    .accept 91697 >>Aceite Meet the Elders - |cMC_FRIENDLY_Osi Mistpaw|r |cff9a9a9a(Meet the Elders)|r
    .req nivel=54;pre=93831
    .goto 2482,21.63,79.32
    .complete -91697,1 >>Fale com Elder Pinespeaker
    .goto 2482,21.57,78.95
    .complete -91697,2 >>Fale com Elder Mistpaw
    .goto 2482,21.57,78.95
    .turnin -91697 >>Entregue Meet the Elders
    .goto 2482,21.57,78.95
    .accept 93826 >>Aceite Deal Dread to Deadwood
    .req pre=91697
    .goto 2482,20.84,79.81
    .accept 93825 >>Aceite Barkbound Blessings - |cMC_FRIENDLY_Suma Mossmane|r
    .req nivel=54;pre=91697
    .goto 2482,20.6,78.8
    .accept 93827 >>Aceite Windswept Wards - |cMC_FRIENDLY_Thobon Sapclaw|r
    .req pre=91697
step << skip
    .se onquest,91881
    >>|cffffd100The Western Post|r
    .goto 2482,15.55,54.66
    .turnin -91881 >>Entregue The Western Post - |cMC_FRIENDLY_Sefira Everbright|r
step
    .se onquest,94782
    >>|cffffd100The Western Post|r
    .goto 2482,13.89,54.87
    .turnin -94782 >>Entregue The Western Post - |cMC_FRIENDLY_Zet'gan|r
step
    .se onquest,96830
    >>|cffffd100Ortak Lomgok|r
    .goto 2482,12.9,52.72
    .turnin -96830 >>Entregue Farsight Guided - |cMC_FRIENDLY_Ortak Lomgok|r
step
    >>|cffffd100{area:16848=Elderwild}|r
    .goto 2482,13.82,54.57
    .accept 95026 >>Aceite Blight No More - |cMC_FRIENDLY_Zet'gan|r |cff9a9a9a(Blight No More)|r
    .req nivel=54
    .goto 2482,13.82,54.57
    .accept 92609 >>Aceite Feathers in Flight - |cMC_FRIENDLY_Zet'gan|r |cff9a9a9a(Feathers in Flight)|r
    .req nivel=54
    .goto 2482,12.9,52.72
    .accept 96616 >>Aceite Herbs for the Bruised and Weary - |cMC_FRIENDLY_Ortak Lomgok|r
    .req nivel=54
step << skip
    .se level,>=,57.6
    >>|cffffd100Final Death|r
    .goto 2482,15.55,54.66
    .accept 92591 >>Aceite Final Death - |cMC_FRIENDLY_Sefira Everbright|r
    .req nivel=57
step
    .se level,>=,57.85
    >>|cffffd100Final Death|r
    .goto 2482,13.89,54.87
    .accept 92592 >>Aceite Final Death - |cMC_FRIENDLY_Zet'gan|r
    .req nivel=57
step << skip
    .se level,<,57.6
    .se group
    >>|cffffd100Final Death|r
    .goto 2482,15.55,54.66
    .accept 92591 >>Aceite Final Death - |cMC_FRIENDLY_Sefira Everbright|r
    .req nivel=57
step
    .se level,<,57.85
    .se group
    >>|cffffd100Final Death|r
    .goto 2482,13.89,54.87
    .accept 92592 >>Aceite Final Death - |cMC_FRIENDLY_Zet'gan|r
    .req nivel=57
step
    >>|cffffd100Musgo Véu-da-lua|r
    .goto 2482,16,51.9,30,0
    .goto 2482,14.4,46.4,30,0
    .goto 2482,13.3,54.8,30,0
    .complete -93825,1 >>Colete |cMC_LOOT_Musgo Véu-da-lua|r (Moonveil Moss)
step
    >>|cffffd100Eluneth|r
    .goto 2482,18.65,61.98
    .accept 90865 >>Aceite Eyes of the Watchers - |cMC_FRIENDLY_Eluneth|r
    .req nivel=54;todas=94782
step
    .goto 2482,28.91,80.98,8,0
    .goto 2482,30.63,78.88,8,0
    .goto 2482,31.61,82.92,8,0
    .goto 2482,32.8,81.1,8,0
    .goto 2482,33.24,70.51,8,0
    .goto 2482,33.78,80.03,8,0
    .goto 2482,33.85,77.87,8,0
    .goto 2482,34.14,77.79,8,0
    .complete -92609,1 >>Colete |cMC_LOOT_Pena de Coruja de Hyjal|r (Hyjal Owl Nest)
step << skip
    >>|cffffd100Unmarked Grave|r
    .goto 2482,22.45,48.74
    .accept 90702 >>Aceite Disturbed Grave - |cMC_FRIENDLY_Unmarked Grave|r |cff9a9a9a(Disturbed Grave)|r
    .req nivel=54
step
    >>|cffffd100{area:16868=Mourning's Rest}|r
    .goto 2482,21.19,58.28
    .complete -95026,1 >>Mate |cMC_ENEMY_Forgotten Soldier|r
    .goto 2482,20.99,60.14,28,0
    .goto 2482,22.7,56.9,40,0
    .goto 2482,22.8,54.4,36,0
    .goto 2482,22.6,51.6,40,0
    .goto 2482,25.6,54.3,40,0
    .goto 2482,26.5,60.5,40,0
    .complete -95026,2 >>Mate |cMC_ENEMY_Fleshflay Ravener|r
    .goto 2482,22.92,46.31,20,0
    .goto 2482,25.33,52.38,40,0
    .complete -90865,1 >>Colete |cMC_LOOT_Olho do Observador|r (Eternal Sentry)
step << skip
    .se onquest,92591
    .se level,>=,58
    >>|cffffd100Final Death|r
    .goto 2482,28,57.7
    .complete -92591,1 >>Colete |cMC_LOOT_Amuleto do Revivificador|r (Scourge Reanimator)
step << skip
    .se onquest,92591
    .se level,<,58
    .se group
    >>|cffffd100Final Death|r
    .goto 2482,28,57.7
    .complete -92591,1 >>Colete |cMC_LOOT_Amuleto do Revivificador|r (Scourge Reanimator)
step
    .goto 2482,18.65,61.98
    .turnin -90865 >>Entregue Eyes of the Watchers - |cMC_FRIENDLY_Eluneth|r
    .goto 2482,21.6,57.5
    .accept 92100 >>Aceite Anywhere But Here - |cMC_FRIENDLY_Veteran of the Third War|r
    .req nivel=54
step
    .se onquest,96616
    >>|cffffd100Sílfio de Hyjal|r
    .goto 2482,27.4,43.8,30,0
    .goto 2482,29.6,43,30,0
    .goto 2482,30,42.5,30,0
    .goto 2482,29.7,43.8,30,0
    .complete -96616,1 >>Colete |cMC_LOOT_Sílfio de Hyjal|r (Hyjal Silphium)
step << skip
    >>|cffffd100{area:16848=Elderwild}|r
    .goto 2482,15.59,50.2
    .turnin -95027 >>Entregue Feathers in Flight - |cMC_FRIENDLY_Hnaz Blunderflame|r
    .goto 2482,15.55,54.66
    .turnin -92449 >>Entregue Blight No More - |cMC_FRIENDLY_Sefira Everbright|r
    .goto 2482,15.55,54.66
    .turnin -90702 >>Entregue Disturbed Grave - |cMC_FRIENDLY_Sefira Everbright|r
    .goto 2482,15.55,54.66
    .accept 90750 >>Aceite More Work? - |cMC_FRIENDLY_Sefira Everbright|r
    .req pre=92449+95026
step << skip
    .se complete,92591
    >>|cffffd100Final Death|r
    .goto 2482,15.55,54.66
    .turnin -92591 >>Entregue Final Death - |cMC_FRIENDLY_Sefira Everbright|r
step << skip
    .se turnedin,92591
    >>|cffffd100To the Summit of Eternity|r
    .goto 2482,15.55,54.66
    .accept 91688 >>Aceite To the Summit of Eternity - |cMC_FRIENDLY_Sefira Everbright|r
    .req nivel=54;todas=92449+92591
step << skip
    .goto 2482,15.1,51.5
    .complete -90750,1 >>Fale com Peasant
    .goto 2482,15.43,52.05
    .turnin -90750 >>Entregue More Work? - |cMC_FRIENDLY_Daythor Brellan|r
    .goto 2482,15.43,52.05
    .accept 95218 >>Aceite More of the Same - |cMC_FRIENDLY_Daythor Brellan|r |cff9a9a9a(More of the Same)|r
    .req nivel=54;pre=90750
    .goto 2482,15.55,54.66
    .turnin -95218 >>Entregue More of the Same - |cMC_FRIENDLY_Sefira Everbright|r
    .goto 2482,15.55,54.66
    .accept 94832 >>Aceite Belle's Ring - |cMC_FRIENDLY_Sefira Everbright|r |cff9a9a9a(Belle's Ring)|r
    .req nivel=54;todas=95218+90702+90750
    .goto 2482,15.43,52.05
    .turnin -94832 >>Entregue Belle's Ring - |cMC_FRIENDLY_Daythor Brellan|r
step
    >>|cffffd100{area:16848=Elderwild}|r
    .goto 2482,13.82,54.57
    .turnin -95026 >>Entregue Blight No More - |cMC_FRIENDLY_Zet'gan|r
    .goto 2482,13.82,54.57
    .turnin -92609 >>Entregue Feathers in Flight - |cMC_FRIENDLY_Zet'gan|r
    .goto 2482,13.65,53.11
    .accept 91794 >>Aceite Flags of Our Forebears - |cMC_FRIENDLY_Kal'tinzan|r
    .req nivel=54
    .goto 2482,12.9,52.72
    .turnin -96616 >>Entregue Herbs for the Bruised and Weary - |cMC_FRIENDLY_Ortak Lomgok|r
    .goto 2482,12.9,52.72
    .accept 96622 >>Aceite A Rest Without Pain - |cMC_FRIENDLY_Ortak Lomgok|r |cff9a9a9a(A Rest Without Pain)|r
    .req nivel=54;pre=96616
step
    .se onquest,96622
    .goto 2482,11.9,48.6
    .complete -96622,2 >>Fale com |cMC_FRIENDLY_Maruke|r
    .goto 2482,12.9,53.7
    .complete -96622,1 >>Fale com |cMC_FRIENDLY_Enho Runehoof|r
    .goto 2482,12.9,52.9
    .turnin -96622 >>Entregue A Rest Without Pain - |cMC_FRIENDLY_Ortak Lomgok|r
step
    .se group
    >>|cffffd100Head Scratcher|r
    .goto 2482,13.82,54.57
    .accept 92446 >>Aceite Head Scratcher - |cMC_FRIENDLY_Zet'gan|r
    .req nivel=54;pre=92609
step
    .goto 2482,8.75,46.48
    .turnin -92100 >>Entregue Anywhere But Here
    .goto 2482,8.75,46.48
    .accept 96550 >>Aceite Battle Recall |cff9a9a9a(Battle Recall)|r
    .req nivel=54;pre=92100
    .goto 2482,8.76,46.5
    .turnin -96550 >>Entregue Battle Recall
step
    .goto 2482,31.27,50.19
    .accept 93615 >>Aceite Kits and Cats - |cMC_FRIENDLY_Shalla'kal|r
    .req nivel=54
    .goto 2482,32.86,54.34
    .accept 96979 >>Aceite Sacred Refreshment - |cMC_FRIENDLY_Galvinquam Leafsyre|r
    .req nivel=56
step
    >>|cffffd100Lisbael Highfeather|r
    .goto 2482,41.96,52.11
    .accept 96145 >>Aceite Past Wing and Claw - |cMC_FRIENDLY_Lisbael Highfeather|r
step
    .se onquest,96931
    >>|cffffd100Jereman|r
    .goto 2482,41.65,45.92
    .turnin -96931 >>Entregue Heading Up the Mountain - |cMC_FRIENDLY_Jereman|r
    .goto 2482,41.65,45.92
    .accept 96939 >>Aceite The Balance of Life and Death - |cMC_FRIENDLY_Jereman|r |cff9a9a9a(The Balance of Life and Death)|r
    .req pre=96931
    .goto 2482,41.65,45.92
    .accept 96978 >>Aceite Violent Venison - |cMC_FRIENDLY_Jereman|r |cff9a9a9a(Violent Venison)|r
    .req pre=96931
step
    .goto 2482,41.6,44.6
    .complete -96979 >>Complete Sacred Refreshment
    .goto 2482,38.5,47.3
    .complete -93615,1 >>Fale com |cMC_FRIENDLY_Solstice|r
step << skip
    .goto 2482,43.93,38.21
    .accept 92015 >>Aceite Area Denial Skunks - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Area Denial Skunks)|r
    .req nivel=54
    .goto 2482,43.4,36.6
    .complete -92015 >>Complete Area Denial Skunks
    .goto 2482,43.65,36.27
    .turnin -92015 >>Entregue Area Denial Skunks - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .accept 92014 >>Aceite Fox Hole - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Fox Hole)|r
    .req nivel=54;pre=92015
step
    >>|cffffd100Brie|r
    .goto 2482,41.4,36.4
    .complete -93615,3 >>Fale com |cMC_FRIENDLY_Brie|r
step << skip
    .goto 2482,42.5,35
    .complete -92014,1 >>Colete |cMC_LOOT_Rabo de Raposa Folherrugem|r (Rustleaf Fox)
step << skip
    >>|cffffd100Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .turnin -92014 >>Entregue Fox Hole - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .accept 96992 >>Aceite Resupply - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Resupply)|r
    .req nivel=54;pre=92014
step
    .se onquest,96978
    >>|cffffd100Kala'th|r
    .goto 2482,28.59,43.12
    .turnin -96978 >>Entregue Violent Venison - |cMC_FRIENDLY_Kala'th|r
    .goto 2482,28.59,43.12
    .accept 93617 >>Aceite Prey and Predator - |cMC_FRIENDLY_Kala'th|r |cff9a9a9a(Prey and Predator)|r
    .req pre=96978
step << skip
    .goto 2482,31.38,44.31,8,0
    .goto 2482,31.39,44.66,8,0
    .goto 2482,31.9,44.79,8,0
    .goto 2482,33.9,48.24,8,0
    .goto 2482,34.08,47.83,8,0
    .complete -96992,1 >>Colete |cMC_LOOT_Prego|r (Nail)
    .goto 2482,31.38,44.31,8,0
    .goto 2482,31.39,44.66,8,0
    .goto 2482,33.18,42.27,8,0
    .goto 2482,33.49,41.06,8,0
    .goto 2482,33.99,48.35,8,0
    .complete -96992,2 >>Colete |cMC_LOOT_Cantoneira de Metal|r (Metal Bracket)
step
    .se onquest,93617
    .goto 2482,35.16,41.81
    .complete -93617,1 >>Mate |cMC_ENEMY_Predatory Hyjal Stag|r
step
    .se onquest,93617
    >>|cffffd100Kala'th|r
    .goto 2482,28.59,43.12
    .turnin -93617 >>Entregue Prey and Predator - |cMC_FRIENDLY_Kala'th|r
step
    .se onquest,96939
    >>|cffffd100Marrosis|r
    .goto 2482,26.99,50.17
    .turnin -96939 >>Entregue The Balance of Life and Death - |cMC_FRIENDLY_Marrosis|r
    .goto 2482,26.99,50.17
    .accept 92317 >>Aceite Stolen Life - |cMC_FRIENDLY_Marrosis|r
    .req pre=96939
    .goto 2482,26.99,50.17
    .accept 96957 >>Aceite Bone Sweet Bone - |cMC_FRIENDLY_Marrosis|r |cff9a9a9a(Bone Sweet Bone)|r
    .req pre=96939
step
    .se onquest,96957
    .goto 2482,22.9,54.65,8,0
    .goto 2482,23.27,54.93,8,0
    .goto 2482,23.67,53.94,8,0
    .goto 2482,24.36,56.81,8,0
    .goto 2482,24.57,50.7,8,0
    .goto 2482,24.72,49.86,8,0
    .goto 2482,25.09,56.88,8,0
    .goto 2482,25.18,50.09,8,0
    .complete -96957,1 >>Colete |cMC_LOOT_Osso Desbotado de Sol|r (Sun-Bleached Bone)
    .goto 2482,26.2,52.71,40,0
    .goto 2482,22.8,54.4,36,0
    .goto 2482,23.3,47.8,40,0
    .complete -92317,1 >>Colete |cMC_LOOT_Gota de Vida Roubada|r (Fleshflay Ravener, Forgotten Soldier)
step
    .se onquest,92591+92592
    .se level,>=,58
    >>|cffffd100Final Death|r
    .goto 2482,28,57.7
    .complete -92592,1 >>Colete |cMC_LOOT_Amuleto do Revivificador|r (Scourge Reanimator)
step << skip
    .se onquest,92591
    .se level,<,58
    .se group
    >>|cffffd100Final Death|r
    .goto 2482,28,57.7
    .complete -92591,1 >>Colete |cMC_LOOT_Amuleto do Revivificador|r (Scourge Reanimator)
step
    .se onquest,92592
    .se level,<,58
    .se group
    >>|cffffd100Final Death|r
    .goto 2482,28,57.7
    .complete -92592,1 >>Colete |cMC_LOOT_Amuleto do Revivificador|r (Scourge Reanimator)
step
    .se onquest,96957
    >>|cffffd100Marrosis|r
    .goto 2482,26.99,50.17
    .turnin -96957 >>Entregue Bone Sweet Bone - |cMC_FRIENDLY_Marrosis|r
step
    >>|cffffd100Whisperfur|r
    .goto 2482,27,61.9
    .complete -93615,2 >>Fale com |cMC_FRIENDLY_Whisperfur|r
step
    .goto 2482,31.35,50.48
    .turnin -93615 >>Entregue Kits and Cats - |cMC_FRIENDLY_Shalla'kal|r
    .goto 2482,32.86,54.34
    .turnin -96979 >>Entregue Sacred Refreshment - |cMC_FRIENDLY_Galvinquam Leafsyre|r
step
    >>|cffffd100Corrupted Growth|r
    .goto 2482,48.38,56.37
    .accept 96296 >>Aceite Fetid Corruption - |cMC_FRIENDLY_Corrupted Growth|r |cff9a9a9a(Fetid Corruption)|r
    .goto 2482,52.6,60.3
    .complete -96296 >>Complete Fetid Corruption
step
    .se onquest,92171
    >>|cffffd100Skylord Omnuron|r
    .goto 2482,54.23,63.78
    .turnin -92171 >>Entregue Taking to New Heights - |cMC_FRIENDLY_Skylord Omnuron|r
    .goto 2482,54.23,63.78
    .accept 92500 >>Aceite A Bit of the Sky - |cMC_FRIENDLY_Skylord Omnuron|r
    .req pre=92171
step
    .se onquest,96145
    >>|cffffd100Phoebe Highfeather|r
    .goto 2482,54.35,63.82
    .turnin -96145 >>Entregue Past Wing and Claw - |cMC_FRIENDLY_Phoebe Highfeather|r
step
    .goto 2482,54.35,63.82
    .turnin -96296 >>Entregue Fetid Corruption - |cMC_FRIENDLY_Phoebe Highfeather|r
    .goto 2482,54.23,63.78
    .accept 91883 >>Aceite Spear of the Skylord - |cMC_FRIENDLY_Skylord Omnuron|r
    .req nivel=55
    .goto 2482,54.35,63.82
    .accept 92147 >>Aceite Highfeather Helper - |cMC_FRIENDLY_Phoebe Highfeather|r
    .goto 2482,54.35,63.82
    .accept 96252 >>Aceite Tarnished Treasures - |cMC_FRIENDLY_Phoebe Highfeather|r |cff9a9a9a(Tarnished Treasures)|r
    .req nivel=55
step
    .goto 2482,54.3,61.5,40,0
    .goto 2482,55.8,59.1,40,0
    .goto 2482,52.2,58.9,40,0
    .goto 2482,54.4,57.9,40,0
    .goto 2482,50.1,57,40,0
    .goto 2482,46.23,59.14,29,0
    .complete -92147,1 >>Colete |cMC_LOOT_Pena de Alaverme|r (Wormwing Ambusher, Zarrat Wormwing, Wormwing Harpy)
    .goto 2482,54.4,61.3,40,0
    .goto 2482,54.8,58.1,40,0
    .goto 2482,52.1,58.7,40,0
    .goto 2482,49.8,57,40,0
    .goto 2482,46.25,59.25,40,0
    .complete -93827,1 >>Colete |cMC_LOOT_Amuleto Encantado da Harpia|r (Wormwing Ambusher, Zarrat Wormwing, Wormwing Windwitch)
    .goto 2482,47.72,59.49,8,0
    .goto 2482,48.67,57.04,8,0
    .goto 2482,50.03,59.67,8,0
    .goto 2482,52.55,59.79,8,0
    .goto 2482,52.71,60.67,8,0
    .goto 2482,53.27,60.51,8,0
    .complete -96252,1 >>Colete |cMC_LOOT_Bracelete Plumalta Manchado|r (Tarnished Highfeather Bangle)
    .goto 2482,47.7,59.4
    .complete -92500,1 >>Colete |cMC_LOOT_A Joia do Horizonte|r (Jewel of the Horizon)
    .goto 2482,48.52,57.03,40,0
    .goto 2482,52.29,57.04,39,0
    .goto 2482,54.3,61.4,40,0
    .goto 2482,54.5,58.1,38,0
    .complete -91883,1 >>Colete |cMC_LOOT_Lança de Omnuron|r (Zarrat Wormwing)
step
    .goto 2482,54.23,63.78
    .turnin -91883 >>Entregue Spear of the Skylord - |cMC_FRIENDLY_Skylord Omnuron|r
    .goto 2482,54.35,63.82
    .turnin -92147 >>Entregue Highfeather Helper - |cMC_FRIENDLY_Phoebe Highfeather|r
    .goto 2482,54.35,63.82
    .turnin -96252 >>Entregue Tarnished Treasures - |cMC_FRIENDLY_Phoebe Highfeather|r
step
    .se !zone,17144
    .goto 2482,36.1,75.4,20
    .goto 2482,23.9,66.5,20
step
    .goto 2482,36.3,71.91,40,0
    .goto 2482,38.68,67.25,40,0
    .goto 2482,30.11,74.56,40,0
    .goto 2482,31.24,82.24,40,0
    .goto 2482,23.62,65.49,40,0
    .goto 2482,28.14,59.95,40,0
    .complete -93826,1 >>Mate |cMC_ENEMY_Deadwood Totemic|r
    .goto 2482,36.7,69.01,40,0
    .goto 2482,36.04,74.52,36,0
    .goto 2482,31.75,74.24,40,0
    .goto 2482,30.93,81.84,25,0
    .goto 2482,26.16,74.1,29,0
    .goto 2482,23.9,68.49,40,0
    .goto 2482,28.63,59.71,40,0
    .complete -93826,2 >>Mate |cMC_ENEMY_Deadwood Fel-Tender|r
step
    .se group
    .se onquest,92446
    >>|cffffd100Head Scratcher|r
    .goto 2482,35.4,71.3
    .complete -92446,1 >>Colete |cMC_LOOT_Coçadores do Coçador de Cabeça|r (Head Scratcher)
step
    .goto 2482,21.63,79.32
    .turnin -93826 >>Entregue Deal Dread to Deadwood
    .goto 2482,20.84,79.81
    .turnin -93825 >>Entregue Barkbound Blessings - |cMC_FRIENDLY_Suma Mossmane|r
    .goto 2482,20.6,78.8
    .turnin -93827 >>Entregue Windswept Wards - |cMC_FRIENDLY_Thobon Sapclaw|r
step
    >>|cffffd100Galvinquam Leafsyre|r
    .goto 2482,32.86,54.34
    .accept 96991 >>Aceite Trail Assist - |cMC_FRIENDLY_Galvinquam Leafsyre|r
    .req pre=96979
step
    >>|cffffd100Jereman|r
    .goto 2482,41.65,45.92
    .accept 96964 >>Aceite A Clever Creature - |cMC_FRIENDLY_Jereman|r
    .req pre=96931
step << skip
    >>|cffffd100Johun "Punchy" Dillas|r
    .goto 2482,43.93,38.21
    .turnin -96992 >>Entregue Resupply - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
    .goto 2482,43.93,38.21
    .accept 92593 >>Aceite Avalanche of Corruption - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Avalanche of Corruption)|r
    .req nivel=54;pre=96992
step
    .goto 2482,43.64,32.31
    .accept 92960 >>Aceite Siphoned Ephemeral Essence - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .goto 2482,43.61,32.16
    .accept 95793 >>Aceite Stemming the Demon Tide - |cMC_FRIENDLY_Witherbeard|r
    .goto 2482,49.19,32.67
    .accept 96959 >>Aceite Blademaster's Bonfires - |cMC_FRIENDLY_Yashiro|r
step
    >>|cffffd100Maerion Thaelemaches|r
    .goto 2482,63.2,25.8
    .accept 97009 >>Aceite Maerion's Misery - |cMC_FRIENDLY_Maerion Thaelemaches|r
step
    .se onquest,96964
    >>|cffffd100Renalard|r
    .goto 2482,59.93,49.31
    .turnin -96964 >>Entregue A Clever Creature - |cMC_FRIENDLY_Renalard|r
    .goto 2482,59.93,49.31
    .accept 92335 >>Aceite Ashes of the Legion Ascent - |cMC_FRIENDLY_Renalard|r
    .req pre=96964
    .goto 2482,59.93,49.31
    .accept 96971 >>Aceite To Outfox a Demon - |cMC_FRIENDLY_Renalard|r |cff9a9a9a(To Outfox a Demon)|r
    .req pre=96964
step
    >>|cffffd100{area:16866=Dae'gun}|r
    .goto 2482,50.86,36.41
    .complete -95793,1 >>Mate |cMC_ENEMY_Felguard Sentinel|r
    .goto 2482,61.75,31.79,40,0
    .goto 2482,59.3,35.76,40,0
    .goto 2482,56.44,41.38,17,0
    .goto 2482,51.59,37.23,40,0
    .complete -92960,1 >>Colete |cMC_LOOT_Essência Efêmera|r (Defiling Hound)
    .goto 2482,50.11,37.25,8,0
    .goto 2482,51.47,37.99,8,0
    .goto 2482,53.25,34.08,8,0
    .goto 2482,56.8,44.23,8,0
    .goto 2482,61.85,41.12,8,0
    .complete -92011,1 >>Colete |cMC_LOOT_Fio Desencapado|r (Frayed Wire)
    .goto 2482,56.47,46.25,8,0
    .goto 2482,60.12,46.59,8,0
    .goto 2482,61.98,40.34,8,0
    .goto 2482,63.81,40.3,8,0
    .complete -92011,2 >>Colete |cMC_LOOT_Excremento Calcificado|r (Calcified Excrement)
    .goto 2482,55.18,41.22,8,0
    .goto 2482,55.52,41.75,8,0
    .goto 2482,57.31,40.66,8,0
    .goto 2482,58.78,28.27,8,0
    .goto 2482,59,37.84,8,0
    .complete -92011,3 >>Colete |cMC_LOOT_Sucata de Metal Distorcido|r (Warped Metal Scrap)
    .goto 2482,54.8,40
    .complete -96959,2 >>Interaja com |cMC_PICK_Southeast Bonfire|r |cff9a9a9a(acenda-a)|r
    .goto 2482,49.1,36
    .complete -96959,1 >>Interaja com |cMC_PICK_South Bonfire|r |cff9a9a9a(acenda-a)|r
    .goto 2482,49.25,36.02,8,0
    .goto 2482,49.62,37.09,8,0
    .goto 2482,50.11,37.25,8,0
    .goto 2482,50.63,36.67,8,0
    .goto 2482,51.47,37.99,8,0
    .goto 2482,56.1,43.48,8,0
    .goto 2482,56.76,43.84,8,0
    .goto 2482,56.8,44.23,8,0
    .complete -96971,1 >>Colete |cMC_LOOT_Suprimentos Abandonados|r (Abandoned Supplies)
    .goto 2482,49.5,34.6
    .complete -92335,1 >>Colete |cMC_LOOT_Cinzas de Azgalor|r (Azgalor's Ashes)
    .goto 2482,50.86,36.41
    .complete -91794,2 >>Colete |cMC_LOOT_Pedaço de Heráldica da Horda|r (Felguard Sentinel)
    .goto 2482,49.65,37.12,8,0
    .goto 2482,49.7,31.78,8,0
    .goto 2482,53.07,33.84,8,0
    .goto 2482,59.37,40.97,8,0
    .complete -91794,1 >>Colete |cMC_LOOT_Bandeira da Horda|r (Horde Flag)
    .goto 2482,61.6,41.5
    .accept 96998 >>Aceite Tribal Colors - |cMC_FRIENDLY_Troll Remains|r
    .req nivel=54
step
    .goto 2482,43.64,32.31
    .turnin -92960 >>Entregue Siphoned Ephemeral Essence - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .goto 2482,43.61,32.16
    .turnin -95793 >>Entregue Stemming the Demon Tide - |cMC_FRIENDLY_Witherbeard|r
    .goto 2482,49.2,32.7
    .turnin -96959 >>Entregue Blademaster's Bonfires - |cMC_FRIENDLY_Yashiro|r
step
    >>|cffffd100Drawing Down the Malevolent|r
    >>Bethra'zel the Feeble e Mazzogore são elites de nível 60 até que o olho de Elaena Moonwhisper os drene: drene cada um primeiro e depois lute. Drenados, não são mais elites e dá para enfrentá-los sozinho; os jogadores das nossas gravações mataram os dois depois de drenados.
    .goto 2482,43.64,32.31
    .accept 96003 >>Aceite Drawing Down the Malevolent - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .req nivel=54;pre=92960
step << skip
    >>|cffffd100Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .turnin -92593 >>Entregue Avalanche of Corruption - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
step
    .se onquest,96003
    >>|cffffd100Bethra'zel the Feeble|r
    .goto 2482,58.6,32.3
    .complete -96003,1 >>Mate |cMC_ENEMY_Bethra'zel the Feeble|r |cff9a9a9a(Bethra'zel the Feeble)|r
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
    .complete -97009,1 >>Colete |cMC_LOOT_Espeto Canisvil|r (Defiling Hound)
    .goto 2482,63.21,25.9
    .turnin -97009 >>Entregue Maerion's Misery - |cMC_FRIENDLY_Maerion Thaelemaches|r
step
    .se onquest,96003
    >>|cffffd100Mazzogore|r
    .goto 2482,51.85,37.92
    .complete -96003,2 >>Mate |cMC_ENEMY_Mazzogore|r |cff9a9a9a(Mazzogore the Weak)|r
step
    .se complete,96003
    >>|cffffd100Elaena Moonwhisper|r
    .goto 2482,43.64,32.31
    .turnin -96003 >>Entregue Drawing Down the Malevolent - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .goto 2482,43.64,32.31
    .accept 96025 >>Aceite As the Crow Flies - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .req pre=96003
step
    .se onquest,96971
    >>|cffffd100Renalard|r
    .goto 2482,59.93,49.31
    .turnin -96971 >>Entregue To Outfox a Demon - |cMC_FRIENDLY_Renalard|r
step
    .goto 2482,68.7,44.1
    .fp Summit of Eternity,559 >>Aprenda a rota de voo: {area:16849=Summit of Eternity} - |cMC_FRIENDLY_Fayran Elthas|r
    .goto 2482,68.28,46.7
    .turnin -96991 >>Entregue Trail Assist - |cMC_FRIENDLY_Marn Euhorn|r
    .goto 2482,70.85,51.38
    .accept 93197 >>Aceite Mending Communications - |cMC_FRIENDLY_Sebelia|r
    .goto 2482,70.85,51.38
    .home 16849 >>Defina sua Pedra de Regresso: {area:16849=Summit of Eternity}
step << skip
    .se onquest,91688
    >>|cffffd100Thisalee Crow|r
    .goto 2482,68.91,50.03
    .turnin -91688 >>Entregue To the Summit of Eternity - |cMC_FRIENDLY_Thisalee Crow|r
step
    .se onquest,96025
    >>|cffffd100As the Crow Flies|r
    .goto 2482,68.91,50.03
    .turnin -96025 >>Entregue As the Crow Flies - |cMC_FRIENDLY_Thisalee Crow|r
step
    .se group
    .goto 2482,68.28,46.7
    .accept 92017 >>Aceite Cleansing Winds - |cMC_FRIENDLY_Marn Euhorn|r
    .req nivel=56
    .goto 2482,68.83,47.43
    .accept 92533 >>Aceite Twisted Tools - |cMC_FRIENDLY_Toron Rockhoof|r
    .req nivel=56
    .goto 2482,68.91,50.03
    .accept 93584 >>Aceite Cult Closure - |cMC_FRIENDLY_Thisalee Crow|r
    .goto 2482,68.79,50.56
    .accept 93407 >>Aceite A Thorn in the Paw - |cMC_FRIENDLY_Tiala Whitemane|r
step
    .fly Tainted Foothills,16853 >>Voe para {area:16853=Tainted Foothills}
step
    .goto 2482,60.01,61.36
    .turnin -92011 >>Entregue Rubble Rummage - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.01,61.36
    .accept 92328 >>Aceite Siegecraft - |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(Siegecraft)|r
    .req nivel=54;pre=92011
    .goto 2482,60.6,61.2
    .complete -92328 >>Complete Siegecraft
    .goto 2482,60.01,61.36
    .turnin -92328 >>Entregue Siegecraft - |cMC_FRIENDLY_Kaylaena Springwhisper|r
step
    .se onquest,92317
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -92317 >>Entregue Stolen Life - |cMC_FRIENDLY_Ketharas|r
step
    .se onquest,92335
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -92335 >>Entregue Ashes of the Legion Ascent - |cMC_FRIENDLY_Ketharas|r
step
    .se onquest,92500
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -92500 >>Entregue A Bit of the Sky - |cMC_FRIENDLY_Ketharas|r
step
    .se turnedin,92317
    .se turnedin,92335
    .se turnedin,92500
    >>|cffffd100The Staff of the Mountain|r
    .goto 2482,73.26,81.71
    .accept 90647 >>Aceite The Staff of the Mountain - |cMC_FRIENDLY_Ketharas|r
    .req nivel=54;todas=92317+92335+92500
step
    .se onquest,91794+96998+92592
    .goto 2482,13.7,53.1
    .turnin -91794 >>Entregue Flags of Our Forebears - |cMC_FRIENDLY_Kal'tinzan|r
    .goto 2482,13.82,54.57
    .turnin -96998 >>Entregue Tribal Colors - |cMC_FRIENDLY_Zet'gan|r
step << skip
    .se complete,92591
    .goto 2482,15.55,54.66
    .turnin -92591 >>Entregue Final Death - |cMC_FRIENDLY_Sefira Everbright|r
step
    .se complete,92592
    >>|cffffd100Zet'gan|r
    .goto 2482,13.89,54.87
    .turnin -92592 >>Entregue Final Death - |cMC_FRIENDLY_Zet'gan|r
step << skip
    .se turnedin,92591
    >>|cffffd100To the Summit of Eternity|r
    .goto 2482,15.55,54.66
    .accept 91688 >>Aceite To the Summit of Eternity - |cMC_FRIENDLY_Sefira Everbright|r
    .req nivel=54;todas=92449+92591
step
    .se turnedin,92592
    >>|cffffd100To the Summit of Eternity|r
    .goto 2482,13.89,54.87
    .accept 95248 >>Aceite To the Summit of Eternity - |cMC_FRIENDLY_Zet'gan|r
    .req nivel=54;todas=92592+94782+95026
step
    .se onquest,92446
    >>|cffffd100Zet'gan|r
    .goto 2482,13.89,54.87
    .turnin -92446 >>Entregue Head Scratcher - |cMC_FRIENDLY_Zet'gan|r
step
    .fly Summit of Eternity,16849 >>Voe para {area:16849=Summit of Eternity}
step
    .se onquest,90647
    >>|cffffd100Tiala Whitemane|r
    .goto 2482,68.79,50.56
    .turnin -90647 >>Entregue The Staff of the Mountain - |cMC_FRIENDLY_Tiala Whitemane|r
step
    .se onquest,91688+95248
    >>|cffffd100Thisalee Crow|r
    .goto 2482,68.91,50.03
    .turnin -95248 >>Entregue To the Summit of Eternity - |cMC_FRIENDLY_Thisalee Crow|r
step
    .se group
    >>|cffffd100Tiala Whitemane|r
    .goto 2482,68.79,50.56
    .accept 92169 >>Aceite Paying Back the Pact - |cMC_FRIENDLY_Tiala Whitemane|r |cff9a9a9a(Paying Back the Pact)|r
    .req nivel=54;pre=90647
step
    .se group
    .se onquest,92169
    .goto 2482,75.9,35.4
    .complete -92169 >>Complete Paying Back the Pact |cff9a9a9a(Paying Back the Pact)|r
    .goto 2482,72.35,40.4
    .complete -93584,1 >>Mate |cMC_ENEMY_Blackthorne Cultist|r
    .goto 2482,71.49,37.81
    .complete -93584,2 >>Mate |cMC_ENEMY_Blackthorne Adept|r
    .goto 2482,72.35,40.4
    .complete -92533,1 >>Colete |cMC_LOOT_Wicked Ritualist's Kris|r (Blackthorne Cultist)
    .goto 2482,71.49,37.81
    .complete -92533,2 >>Colete |cMC_LOOT_Recoiling Gnarlybark Staff|r (Blackthorne Adept)
    .goto 2482,71.84,38.8,8,0
    .goto 2482,71.92,37.4,8,0
    .goto 2482,71.98,42.17,8,0
    .goto 2482,72.27,43.93,8,0
    .goto 2482,72.57,44.68,8,0
    .goto 2482,72.61,41.05,8,0
    .goto 2482,72.81,37.28,8,0
    .goto 2482,72.89,44.49,8,0
    .complete -93407,1 >>Colete |cMC_LOOT_Semente Espinhosa|r (Thorn Bush)
    .goto 2482,70.23,47.21,19,0
    .goto 2482,76.63,46.59,28,0
    .goto 2482,80.54,45.47,30,0
    .goto 2482,82.59,41.62,34,0
    .complete -92017,1 >>Colete |cMC_LOOT_Pena do Grande Hipogrifo|r (Mountain Squallclimber)
    .goto 2482,71,50,40,0
    .goto 2482,80.3,44,40,0
    .goto 2482,83.3,27.8,40,0
    .goto 2482,71,22.5,40,0
    .goto 2482,58.5,25.8,40,0
    .goto 2482,58.2,47.8,40,0
    .goto 2482,44,53.1,40,0
    .goto 2482,39.7,38.3,40,0
    .complete -92017,2 >>Colete |cMC_LOOT_Cabelo Oleoso da Quimera|r (Wildbreath Chimaerok)
step
    .se group
    .se !onquest,92169
    .goto 2482,72.35,40.4
    .complete -93584,1 >>Mate |cMC_ENEMY_Blackthorne Cultist|r
    .goto 2482,71.49,37.81
    .complete -93584,2 >>Mate |cMC_ENEMY_Blackthorne Adept|r
    .goto 2482,72.35,40.4
    .complete -92533,1 >>Colete |cMC_LOOT_Wicked Ritualist's Kris|r (Blackthorne Cultist)
    .goto 2482,71.49,37.81
    .complete -92533,2 >>Colete |cMC_LOOT_Recoiling Gnarlybark Staff|r (Blackthorne Adept)
    .goto 2482,71.84,38.8,8,0
    .goto 2482,71.92,37.4,8,0
    .goto 2482,71.98,42.17,8,0
    .goto 2482,72.27,43.93,8,0
    .goto 2482,72.57,44.68,8,0
    .goto 2482,72.61,41.05,8,0
    .goto 2482,72.81,37.28,8,0
    .goto 2482,72.89,44.49,8,0
    .complete -93407,1 >>Colete |cMC_LOOT_Semente Espinhosa|r (Thorn Bush)
    .goto 2482,70.23,47.21,19,0
    .goto 2482,76.63,46.59,28,0
    .goto 2482,80.54,45.47,30,0
    .goto 2482,82.59,41.62,34,0
    .complete -92017,1 >>Colete |cMC_LOOT_Pena do Grande Hipogrifo|r (Mountain Squallclimber)
    .goto 2482,71,50,40,0
    .goto 2482,80.3,44,40,0
    .goto 2482,83.3,27.8,40,0
    .goto 2482,71,22.5,40,0
    .goto 2482,58.5,25.8,40,0
    .goto 2482,58.2,47.8,40,0
    .goto 2482,44,53.1,40,0
    .goto 2482,39.7,38.3,40,0
    .complete -92017,2 >>Colete |cMC_LOOT_Cabelo Oleoso da Quimera|r (Wildbreath Chimaerok)
step
    .se group
    .se onquest,92169
    >>|cffffd100Tiala Whitemane|r
    .goto 2482,68.79,50.56
    .turnin -92169 >>Entregue Paying Back the Pact - |cMC_FRIENDLY_Tiala Whitemane|r
step
    .se group
    .goto 2482,68.91,50.03
    .turnin -93584 >>Entregue Cult Closure - |cMC_FRIENDLY_Thisalee Crow|r
    .goto 2482,68.83,47.43
    .turnin -92533 >>Entregue Twisted Tools - |cMC_FRIENDLY_Toron Rockhoof|r
    .goto 2482,68.79,50.56
    .turnin -93407 >>Entregue A Thorn in the Paw - |cMC_FRIENDLY_Tiala Whitemane|r
    .goto 2482,68.28,46.7
    .turnin -92017 >>Entregue Cleansing Winds - |cMC_FRIENDLY_Marn Euhorn|r
step
    >>|cffffd100Voe para {area:2255=Everlook}|r
    .fly Everlook,2255 >>Voe para {area:2255=Everlook}
step
    >>|cffffd100Estalajadeira Vizzi|r
    .goto 1452,61.31,38.87
    .turnin -93197 >>Entregue Mending Communications - |cMC_FRIENDLY_Estalajadeira Vizzi|r
]===])

MagraoRegisterGuide("pt", [===[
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
    >>|cffffd100Estalajadeira Vizzi|r
    .goto 1452,61.31,38.87
    .accept 93406 >>Aceite Unfrozen Deliveries - |cMC_FRIENDLY_Estalajadeira Vizzi|r
    .req nivel=56;pre=93197
step
    .se zone,618
    .se taxi,40
    .fly Gadgetzan,976 >>Voe para {area:976=Gadgetzan}
step
    .se onquest,3912
    >>|cffffd100Gaeriyan|r
    >>Beba o Elixir Videre no cemitério logo a leste de {area:976=Gadgetzan}: ele mata você, e só como fantasma você consegue ver Gaeriyan, em uma fenda rochosa nas colinas bem ao norte dele. Fale com ele lá, depois corra de volta ao seu corpo e ressuscite: a Lápide Conspícua para onde ele manda você fica naquele cemitério.
    .goto 1446,53.96,23.34
    .turnin -3912 >>Entregue Encontro na sepultura - |cMC_FRIENDLY_Gaeriyan|r
    .goto 1446,53.96,23.34
    .accept 3913 >>Aceite A sepultura - |cMC_FRIENDLY_Gaeriyan|r
    .req nivel=47;pre=3912
step
    .se turnedin,3912
    .se available,3913,47,3912,,
    >>|cffffd100Gaeriyan|r
    >>Gaeriyan já conheceu você: beba Elixir Videre no cemitério logo a leste de {area:976=Gadgetzan} e encontre-o, como espírito, na fenda rochosa bem ao norte.
    .goto 1446,53.96,23.34
    .accept 3913 >>Aceite A sepultura - |cMC_FRIENDLY_Gaeriyan|r
    .req nivel=47;pre=3912
step
    .se onquest,4494
    >>|cffffd100Alquimista Almofarrista|r
    .goto 1446,50.88,26.96
    .turnin -4494 >>Entregue A marcha dos silitídeos - |cMC_FRIENDLY_Alquimista Almofarrista|r
    .goto 1446,50.88,26.96
    .accept 4496 >>Aceite Sururu na selva - |cMC_FRIENDLY_Alquimista Almofarrista|r
    .req nivel=50;pre=4493+4494
step
    .se turnedin,4494
    .se available,4496,50,4493+4494,,
    >>|cffffd100Alquimista Almofarrista|r
    .goto 1446,50.88,26.96
    .accept 4496 >>Aceite Sururu na selva - |cMC_FRIENDLY_Alquimista Almofarrista|r |cff9a9a9a(Lá dentro)|r
    .req nivel=50;pre=4493+4494
step
    .se available,4507,50,4496,,
    >>|cffffd100Alquimista Almofarrista|r
    .goto 1446,50.88,26.96
    .accept 4507 >>Aceite O peão captura a rainha - |cMC_FRIENDLY_Alquimista Almofarrista|r |cff9a9a9a(Lá dentro)|r
    .req nivel=50;pre=4496
step
    >>|cffffd100Gaeriyan|r
    .goto 1446,53.84,28.99
    .turnin -3913 >>Entregue A sepultura - |cMC_FRIENDLY_Lápide Evidente|r
    .goto 1446,53.84,28.99
    .accept 3914 >>Aceite Espada de Linken - |cMC_FRIENDLY_Lápide Evidente|r
    .req nivel=47;pre=3913
    >>Espada de Linken volta para Linken na Cratera Un'Goro: guarde-a.
step
    .se complete,3444
    >>|cffffd100Marlon Catarrebite|r
    >>Marlon Catarrebite acampa junto à estrada da {area:1336=Lost Rigger Cove}, ao sul de {area:976=Gadgetzan}.
    .goto 1446,52.65,45.87
    .turnin -3444 >>Entregue O círculo de pedra - |cMC_FRIENDLY_Marlon Catarrebite|r
step
    >>|cffffd100Voe para {area:541=Marshal's Refuge}|r
    .fly Marshal's Refuge,541 >>Voe para {area:541=Marshal's Refuge}
step
    >>|cffffd100{area:541=Marshal's Refuge}|r
    .goto 1449,44.69,8.15
    .turnin -3914 >>Entregue Espada de Linken - |cMC_FRIENDLY_Linken|r
    .goto 1449,44.77,8.02
    .accept 3941 >>Aceite Ajuda gnômica - |cMC_FRIENDLY_Linken|r
    .req nivel=47;pre=3914
    .goto 1449,41.83,2.57
    .turnin -3941 >>Entregue Ajuda gnômica - |cMC_FRIENDLY_J.D. Neri|r
    .goto 1449,41.83,2.57
    .accept 3942 >>Aceite Memória de Linken - |cMC_FRIENDLY_J.D. Neri|r
    .req nivel=47;pre=3941
step
    >>|cffffd100Layo Golpestela|r
    >>O desfiladeiro vindo de Un'Goro sai no {area:3077=Valor's Rest}, o cemitério no nordeste de {zone:1451=Silithus}. Layo Golpestela fica entre os túmulos.
    .goto 1451,81.76,18.92
    .turnin -1124 >>Entregue Terras Devastadas - |cMC_FRIENDLY_Layo Golpestela|r
    .goto 1451,81.76,18.92
    .accept 1125 >>Aceite Os espíritos de Vento Sul - |cMC_FRIENDLY_Layo Golpestela|r
    .req nivel=54;pre=1124
step
    >>|cffffd100Os espíritos de Vento Sul|r
    >>Cavalgue para sudoeste até as ruínas da {area:2738=Southwind Village}. O Relicário Empoeirado para Ravine Saturna fica dentro de uma das casas em ruínas.
    .goto 1451,64.1,47.6,31,0
    .goto 1451,61.9,50.2,40,0
    .goto 1451,62.6,53.8,36,0
    .goto 1451,59.8,53.7,40,0
    .goto 1451,63.3,58.4,24,0
    .goto 1451,60.4,57.5,28,0
    .complete -1125,1 >>Mate |cMC_ENEMY_Druida Torturado|r
    .goto 1451,65.9,49.2,17,0
    .goto 1451,62.7,49.5,40,0
    .goto 1451,63.5,53.1,40,0
    .goto 1451,62.6,56.2,40,0
    .goto 1451,60,55,40,0
    .complete -1125,2 >>Mate |cMC_ENEMY_Sentinela Torturada|r
step
    >>|cffffd100Layo Golpestela|r
    .goto 1451,81.76,18.92
    .turnin -1125 >>Entregue Os espíritos de Vento Sul - |cMC_FRIENDLY_Layo Golpestela|r
    .goto 1451,81.76,18.92
    .accept 1126 >>Aceite A colmeia da torre - |cMC_FRIENDLY_Layo Golpestela|r
    .req nivel=54;pre=1125
step
    >>|cffffd100{area:3425=Cenarion Hold}|r
    .goto 1451,51.89,39.16
    .home 3425 >>Defina sua Pedra de Regresso: {area:3425=Cenarion Hold}
    .goto 1451,51.66,38.65
    .accept 8277 >>Aceite Peçonha mortal do deserto - |cMC_FRIENDLY_Belhatriz Corredente|r
    .req nivel=54
    .goto 1451,51.08,38.06
    .turnin -8276 >>Entregue A retomada de Silithus - |cMC_FRIENDLY_Arauto do Vento Chifre Altivo|r
    .goto 1451,51.08,38.06
    .accept 8280 >>Aceite Defendendo as linhas de suprimento - |cMC_FRIENDLY_Arauto do Vento Chifre Altivo|r
    .req nivel=54
    .goto 1451,49.57,37.34
    .accept 8284 >>Aceite O mistério do crepúsculo - |cMC_FRIENDLY_Geóloga Matarriso|r
    .req nivel=54
    .goto 1451,48.72,36.73
    .fp Cenarion Hold,72 >>Aprenda a rota de voo: {area:3425=Cenarion Hold} - |cMC_FRIENDLY_Runk Adestra Vento|r
step
    .se skill,185,285,Cooking
    >>|cffffd100Calandrath|r
    .goto 1451,51.89,39.16
    .accept 8307 >>Aceite Receita do deserto - |cMC_FRIENDLY_Calandrath|r
    .req nivel=54;prof=185:285:Cooking
step
    >>|cffffd100{zone:1451=Silithus}: vá matando estes pelo caminho|r
    >>Dragatacas, Escorpídeos Petraçoite e Rastejantes da Areia dividem as areias logo ao norte do forte.
    .goto 1451,53.9,32.1,40,0
    .goto 1451,54.9,28.4,40,0
    .goto 1451,57.2,23.6,40,0
    .goto 1451,63.3,22.1,40,0
    .goto 1451,67.5,31.1,40,0
    .goto 1451,72.4,37.5,40,0
    .goto 1451,67.5,47.1,40,0
    .goto 1451,60.2,41.7,40,0
    .complete -8280,1 >>Mate |cMC_ENEMY_Dragataca|r
    .goto 1451,52.8,29.7,40,0
    .goto 1451,52.9,24.4,40,0
    .goto 1451,57.4,22.5,40,0
    .goto 1451,63.9,28.1,40,0
    .goto 1451,62.5,44.3,40,0
    .goto 1451,73.1,39,40,0
    .goto 1451,76.6,29.4,40,0
    .goto 1451,57.4,11,40,0
    .complete -8277,2 >>Colete |cMC_LOOT_Presa de Rastejante da Areia|r (Rastejante da Areia)
    .goto 1451,56.5,32.2,40,0
    .goto 1451,55.3,23.4,40,0
    .goto 1451,57.9,12.3,40,0
    .goto 1451,63.9,15.6,40,0
    .goto 1451,66.5,30.9,40,0
    .goto 1451,61.1,39.8,40,0
    .goto 1451,68.1,45.2,40,0
    .goto 1451,76.2,31.8,40,0
    .complete -8277,1 >>Colete |cMC_LOOT_Aguilhão de Escorpídeo Petraçoite|r (Escorpídeo Petraçoite)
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
    .complete -8284,1 >>Colete |cMC_LOOT_Fragmento de Tabuleta do Crepúsculo|r (Fragmento de Tabuleta do Crepúsculo)
step
    >>|cffffd100{area:3425=Cenarion Hold}|r
    >>Belhatriz Corredente fica no andar de cima do prédio dele: suba por dentro, a seta não distingue os andares.
    .goto 1451,49.57,37.34
    .turnin -8284 >>Entregue O mistério do crepúsculo - |cMC_FRIENDLY_Geóloga Matarriso|r
    .goto 1451,49.57,37.34
    .accept 8285 >>Aceite O desertor - |cMC_FRIENDLY_Geóloga Matarriso|r
    .req nivel=54;pre=8284
    .goto 1451,51.08,38.06
    .turnin -8280 >>Entregue Defendendo as linhas de suprimento - |cMC_FRIENDLY_Arauto do Vento Chifre Altivo|r
    .goto 1451,51.08,38.06
    .accept 8281 >>Aceite Aumentando a segurança - |cMC_FRIENDLY_Arauto do Vento Chifre Altivo|r
    .req nivel=54;pre=8280
    .goto 1451,51.66,38.65
    .turnin -8277 >>Entregue Peçonha mortal do deserto - |cMC_FRIENDLY_Belhatriz Corredente|r
    .goto 1451,51.66,38.65
    .accept 8278 >>Aceite A última esperança de Noggel - |cMC_FRIENDLY_Belhatriz Corredente|r
    .req nivel=54;pre=8277
step
    >>|cffffd100A colmeia da torre|r
    >>De volta à Vila do Vento Sul, suba a torre. Mexer na colmeia do alto faz sair Emboscadores da Colme'Ashi; um deles leva o Objeto Silitídeo Incrustado.
    .goto 1451,60.2,52.4
    .complete -1126,1 >>Colete |cMC_LOOT_Objeto Silitídeo Incrustado|r (Emboscador da Colme'Ashi)
step
    >>|cffffd100Eremita Ortell|r
    >>Cavalgue para sudeste até o {area:3447=Ortell's Hideout}, sob os penhascos de Un'Goro.
    .goto 1451,67.19,69.76
    .turnin -8285 >>Entregue O desertor - |cMC_FRIENDLY_Eremita Ortell|r
    .goto 1451,67.19,69.76
    .accept 8279 >>Aceite O dicionário do crepúsculo - |cMC_FRIENDLY_Eremita Ortell|r
    .req nivel=54;pre=8285
    .goto 1451,66.3,75.6,40,0
    .goto 1451,64.9,86.3,40,0
    .goto 1451,50.4,69.8,40,0
    .goto 1451,42.6,76.3,40,0
    .goto 1451,42.2,87.2,40,0
    .goto 1451,35.8,89.8,40,0
    .goto 1451,30.8,82.1,40,0
    .goto 1451,26.9,76.4,40,0
    .complete -8278,3 >>Colete |cMC_LOOT_Presa de Espreitadora de Rocha|r (Espreitadora de Rocha) |cff9a9a9a(Presa de Espreitadora de Rocha, de Espreitadora de Rocha, 130 metros a sudoeste)|r
step
    >>|cffffd100Dragasmagas e Tenazes|r
    >>Siga para o norte pelas dunas do oeste; Dragasmagas e Tenazes Petraçoite vão daqui até o forte.
    .goto 1451,63.3,62.5,40,0
    .goto 1451,57.8,59,40,0
    .goto 1451,52.8,65,40,0
    .goto 1451,49.4,56.7,40,0
    .goto 1451,40.1,50.8,40,0
    .goto 1451,34.8,53.9,40,0
    .goto 1451,37.8,62.6,40,0
    .goto 1451,35.1,39.1,40,0
    .complete -8281,1 >>Mate |cMC_ENEMY_Dragasmaga|r |cff9a9a9a(Dragasmaga anda por {area:2738=Southwind Village}: procure dentro do círculo no mapa)|r
    .goto 1451,63.4,68.5,40,0
    .goto 1451,67.4,79.2,40,0
    .goto 1451,48.5,68.7,40,0
    .goto 1451,43.1,73.9,40,0
    .goto 1451,41.3,81.1,40,0
    .goto 1451,37.3,87.1,40,0
    .goto 1451,44.8,91.5,40,0
    .goto 1451,35.4,74.6,40,0
    .complete -8278,1 >>Colete |cMC_LOOT_Aguilhão de Esfolador Petraçoite|r (Esfolador Petraçoite)
    .goto 1451,66.3,75.6,40,0
    .goto 1451,64.9,86.3,40,0
    .goto 1451,50.4,69.8,40,0
    .goto 1451,42.6,76.3,40,0
    .goto 1451,42.2,87.2,40,0
    .goto 1451,35.8,89.8,40,0
    .goto 1451,30.8,82.1,40,0
    .goto 1451,26.9,76.4,40,0
    .complete -8278,3 >>Colete |cMC_LOOT_Presa de Espreitadora de Rocha|r (Espreitadora de Rocha)
step
    >>|cffffd100Esfoladores e Espreitadoras de Rocha|r
    >>Esfoladores Açoita-pedra (Esfolador Petraçoite) e Espreitadores das Rochas (Espreitadora de Rocha) vagam pelas dunas ao norte de {area:2744=Hive'Regal}, no sudeste de {zone:1451=Silithus}.
    .goto 1451,66.3,75.6,40,0
    .goto 1451,64.9,86.3,40,0
    .goto 1451,50.4,69.8,40,0
    .goto 1451,42.6,76.3,40,0
    .goto 1451,42.2,87.2,40,0
    .goto 1451,35.8,89.8,40,0
    .goto 1451,30.8,82.1,40,0
    .goto 1451,26.9,76.4,40,0
    .complete -8278,3 >>Colete |cMC_LOOT_Presa de Espreitadora de Rocha|r (Espreitadora de Rocha)
    .goto 1451,67.4,79.2,40,0
    .goto 1451,63.4,68.5,40,0
    .goto 1451,48.5,68.7,40,0
    .goto 1451,43.1,73.9,40,0
    .goto 1451,41.3,81.1,40,0
    .goto 1451,37.3,87.1,40,0
    .goto 1451,44.8,91.5,40,0
    .goto 1451,35.4,74.6,40,0
    .complete -8278,1 >>Colete |cMC_LOOT_Aguilhão de Esfolador Petraçoite|r (Esfolador Petraçoite)
step
    >>|cffffd100Vanguarda do Crepúsculo|r
    >>Guardião do Crepúsculo Exeter anda pelo acampamento da Vanguarda, no extremo sudoeste. Guarde cada Texto Codificado do Crepúsculo que os sectários deixarem cair: Bor Juba Agreste e Ortell querem dez cada um mais tarde.
    .goto 1451,16.09,86.37
    .complete -8279,2 >>Colete |cMC_LOOT_Dicionário do Crepúsculo – Capítulo 2|r (Guardião do Crepúsculo Exeter)
step
    >>|cffffd100Aguilhão de Tenaz Petraçoite|r
    .goto 1451,34.1,66.8,40,0
    .goto 1451,40.3,66.7,40,0
    .goto 1451,42.7,58,40,0
    .goto 1451,49.6,64.2,40,0
    .goto 1451,56.5,56.1,40,0
    .goto 1451,58.8,64.5,40,0
    .goto 1451,64.8,61.4,40,0
    .goto 1451,43.4,45.1,40,0
    .complete -8278,2 >>Colete |cMC_LOOT_Aguilhão de Tenaz Petraçoite|r (Tenaz Petraçoite)
step
    >>|cffffd100{area:3098=Twilight Post}|r
    >>Tutora do Crepúsculo Mayna ocupa o acampamento no oeste.
    .goto 1451,26.35,36.62
    .complete -8279,1 >>Colete |cMC_LOOT_Dicionário do Crepúsculo – Capítulo 1|r (Tutora do Crepúsculo Mayna)
step
    >>|cffffd100{area:3099=Twilight Outpost}|r
    >>Guardião do Crepúsculo Havunth fica no posto a oeste de {area:3425=Cenarion Hold}. Guarde também os Textos Codificados do Crepúsculo que caírem aqui.
    .goto 1451,40.86,42.22
    .complete -8279,3 >>Colete |cMC_LOOT_Dicionário do Crepúsculo – Capítulo 3|r (Guardião do Crepúsculo Havunth)
step
    .se onquest,8307
    >>|cffffd100Livro de Receitas da Sandy|r
    .goto 1451,37.9,45.3
    .turnin -8307 >>Entregue Receita do deserto - |cMC_FRIENDLY_Livro de Receitas da Sandy|r
    .req prof=185:285:Cooking
    .goto 1451,37.94,45.31
    .accept 8313 >>Aceite Compartilhando o conhecimento - |cMC_FRIENDLY_Livro de Receitas da Sandy|r
    .req nivel=54;pre=8307;prof=185:285:Cooking
step
    >>|cffffd100{area:3425=Cenarion Hold}|r
    >>Belhatriz Corredente e Noggel Corredente ficam no andar de cima do prédio deles: suba por dentro, a seta não distingue os andares.
    .goto 1451,48.57,37.78
    .accept 8318 >>Aceite Comunicação secreta - |cMC_FRIENDLY_Bor Juba Agreste|r |cff9a9a9a(Bor Juba Agreste, no lado oeste do Forte)|r
    .req nivel=57
    .goto 1451,49.2,34.18
    .accept 8304 >>Aceite Querida Natália - |cMC_FRIENDLY_Comandante Mar'alith|r
    .req nivel=58
    .goto 1451,51.08,38.06
    .turnin -8281 >>Entregue Aumentando a segurança - |cMC_FRIENDLY_Arauto do Vento Chifre Altivo|r
    .goto 1451,51.66,38.65
    .turnin -8278 >>Entregue A última esperança de Noggel - |cMC_FRIENDLY_Belhatriz Corredente|r
    .goto 1451,51.63,38.5
    .accept 8282 >>Aceite Algibeira perdida do Noggel - |cMC_FRIENDLY_Noggel Corredente|r
    .req nivel=54;pre=8278
step
    .se onquest,8313
    >>|cffffd100Calandrath|r
    .goto 1451,51.89,39.16
    .turnin -8313 >>Entregue Compartilhando o conhecimento - |cMC_FRIENDLY_Calandrath|r
    .req prof=185:285:Cooking
step
    .se group
    .goto 1451,51.35,38.27
    .accept 8283 >>Aceite Procura-se: Agarramata, o Terror das Areias - |cMC_FRIENDLY_Pôster de Procura-se: Agarramata|r
    .req nivel=54
step
    >>|cffffd100Eremita Ortell|r
    .goto 1451,67.19,69.76
    .turnin -8279 >>Entregue O dicionário do crepúsculo - |cMC_FRIENDLY_Eremita Ortell|r
    .goto 1451,67.19,69.76
    .accept 8287 >>Aceite Intenção terrível - |cMC_FRIENDLY_Eremita Ortell|r
    .req nivel=54;pre=8279
    .goto 1451,67.19,69.76
    .accept 8323 >>Aceite Crentes Fiéis - |cMC_FRIENDLY_Eremita Ortell|r
    .req nivel=54;pre=8279
step
    >>|cffffd100Algibeira perdida do Noggel|r
    .goto 1451,44.56,91.38
    .complete -8282,1 >>Colete |cMC_LOOT_Algibeira do Noggel|r (Noggle's Satchel)
step
    .se onquest,8283
    .se group
    >>|cffffd100Agarramata|r
    .goto 1451,45.1,92.3
    .complete -8283,1 >>Colete |cMC_LOOT_Tenaz da Agarramata|r (Agarramata)
step
    >>|cffffd100Querida Natália|r
    >>Frankal Pontepedra e Rutgar Formaglifo acampam no Acampamento Barbabronze, logo ao norte das montanhas da bolsa. Interrogue-os: passe por toda a conversa de cada um; não precisa lutar com eles.
    .goto 1451,40.8,88.9
    .complete -8304,1 >>Fale com |cMC_FRIENDLY_Frankal Pontepedra|r
    .goto 1451,41.3,88.5
    .complete -8304,2 >>Fale com |cMC_FRIENDLY_Rutgar Formaglifo|r
    .goto 1451,41.28,88.45
    .turnin -8308 >>Entregue A carta perdida de Brann Barbabronze - |cMC_FRIENDLY_Rutgar Formaglifo|r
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
    .complete -8318,1 >>Colete |cMC_LOOT_Texto Codificado do Crepúsculo|r (Geolorde do Crepúsculo, Suserano do Crepúsculo, Petraz do Crepúsculo)
    .goto 1451,20.6,84.5,40,0
    .goto 1451,18.4,81.7,40,0
    .goto 1451,22.8,68.7,40,0
    .goto 1451,24.9,36.7,40,0
    .goto 1451,27.5,32.8,40,0
    .goto 1451,18,31.2,40,0
    .goto 1451,39,41.7,40,0
    .goto 1451,40.9,44.7,40,0
    .collect 20404,20 >>Colete |cMC_LOOT_Texto Codificado do Crepúsculo|r (20) |cff9a9a9a(dez para cada missão: Bor Juba Agreste recebe os dele antes de Ortell)|r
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
    .complete -8323,1 >>Colete |cMC_LOOT_Texto Codificado do Crepúsculo|r (Geolorde do Crepúsculo, Suserano do Crepúsculo, Petraz do Crepúsculo) |cff9a9a9a(Os textos que sobraram dos sectários)|r
step
    >>|cffffd100De volta ao {area:3425=Cenarion Hold}|r
    >>Noggel Corredente fica no andar de cima do prédio dele: suba por dentro, a seta não distingue os andares.
    .goto 1451,48.57,37.78
    .turnin -8318 >>Entregue Comunicação secreta - |cMC_FRIENDLY_Bor Juba Agreste|r
    .goto 1451,49.2,34.18
    .turnin -8287 >>Entregue Intenção terrível - |cMC_FRIENDLY_Comandante Mar'alith|r
    .goto 1451,49.2,34.18
    .turnin -8304 >>Entregue Querida Natália - |cMC_FRIENDLY_Comandante Mar'alith|r
    .goto 1451,51.63,38.5
    .turnin -8282 >>Entregue Algibeira perdida do Noggel - |cMC_FRIENDLY_Noggel Corredente|r
    >>A próxima tarefa de Mar'alith, No ventre da loucura, leva você a {area:2744=Hive'Regal} entre elites. Pule.
step
    .se onquest,8283
    >>|cffffd100Vish Kozus|r
    .goto 1451,50.75,33.65
    .turnin -8283 >>Entregue Procura-se: Agarramata, o Terror das Areias - |cMC_FRIENDLY_Vish Kozus|r
step
    >>|cffffd100Eremita Ortell|r
    .goto 1451,67.19,69.76
    .turnin -8323 >>Entregue Crentes Fiéis - |cMC_FRIENDLY_Eremita Ortell|r
step
    >>|cffffd100Layo Golpestela|r
    >>Cavalgue para nordeste até o {area:3077=Valor's Rest}; você sai de {zone:1451=Silithus} pelo desfiladeiro ao lado.
    .goto 1451,81.76,18.92
    .turnin -1126 >>Entregue A colmeia da torre - |cMC_FRIENDLY_Layo Golpestela|r
    .goto 1451,81.76,18.92
    .accept 6844 >>Aceite Umbero, o arquivista - |cMC_FRIENDLY_Layo Golpestela|r
    .req nivel=54;pre=1126
step
    >>|cffffd100{zone:1449=Un'Goro Crater}|r
    .goto 1449,44.7,8.1,20
step
    .se available,4492,50,,,
    >>|cffffd100{area:541=Marshal's Refuge}|r
    .goto 1449,43.57,8.33
    .accept 4492 >>Aceite Perdido! - |cMC_FRIENDLY_Espraga Froque|r
    .req nivel=50
step
    .se available,974,51,,,
    >>|cffffd100Gualter|r
    .goto 1449,30.94,50.25
    .accept 974 >>Aceite Morno... morno... quente! - |cMC_FRIENDLY_Gualter|r
    .req nivel=51
step
    .se onquest,974
    >>|cffffd100Termômetro do Gualter|r
    >>Siga para o leste até {area:537=Fire Plume Ridge}, suba e use Termômetro do Gualter na fenda de lava perto do topo; depois volte para o oeste até Gualter.
    .goto 1449,49.7,45.6
    .complete -974 >>Complete Morno... morno... quente!
step
    .se onquest,974
    >>|cffffd100Gualter|r
    .goto 1449,30.94,50.25
    .turnin -974 >>Entregue Morno... morno... quente! - |cMC_FRIENDLY_Gualter|r
    .goto 1449,30.94,50.25
    .accept 980 >>Aceite As novas fontes - |cMC_FRIENDLY_Gualter|r
    .req nivel=51;pre=974
    >>Gualter manda você até Bruna Covaneve em {zone:1452=Winterspring}: guarde.
step
    .se onquest,4496
    >>|cffffd100Sururu na selva|r
    >>Só se você pegou Sururu na selva em {area:976=Gadgetzan} no caminho: os Gorishi de {area:540=Slithering Scar}, ao sul de {area:537=Fire Plume Ridge}, deixam cair a Glândula de Odor, e a maioria das feras e plantas da cratera deixa cair Solo de Un'Goro.
    .goto 1449,46.4,73.4,40,0
    .goto 1449,44.4,76.7,40,0
    .goto 1449,47.7,76.5,40,0
    .goto 1449,44,80.8,40,0
    .goto 1449,51.6,73.1,26,0
    .goto 1449,50.9,76.9,40,0
    .complete -4496,1 >>Colete |cMC_LOOT_Glândula Odorífera Gorishi|r (Gorishi Aniquiladora, Vespa Gorishi, Gorishi Aguilhante)
    .goto 1449,48.1,76,40,0
    .goto 1449,68.8,77.6,40,0
    .goto 1449,74.2,51,40,0
    .goto 1449,63.8,42.3,40,0
    .goto 1449,52.7,45.5,40,0
    .goto 1449,55.5,28.8,40,0
    .goto 1449,56.1,9.8,40,0
    .goto 1449,70.7,27.7,40,0
    .complete -4496,2 >>Colete |cMC_LOOT_Solo de Un'Goro|r (Vespa Gorishi, Guarda da Colmeia Gorishi, Gorishi Trabalhadora)
step
    .se onquest,4507
    >>|cffffd100O peão captura a rainha|r
    >>Use Isca para a Rainha Gorishi onde a seta apontar, dentro da colmeia Gorishi de {area:540=Slithering Scar}, para chamar Rainha da Colmeia Gorishi (nível 56).
    .goto 1449,43.5,81
    .complete -4507,1 >>Use |cMC_LOOT_Isca para a Rainha Gorishi|r
    .use 11833
    .goto 1449,43.9,81.4
    .complete -4507,1 >>Colete |cMC_LOOT_Cérebro da Rainha Gorishi|r (Rainha da Colmeia Gorishi)
step
    >>|cffffd100Torwa Mateiro|r
    .goto 1449,71.51,76.01
    .accept 4292 >>Aceite A isca para Lar'korwi - |cMC_FRIENDLY_Torwa Mateiro|r
    .req nivel=48;pre=4291
    .goto 1449,71.51,76.01
    .accept 4301 >>Aceite O poderoso U'cha - |cMC_FRIENDLY_Torwa Mateiro|r
    .req nivel=50;pre=4289
step
    >>|cffffd100Lar'korwi|r
    .goto 1449,79.65,49.83
    .complete -4292,1 >>Colete |cMC_LOOT_Cabeça do Lar'korwi|r (Lar'korwi)
step
    .se onquest,4492
    >>|cffffd100Ringo|r
    >>Ringo está sentado na serra, perdido e exausto.
    .goto 1449,51.84,49.92
    .turnin -4492 >>Entregue Perdido! - |cMC_FRIENDLY_Ringo|r
    .goto 1449,51.84,49.92
    .accept 4491 >>Aceite O calor tá de matar - |cMC_FRIENDLY_Ringo|r
    .req nivel=50;pre=4492
step
    .se onquest,4491
    >>|cffffd100Escolte Ringo|r
    >>Leve Ringo para o norte até {area:541=Marshal's Refuge}. Quando ele desmaiar, use Cantil da Espraga nele para acordá-lo.
    .complete -4491 >>Complete O calor tá de matar
step
    .se onquest,4491
    >>|cffffd100{area:541=Marshal's Refuge}|r
    .goto 1449,43.57,8.33
    .turnin -4491 >>Entregue O calor tá de matar - |cMC_FRIENDLY_Espraga Froque|r
step
    .se onquest,4301
    >>|cffffd100O poderoso U'cha|r
    .goto 1449,68.1,12.6
    .complete -4301,1 >>Colete |cMC_LOOT_Pelagem de U'cha|r (U'cha)
step
    >>|cffffd100Torwa Mateiro|r
    .goto 1449,71.51,76.01
    .turnin -4292 >>Entregue A isca para Lar'korwi - |cMC_FRIENDLY_Torwa Mateiro|r
    .goto 1449,71.51,76.01
    .turnin -4301 >>Entregue O poderoso U'cha - |cMC_FRIENDLY_Torwa Mateiro|r
step
    >>|cffffd100{zone:1446=Tanaris}|r
    .goto 1446,52.4,27,20
step
    .se has,8564,1
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.34,26.97
    .turnin -2741 >>Entregue O super ovomático - |cMC_FRIENDLY_Ovomático|r
step
    .se onquest,4496
    >>|cffffd100Alquimista Almofarrista|r
    .goto 1446,50.88,26.96
    .turnin -4496 >>Entregue Sururu na selva - |cMC_FRIENDLY_Alquimista Almofarrista|r
step
    .se onquest,4507
    >>|cffffd100Alquimista Almofarrista|r
    .goto 1446,50.88,26.96
    .turnin -4507 >>Entregue O peão captura a rainha - |cMC_FRIENDLY_Alquimista Almofarrista|r
    .goto 1446,50.88,26.96
    .accept 4509 >>Aceite A calmaria que precede a tempestade - |cMC_FRIENDLY_Alquimista Almofarrista|r
    .req nivel=50;pre=4507
step
    >>|cffffd100Voe para {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Voe para {area:1637=Orgrimmar}
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Instrutor de classe|r
    .goto 1454,35.49,87.79 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.33,86.04 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,48.27,47.08 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,80.39,32.13 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Treine suas magias de classe << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step << Paladin
    >>|cffffd100Instrutor de paladino|r
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Treine suas magias de classe |cff9a9a9a(Alodor, o Esperançoso em {zone:1456=Thunder Bluff}; {zone:1454=Orgrimmar} não tem instrutor de paladino)|r << Paladin
step
    .se onquest,4509
    >>|cffffd100Zilzibin Tamborleiro|r
    .goto 1454,56.34,46.64
    .turnin -4509 >>Entregue A calmaria que precede a tempestade - |cMC_FRIENDLY_Zilzibin Tamborleiro|r
    .goto 1454,56.26,46.8
    .accept 4511 >>Aceite A calmaria que precede a tempestade - |cMC_FRIENDLY_Zilzibin Tamborleiro|r
    .req nivel=50;pre=4509
step
    .se onquest,4511
    >>|cffffd100Karus|r
    .goto 1454,49.59,68.81
    .turnin -4511 >>Entregue A calmaria que precede a tempestade - |cMC_FRIENDLY_Karus|r
]===])

MagraoRegisterGuide("pt", [===[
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
    >>Em Valley of Spirits.
    .goto 1454,37.93,87.43
    .turnin -7836 >>Entregue Uma doação de runatrama - |cMC_FRIENDLY_Vehena|r
step
    .se has,14047,60
    >>|cffffd100Rashana Strangulaço|r
    .goto 1454,63.29,51.12
    .turnin -7824 >>Entregue Uma doação de runatrama - |cMC_FRIENDLY_Rashana Strangulaço|r
step
    >>|cffffd100Voe para {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Voe para {area:431=Splintertree Post}
step
    >>|cffffd100{zone:1448=Felwood}|r
    .goto 1448,51.2,82.1,20
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    >>Voe para {area:431=Splintertree Post} e siga para o noroeste pela estrada que sai de {zone:1440=Ashenvale} para {zone:1448=Felwood}. {area:2479=Emerald Sanctuary} é o acampamento dos druidas logo depois da fronteira.
    .goto 1448,51.29,81.6
    .turnin -3942 >>Entregue Memória de Linken - |cMC_FRIENDLY_Eridan Brisazul|r
    .goto 1448,51.29,81.6
    .accept 4084 >>Aceite Coração de prata - |cMC_FRIENDLY_Eridan Brisazul|r
    .req nivel=47;pre=3942
step
    .se onquest,5204
    >>|cffffd100Rakaiah|r
    .goto 1448,38.3,50.51
    .complete -5204,1 >>Mate |cMC_ENEMY_Rakaiah|r
    .goto 1448,38.44,50.46
    .turnin -5204 >>Entregue Retaliação da Luz - |cMC_FRIENDLY_Restos Mortais de Trey Forjaleve|r
    .goto 1448,38.44,50.46
    .accept 5385 >>Aceite Os Restos Mortais de Trey Forjaleve - |cMC_FRIENDLY_Restos Mortais de Trey Forjaleve|r
    .req nivel=49;pre=5204
step
    .se turnedin,5204
    .se available,5385,49,5204,,
    >>|cffffd100Restos Mortais de Trey Forjaleve|r
    .goto 1448,38.44,50.46
    .accept 5385 >>Aceite Os Restos Mortais de Trey Forjaleve - |cMC_FRIENDLY_Restos Mortais de Trey Forjaleve|r
    .req nivel=49;pre=5204
step
    .se complete,4741
    >>|cffffd100Trull Ruinazar|r
    >>Siga a estrada para o norte, passando por {area:1763=Jaedenar}, até {area:1997=Bloodvenom Post}.
    .goto 1448,34.68,52.76
    .turnin -4741 >>Entregue Guardiões selvagens - |cMC_FRIENDLY_Trull Ruinazar|r
step
    >>|cffffd100{area:1997=Bloodvenom Post}|r
    >>Siga a estrada para o norte, passando por {area:1763=Jaedenar}, até {area:1997=Bloodvenom Post}.
    .goto 1448,34.68,52.76
    .accept 4721 >>Aceite Guardiões selvagens - |cMC_FRIENDLY_Trull Ruinazar|r
    .req nivel=52;pre=4741
step
    >>|cffffd100Horrores tóxicos|r
    .goto 1448,51.01,23.18,38,0
    .goto 1448,49.38,23.27,40,0
    .complete -5086,1 >>Colete |cMC_LOOT_Gotinha de Horror Tóxico|r (Horror Tóxico)
    .goto 1448,53.7,27.4,40,0
    .goto 1448,48,38.5,40,0
    .goto 1448,39.5,30.9,40,0
    .goto 1448,38,43.7,40,0
    .goto 1448,38.1,56,40,0
    .goto 1448,44,65.3,40,0
    .goto 1448,50,77.1,40,0
    .goto 1448,40.4,80.4,40,0
    .complete -4084,1 >>Colete |cMC_LOOT_Garras Prateadas|r (Urso-cinzento Garraivoso, Urso Garraivoso, Espancador Garraivoso)
    .goto 1448,51.8,24.8,40,0
    .goto 1448,53.2,23.4,16,0
    .goto 1448,52.9,21.7,26,0
    .goto 1448,51,20.7,40,0
    .goto 1448,48.8,20.3,37,0
    .goto 1448,47.9,27.2,31,0
    .complete -4084,2 >>Colete |cMC_LOOT_Coração de Ferrárbol|r (Pisoteador de Ferrárbol, Errante de Ferrárbol)
step
    >>|cffffd100{zone:1450=Moonglade}|r
    .goto 1450,44.9,35.6,20
step
    >>|cffffd100Umbero|r
    >>Atravesse o túnel dos Presamatos até {zone:1450=Moonglade}. Umbero lê numa casa em {area:2361=Nighthaven}.
    .goto 1450,44.88,35.6
    .turnin -6844 >>Entregue Umbero, o arquivista - |cMC_FRIENDLY_Umbero|r
    .goto 1450,44.88,35.6
    .accept 6845 >>Aceite Desvendando segredos do passado - |cMC_FRIENDLY_Umbero|r
    .req nivel=54;pre=6844
step
    .se complete,5527
    >>|cffffd100Ravine Saturna|r
    .goto 1450,51.64,44.99
    .turnin -5527 >>Entregue Relicário da Pureza - |cMC_FRIENDLY_Ravine Saturna|r
step << Druid
    >>|cffffd100Instrutor de classe|r
    .goto 1450,52.3,40.51 << Druid
    .trainer >>Treine suas magias de classe << Druid
step
    >>|cffffd100Ravine Saturna|r
    .goto 1450,51.64,44.99
    .turnin -6845 >>Entregue Desvendando segredos do passado - |cMC_FRIENDLY_Ravine Saturna|r
    >>Pedaços de Vinhavil, de Ravine Saturna, pede {area:2577=Dire Maul}. Pule.
step
    >>|cffffd100Umbero|r
    .goto 1450,44.88,35.6
    .turnin -1185 >>Entregue Sob a carapaça de quitina... - |cMC_FRIENDLY_Umbero|r
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,31.3,45.2,20
step
    >>|cffffd100Bruna Covaneve|r
    >>Volte ao túnel dos Presamatos e pegue a saída para {zone:1452=Winterspring}; Bruna Covaneve acampa junto às fontes termais logo do lado de fora.
    .goto 1452,31.2,45.13
    .turnin -980 >>Entregue As novas fontes - |cMC_FRIENDLY_Bruna Covaneve|r
    .goto 1452,31.2,45.13
    .accept 4842 >>Aceite Fontes estranhas - |cMC_FRIENDLY_Bruna Covaneve|r
    .req nivel=51;pre=980
    .goto 1452,31.2,45.13
    .turnin -5086 >>Entregue Horrores tóxicos - |cMC_FRIENDLY_Bruna Covaneve|r
    .goto 1452,31.2,45.13
    .accept 5087 >>Aceite Mensageiros Invernosos - |cMC_FRIENDLY_Bruna Covaneve|r
    .req nivel=52;pre=5086
step
    >>|cffffd100Mensageiros Invernosos|r
    >>Os mensageiros andam pela estrada de {area:1769=Timbermaw Hold} rumo a {area:2244=Winterfall Village} em grupinhos; espere na beira da estrada perto de Bruna Covaneve e mate-os quando passarem. Cada um carrega um caixote.
    .goto 1452,27.9,34.48
    .complete -5087,1 >>Colete |cMC_LOOT_Caixote dos Invernosos|r (Mensageiro Invernoso)
step
    >>|cffffd100Salfa|r
    .goto 1452,27.71,34.48
    .accept 8464 >>Aceite Atividade Invernosa - |cMC_FRIENDLY_Salfa|r
    .req nivel=45
    >>A vila de Atividade Invernosa fica a nordeste de {area:2255=Everlook}, no caminho de volta de {area:2256=Darkwhisper Gorge} neste guia.
step
    .se complete,6031
    .se rep,576,5
    >>|cffffd100Meilosh|r
    >>Com 30 Runatrama nas bolsas: siga a estrada para o norte até {area:1769=Timbermaw Hold}; Meilosh negocia logo depois da entrada.
    .goto 1448,65.69,2.81
    .turnin -6031 >>Entregue Runatrama - |cMC_FRIENDLY_Meilosh|r
step
    .se onquest,8470
    .se rep,576,4
    >>|cffffd100Kernda|r
    .goto 1448,65.41,2.76
    .turnin -8470 >>Entregue Totem ritual de Lenha Morta - |cMC_FRIENDLY_Kernda|r
step
    >>|cffffd100Mandingueira Mau'ari|r
    .goto 1452,61.84,38.3
    .turnin -6606 >>Entregue Um pouquinho de sorte - |cMC_FRIENDLY_Mandingueira Mau'ari|r
    .req pronta=1
    .goto 1452,61.84,38.3
    .accept 969 >>Aceite Que a sorte esteja contigo - |cMC_FRIENDLY_Mandingueira Mau'ari|r
    .req nivel=55
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,59.8,74.3,20
step
    >>|cffffd100{area:2256=Darkwhisper Gorge}|r
    .complete -4842 >>Complete Fontes estranhas
step
    .se onquest,969
    >>|cffffd100Lascas de Friomalho|r
    .goto 1452,58.34,67.38,8,0
    .goto 1452,58.38,66.38,8,0
    .goto 1452,58.66,63.58,8,0
    .goto 1452,58.72,69.29,8,0
    .goto 1452,58.93,66.06,8,0
    .goto 1452,59.04,64.47,8,0
    .goto 1452,59.14,67,8,0
    .goto 1452,59.38,67.61,8,0
    .complete -969,1 >>Colete |cMC_LOOT_Lascas de Friomalho|r (Lascas de Friomalho)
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
    .xp 59.72 >>Alcance o nível 59 |cff9a9a9a(mate Dentilhaço Raivoso até subir)|r
step
    .se onquest,93406
    >>|cffffd100Yetis Cardo de Gelo|r
    .goto 1452,66.7,45,40,0
    .goto 1452,66,42.2,40,0
    .goto 1452,67.7,42,40,0
    .goto 1452,69.7,40.4,40,0
    .goto 1452,71.2,39.5,40,0
    .goto 1452,65,39.9,40,0
    .goto 1452,61.4,31.8,40,0
    .goto 1452,58.3,33.6,40,0
    .collect 258323,4 >>Colete |cMC_LOOT_Correspondência Perdida|r (4)
step
    >>|cffffd100Eu yeti falar uma coisa...|r
    >>Cavalgue para o norte até {area:2255=Everlook}.
    .goto 1452,61.5,38.6
    .complete -5163,1 >>Mate |cMC_ENEMY_Legacki|r
step
    >>|cffffd100{area:2255=Everlook}|r
    .goto 1452,60.88,37.69
    .turnin -5163 >>Entregue Eu yeti falar uma coisa... - |cMC_FRIENDLY_Umi Zombarruga|r
    .goto 1452,61.31,38.87
    .turnin -93406 >>Entregue Unfrozen Deliveries - |cMC_FRIENDLY_Estalajadeira Vizzi|r
step
    .se onquest,969
    >>|cffffd100Mandingueira Mau'ari|r
    .goto 1452,61.84,38.3
    .turnin -969 >>Entregue Que a sorte esteja contigo - |cMC_FRIENDLY_Mandingueira Mau'ari|r
step
    >>|cffffd100{area:2244=Winterfall Village}|r
    .goto 1452,66.5,34.9,40,0
    .goto 1452,67.6,35.9,40,0
    .goto 1452,68.3,34.7,40,0
    .goto 1452,41.6,42.6,40,0
    .goto 1452,40,43.23,40,0
    .goto 1452,32.84,36.95,40,0
    .goto 1452,30.5,36.3,40,0
    .complete -8464,2 >>Mate |cMC_ENEMY_Vigia do Covil dos Invernosos|r
    .goto 1452,65.8,37.6,40,0
    .goto 1452,67.2,39.4,40,0
    .goto 1452,68.3,37.6,39,0
    .complete -8464,3 >>Mate |cMC_ENEMY_Ursino Invernoso|r
    .goto 1452,67.03,36.35,40,0
    .goto 1452,68,37.5,32,0
    .goto 1452,69.5,38.3,15,0
    .goto 1452,67.5,39.8,15,0
    .complete -8464,1 >>Mate |cMC_ENEMY_Xamã Invernoso|r
step
    .goto 1452,63.3,20.7
    .complete -4721,1 >>Mate |cMC_ENEMY_Feruja Berserk|r
step
    >>|cffffd100Bruna Covaneve|r
    >>Volte para oeste pela estrada até {area:2246=Frostfire Hot Springs}.
    .goto 1452,31.2,45.13
    .turnin -4842 >>Entregue Fontes estranhas - |cMC_FRIENDLY_Bruna Covaneve|r
    .goto 1452,31.2,45.13
    .turnin -5087 >>Entregue Mensageiros Invernosos - |cMC_FRIENDLY_Bruna Covaneve|r
step
    .se group
    >>|cffffd100Chefe Supremo Invernoso|r
    .goto 1452,31.2,45.13
    .accept 5121 >>Aceite Chefe Supremo Invernoso - |cMC_FRIENDLY_Bruna Covaneve|r
    .req nivel=52;pre=5087
    .goto 1452,69.6,38.3
    .complete -5121,1 >>Mate |cMC_ENEMY_Chefe Supremo Invernoso|r
    .goto 1452,69.56,38.31
    .collect 12842,1 >>Colete |cMC_LOOT_Registro Escrito Grosseiramente|r (1)
    .accept 5123 >>Aceite A peça final
    .req nivel=52;pre=5087;item=12842
    .goto 1452,31.2,45.13
    .turnin -5121 >>Entregue Chefe Supremo Invernoso - |cMC_FRIENDLY_Bruna Covaneve|r
    .goto 1452,31.2,45.13
    .turnin -5123 >>Entregue A peça final - |cMC_FRIENDLY_Bruna Covaneve|r
    .goto 1452,31.2,45.13
    .accept 5128 >>Aceite Palavras do Chefe Supremo - |cMC_FRIENDLY_Bruna Covaneve|r
    .req nivel=52;pre=5123
step
    >>|cffffd100Salfa|r
    >>Ao norte de Donova, na saída do túnel para {zone:1452=Winterspring}.
    .goto 1452,27.71,34.48
    .turnin -8464 >>Entregue Atividade Invernosa - |cMC_FRIENDLY_Salfa|r
step
    >>|cffffd100Contas para Salfa|r
    >>Salfa só aceita as contas depois que Atividade Invernosa for entregue: qualquer furbolg Invernoso pode carregá-las, e os acampamentos logo ao sul de Salfa são os mais próximos.
    .goto 1452,31.4,36.3,40,0
    .goto 1452,32.8,37.3,40,0
    .goto 1452,34.7,37,40,0
    .goto 1452,39.6,43.5,40,0
    .goto 1452,41.1,42.9,40,0
    .goto 1452,42.2,44.4,40,0
    .goto 1452,27.9,34.5,40,0
    .goto 1452,65.5,37.8,40,0
    .collect 21383,5 >>Colete |cMC_LOOT_Contas Espirituais de Invernoso|r (5)
step
    .se has,21383,5
    >>|cffffd100Salfa|r
    .goto 1452,27.71,34.48
    .turnin -8469 >>Entregue Contas para Salfa - |cMC_FRIENDLY_Salfa|r
step
    >>|cffffd100Trull Ruinazar|r
    .goto 1448,34.68,52.76
    .turnin -4721 >>Entregue Guardiões selvagens - |cMC_FRIENDLY_Trull Ruinazar|r
step
    .se onquest,4882
    >>|cffffd100Trull Ruinazar|r
    .goto 1448,34.68,52.76
    .turnin -4882 >>Entregue Segredos guardados - |cMC_FRIENDLY_Trull Ruinazar|r
step
    .se onquest,5385
    >>|cffffd100Jessir Lunarco|r
    .goto 1448,51.28,82.06
    .turnin -5385 >>Entregue Os Restos Mortais de Trey Forjaleve - |cMC_FRIENDLY_Jessir Lunarco|r
step
    .se onquest,5128
    >>|cffffd100Kelek Guardacéus|r
    .goto 1448,51.07,81.81
    .turnin -5128 >>Entregue Palavras do Chefe Supremo - |cMC_FRIENDLY_Kelek Guardacéus|r
step
    >>|cffffd100Eridan Brisazul|r
    .goto 1448,51.29,81.6
    .turnin -4084 >>Entregue Coração de prata - |cMC_FRIENDLY_Eridan Brisazul|r
]===])
