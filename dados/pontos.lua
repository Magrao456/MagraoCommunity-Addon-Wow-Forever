-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Código do addon: todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Pontos do mapa: curandeiros, portos, masmorras e pedras de encontro.

local _, M = ...
M.MapPOI = {
	dungeons = {
		[1413] = {
			{
				instanceMap = 43,
				kind = "dungeon",
				maxLevel = 24,
				minLevel = 15,
				name = "Wailing Caverns",
				x = 0.46,
				y = 0.364,
			},
			{
				instanceMap = 47,
				kind = "dungeon",
				maxLevel = 38,
				minLevel = 29,
				name = "Razorfen Kraul",
				x = 0.429,
				y = 0.902,
			},
			{
				instanceMap = 129,
				kind = "dungeon",
				maxLevel = 46,
				minLevel = 37,
				name = "Razorfen Downs",
				x = 0.49,
				y = 0.939,
			},
		},
		[1416] = {
			{
				foreverOnly = true,
				instance = 2959,
				kind = "dungeon",
				lfg = 3271,
				maxLevel = 35,
				minLevel = 28,
				name = "City of Dalaran",
				x = 0.08509,
				y = 0.59261,
			},
		},
		[1418] = {
			{
				instanceMap = 70,
				kind = "dungeon",
				maxLevel = 51,
				minLevel = 41,
				name = "Uldaman",
				x = 0.446,
				y = 0.121,
			},
		},
		[1420] = {
			{
				foreverOnly = true,
				instance = 2999,
				kind = "dungeon",
				lfg = 3272,
				maxLevel = 22,
				minLevel = 15,
				name = "Ruins of Lordaeron",
				x = 0.6336,
				y = 0.6738,
			},
			{
				instanceMap = 189,
				kind = "dungeon",
				maxLevel = 46,
				minLevel = 30,
				name = "Scarlet Monastery",
				x = 0.826,
				y = 0.338,
			},
		},
		[1421] = {
			{
				instanceMap = 33,
				kind = "dungeon",
				maxLevel = 30,
				minLevel = 20,
				name = "Shadowfang Keep",
				x = 0.448,
				y = 0.678,
			},
			{
				foreverOnly = true,
				instance = 2959,
				kind = "dungeon",
				lfg = 3271,
				maxLevel = 35,
				minLevel = 28,
				name = "City of Dalaran",
				x = 0.69176,
				y = 0.45531,
			},
		},
		[1422] = {
			{
				instanceMap = 289,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 58,
				name = "Scholomance",
				x = 0.697,
				y = 0.732,
			},
		},
		[1423] = {
			{
				instanceMap = 329,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 58,
				name = "Stratholme",
				x = 0.313,
				y = 0.157,
			},
			{
				instanceMap = 329,
				instanceMapLevel = 2,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 58,
				name = "Stratholme",
				x = 0.479,
				y = 0.239,
			},
			{
				entrance = "raid",
				instanceMap = 533,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 60,
				name = "Naxxramas",
				x = 0.399,
				y = 0.259,
			},
		},
		[1426] = {
			{
				instanceMap = 90,
				kind = "dungeon",
				maxLevel = 38,
				minLevel = 29,
				name = "Gnomeregan",
				x = 0.243,
				y = 0.398,
			},
		},
		[1427] = {
			{
				contains = {
					"Blackrock Depths",
					"Lower Blackrock Spire",
					"Upper Blackrock Spire",
					"Molten Core",
					"Blackwing Lair",
				},
				entrance = "both",
				instanceMap = {
					230,
					229,
					409,
					469,
				},
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 52,
				name = "Blackrock Mountain",
				x = 0.348,
				y = 0.853,
			},
		},
		[1428] = {
			{
				contains = {
					"Blackrock Depths",
					"Lower Blackrock Spire",
					"Upper Blackrock Spire",
					"Molten Core",
					"Blackwing Lair",
				},
				entrance = "both",
				instanceMap = {
					230,
					229,
					409,
					469,
				},
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 52,
				name = "Blackrock Mountain",
				x = 0.294,
				y = 0.383,
			},
		},
		[1434] = {
			{
				foreverOnly = true,
				instance = 2970,
				instanceMap = 900000,
				kind = "dungeon",
				maxLevel = 42,
				minLevel = 35,
				name = "The Drowned City",
				x = 0.21317,
				y = 0.27817,
			},
			{
				entrance = "raid",
				instanceMap = 309,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 60,
				name = "Zul'Gurub",
				x = 0.539,
				y = 0.176,
			},
		},
		[1435] = {
			{
				instanceMap = 109,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 50,
				name = "Temple of Atal'Hakkar",
				x = 0.699,
				y = 0.536,
			},
		},
		[1436] = {
			{
				instanceMap = 36,
				kind = "dungeon",
				lfg = 5,
				maxLevel = 26,
				minLevel = 17,
				name = "The Deadmines",
				x = 0.425,
				y = 0.717,
			},
		},
		[1437] = {
			{
				foreverOnly = true,
				instance = 2998,
				kind = "dungeon",
				lfg = 3274,
				maxLevel = 33,
				minLevel = 26,
				name = "Excavation Site: Wetlands",
				x = 0.47705,
				y = 0.56244,
			},
		},
		[1440] = {
			{
				instanceMap = 48,
				kind = "dungeon",
				lfg = 9,
				maxLevel = 32,
				minLevel = 24,
				name = "Blackfathom Deeps",
				x = 0.145,
				y = 0.142,
			},
		},
		[1443] = {
			{
				instanceMap = 349,
				kind = "dungeon",
				maxLevel = 55,
				minLevel = 46,
				name = "Maraudon",
				x = 0.291,
				y = 0.625,
			},
		},
		[1444] = {
			{
				activity = 815,
				instanceMap = 429,
				instanceMapLevel = 2,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 56,
				name = "Dire Maul (North)",
				x = 0.625,
				y = 0.249,
			},
			{
				activity = 814,
				instanceMap = 429,
				instanceMapLevel = 3,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 56,
				name = "Dire Maul (West)",
				x = 0.603,
				y = 0.302,
			},
			{
				activity = 813,
				instanceMap = 429,
				instanceMapLevel = 6,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 54,
				name = "Dire Maul (East)",
				x = 0.648,
				y = 0.302,
			},
		},
		[1445] = {
			{
				foreverOnly = true,
				instance = 2994,
				instanceMap = 900000,
				kind = "dungeon",
				maxLevel = 55,
				minLevel = 48,
				name = "Alcaz Prison",
				x = 0.75,
				y = 0.147,
			},
			{
				entrance = "raid",
				instanceMap = 249,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 60,
				name = "Onyxia's Lair",
				x = 0.526,
				y = 0.768,
			},
		},
		[1446] = {
			{
				instanceMap = 209,
				kind = "dungeon",
				maxLevel = 54,
				minLevel = 44,
				name = "Zul'Farrak",
				x = 0.387,
				y = 0.2,
			},
		},
		[1447] = {
			{
				foreverOnly = true,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 55,
				name = "Blackmaw Hold",
				x = 0.386,
				y = 0.332,
			},
		},
		[1449] = {
			{
				foreverOnly = true,
				instance = 3001,
				instanceMap = 900010,
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 58,
				name = "Shaper's Terrace",
				x = 0.481,
				y = 0.061,
			},
		},
		[1451] = {
			{
				contains = {
					"Ruins of Ahn'Qiraj",
					"Temple of Ahn'Qiraj",
				},
				entrance = "raid",
				instanceMap = {
					509,
					531,
				},
				kind = "dungeon",
				maxLevel = 60,
				minLevel = 60,
				name = "Ahn'Qiraj",
				x = 0.286,
				y = 0.924,
			},
		},
		[1453] = {
			{
				instanceMap = 34,
				kind = "dungeon",
				lfg = 11,
				maxLevel = 32,
				minLevel = 24,
				name = "The Stockade",
				x = 0.524,
				y = 0.7,
			},
		},
		[1454] = {
			{
				instanceMap = 389,
				kind = "dungeon",
				lfg = 3,
				maxLevel = 18,
				minLevel = 13,
				name = "Ragefire Chasm",
				x = 0.526,
				y = 0.49,
			},
		},
		[1455] = {
			{
				foreverOnly = true,
				instance = 3065,
				kind = "dungeon",
				maxLevel = 20,
				minLevel = 13,
				name = "Hall of the Thanes",
				x = 0.27864,
				y = 0.47695,
			},
			{
				entrance = "path",
				foreverOnly = true,
				instance = 3065,
				kind = "dungeon",
				maxLevel = 20,
				minLevel = 13,
				name = "Hall of the Thanes",
				x = 0.43965,
				y = 0.51762,
			},
		},
		[1458] = {
			{
				foreverOnly = true,
				instance = 2999,
				kind = "dungeon",
				lfg = 3272,
				maxLevel = 22,
				minLevel = 15,
				name = "Ruins of Lordaeron",
				x = 0.722,
				y = 0.1147,
			},
		},
		[2548] = {
			{
				foreverOnly = true,
				instance = 3039,
				instanceMap = 900000,
				kind = "dungeon",
				maxLevel = 47,
				minLevel = 40,
				name = "Krol'dok Stronghold",
				x = 0.375,
				y = 0.375,
			},
		},
	},
	piers = {
		[1411] = {
			{
				faction = "Horde",
				name = "Orgrimmar",
				routes = {
					{
						dest = "Undercity",
						mapID = 1420,
					},
				},
				transport = "zeppelin",
				x = 0.509,
				y = 0.139,
			},
			{
				faction = "Horde",
				name = "Orgrimmar",
				routes = {
					{
						dest = "Grom'gol Base Camp",
						mapID = 1434,
					},
				},
				transport = "zeppelin",
				x = 0.506,
				y = 0.126,
			},
		},
		[1413] = {
			{
				faction = "Neutral",
				name = "Ratchet",
				routes = {
					{
						dest = "Booty Bay",
						mapID = 1434,
					},
				},
				x = 0.6367,
				y = 0.3843,
			},
		},
		[1420] = {
			{
				faction = "Horde",
				iconStyle = "undead",
				name = "Undercity",
				routes = {
					{
						dest = "Orgrimmar",
						mapID = 1411,
					},
				},
				transport = "zeppelin",
				x = 0.607,
				y = 0.588,
			},
			{
				faction = "Horde",
				iconStyle = "undead",
				name = "Undercity",
				routes = {
					{
						dest = "Grom'gol Base Camp",
						mapID = 1434,
					},
				},
				transport = "zeppelin",
				x = 0.619,
				y = 0.591,
			},
		},
		[1424] = {
			{
				faction = "Alliance",
				foreverOnly = true,
				name = "Southshore",
				routes = {
					{
						dest = "Auberdine",
						mapID = 1439,
					},
				},
				x = 0.5057,
				y = 0.6967,
			},
		},
		[1434] = {
			{
				faction = "Horde",
				name = "Grom'gol Base Camp",
				routes = {
					{
						dest = "Orgrimmar",
						mapID = 1411,
					},
				},
				transport = "zeppelin",
				x = 0.314,
				y = 0.302,
			},
			{
				faction = "Horde",
				name = "Grom'gol Base Camp",
				routes = {
					{
						dest = "Undercity",
						mapID = 1420,
					},
				},
				transport = "zeppelin",
				x = 0.316,
				y = 0.291,
			},
			{
				faction = "Neutral",
				name = "Booty Bay",
				routes = {
					{
						dest = "Ratchet",
						mapID = 1413,
					},
				},
				x = 0.2586,
				y = 0.7299,
			},
		},
		[1437] = {
			{
				faction = "Alliance",
				name = "Menethil Harbor",
				routes = {
					{
						dest = "Southshore",
						foreverOnly = true,
						mapID = 1424,
					},
					{
						dest = "Auberdine",
						mapID = 1439,
					},
				},
				x = 0.0464,
				y = 0.5717,
			},
			{
				faction = "Alliance",
				name = "Menethil Harbor",
				routes = {
					{
						dest = "Theramore Isle",
						mapID = 1445,
					},
				},
				x = 0.0508,
				y = 0.6341,
			},
		},
		[1438] = {
			{
				faction = "Alliance",
				name = "Rut'theran Village",
				routes = {
					{
						dest = "Auberdine",
						mapID = 1439,
					},
				},
				x = 0.5486,
				y = 0.9677,
			},
		},
		[1439] = {
			{
				faction = "Alliance",
				name = "Auberdine",
				routes = {
					{
						dest = "Menethil Harbor",
						mapID = 1437,
					},
					{
						dest = "Southshore",
						foreverOnly = true,
						mapID = 1424,
					},
				},
				x = 0.3242,
				y = 0.4377,
			},
			{
				faction = "Alliance",
				foreverOnly = true,
				name = "Auberdine",
				routes = {
					{
						dest = "Stormwind Harbor",
						mapID = 1453,
					},
				},
				x = 0.3074,
				y = 0.4103,
			},
			{
				faction = "Alliance",
				name = "Auberdine",
				routes = {
					{
						dest = "Rut'theran Village",
						mapID = 1438,
					},
				},
				x = 0.3319,
				y = 0.4013,
			},
		},
		[1444] = {
			{
				faction = "Alliance",
				name = "The Forgotten Coast",
				routes = {
					{
						dest = "Feathermoon Stronghold",
						mapID = 1444,
					},
				},
				x = 0.433,
				y = 0.428,
			},
			{
				faction = "Alliance",
				name = "Feathermoon Stronghold",
				routes = {
					{
						dest = "The Forgotten Coast",
						mapID = 1444,
					},
				},
				x = 0.31,
				y = 0.398,
			},
		},
		[1445] = {
			{
				faction = "Alliance",
				name = "Theramore Isle",
				routes = {
					{
						dest = "Menethil Harbor",
						mapID = 1437,
					},
				},
				x = 0.7151,
				y = 0.5634,
			},
		},
		[1446] = {
			{
				faction = "Neutral",
				foreverOnly = true,
				name = "Tanaris",
				nameMapID = 1446,
				routes = {
					{
						mapID = 2548,
					},
				},
				x = 0.6813,
				y = 0.2254,
			},
		},
		[1453] = {
			{
				faction = "Alliance",
				foreverOnly = true,
				name = "Stormwind Harbor",
				routes = {
					{
						dest = "Auberdine",
						mapID = 1439,
					},
				},
				x = 0.2253,
				y = 0.562,
			},
			{
				forever = {
					0.6901,
					0.3071,
				},
				foreverTrack = {
					0.7206,
					0.2815,
				},
				name = "Dwarven District",
				platform = 1,
				routes = {
					{
						dest = "Tinker Town",
						mapID = 1455,
					},
				},
				track = {
					0.7206,
					0.2815,
				},
				transport = "tram",
				x = 0.6901,
				y = 0.3071,
			},
		},
		[1455] = {
			{
				name = "Tinker Town",
				platform = 2,
				routes = {
					{
						dest = "Dwarven District",
						mapID = 1453,
					},
				},
				track = {
					0.845,
					0.532,
				},
				transport = "tram",
				x = 0.76676,
				y = 0.51133,
			},
		},
		[2548] = {
			{
				faction = "Neutral",
				foreverOnly = true,
				name = "Riverglades",
				nameMapID = 2548,
				routes = {
					{
						mapID = 1446,
					},
				},
				x = 0.8024,
				y = 0.5408,
			},
		},
	},
	spirit = {
		[1411] = {
			{
				kind = "spirithealer",
				x = 0.442,
				y = 0.694,
			},
			{
				kind = "spirithealer",
				x = 0.47,
				y = 0.175,
			},
			{
				kind = "spirithealer",
				x = 0.535,
				y = 0.445,
			},
			{
				kind = "spirithealer",
				x = 0.575,
				y = 0.732,
			},
		},
		[1412] = {
			{
				kind = "spirithealer",
				x = 0.426,
				y = 0.78,
			},
			{
				kind = "spirithealer",
				x = 0.458,
				y = 0.595,
			},
		},
		[1413] = {
			{
				kind = "spirithealer",
				x = 0.452,
				y = 0.61,
			},
			{
				kind = "spirithealer",
				x = 0.507,
				y = 0.325,
			},
			{
				kind = "spirithealer",
				x = 0.602,
				y = 0.398,
			},
		},
		[1416] = {
			{
				kind = "spirithealer",
				x = 0.429,
				y = 0.38,
			},
		},
		[1417] = {
			{
				kind = "spirithealer",
				x = 0.487,
				y = 0.555,
			},
		},
		[1418] = {
			{
				kind = "spirithealer",
				x = 0.082,
				y = 0.555,
			},
			{
				kind = "spirithealer",
				x = 0.569,
				y = 0.245,
			},
		},
		[1419] = {
			{
				kind = "spirithealer",
				x = 0.51,
				y = 0.122,
			},
		},
		[1420] = {
			{
				kind = "spirithealer",
				x = 0.176,
				y = 0.676,
			},
			{
				kind = "spirithealer",
				x = 0.312,
				y = 0.648,
			},
			{
				kind = "spirithealer",
				x = 0.562,
				y = 0.494,
			},
			{
				kind = "spirithealer",
				x = 0.79,
				y = 0.408,
			},
			{
				kind = "spirithealer",
				x = 0.82,
				y = 0.695,
			},
		},
		[1421] = {
			{
				kind = "spirithealer",
				x = 0.442,
				y = 0.415,
			},
		},
		[1422] = {
			{
				kind = "spirithealer",
				x = 0.455,
				y = 0.855,
			},
			{
				kind = "spirithealer",
				x = 0.655,
				y = 0.746,
			},
		},
		[1423] = {
			{
				kind = "spirithealer",
				x = 0.382,
				y = 0.705,
			},
			{
				kind = "spirithealer",
				x = 0.472,
				y = 0.444,
			},
			{
				kind = "spirithealer",
				x = 0.704,
				y = 0.544,
			},
			{
				kind = "spirithealer",
				x = 0.8,
				y = 0.645,
			},
		},
		[1424] = {
			{
				kind = "spirithealer",
				x = 0.516,
				y = 0.525,
			},
			{
				kind = "spirithealer",
				x = 0.635,
				y = 0.195,
			},
		},
		[1425] = {
			{
				kind = "spirithealer",
				x = 0.168,
				y = 0.446,
			},
			{
				kind = "spirithealer",
				x = 0.605,
				y = 0.386,
			},
			{
				kind = "spirithealer",
				x = 0.62,
				y = 0.268,
			},
			{
				kind = "spirithealer",
				x = 0.726,
				y = 0.68,
			},
		},
		[1426] = {
			{
				kind = "spirithealer",
				x = 0.295,
				y = 0.698,
			},
			{
				kind = "spirithealer",
				x = 0.47,
				y = 0.55,
			},
			{
				kind = "spirithealer",
				x = 0.542,
				y = 0.39,
			},
		},
		[1427] = {
			{
				kind = "spirithealer",
				x = 0.355,
				y = 0.226,
			},
		},
		[1428] = {
			{
				kind = "spirithealer",
				x = 0.632,
				y = 0.235,
			},
		},
		[1429] = {
			{
				kind = "spirithealer",
				x = 0.395,
				y = 0.605,
			},
			{
				kind = "spirithealer",
				x = 0.495,
				y = 0.433,
			},
			{
				kind = "spirithealer",
				x = 0.835,
				y = 0.695,
			},
		},
		[1430] = {
			{
				kind = "spirithealer",
				x = 0.4,
				y = 0.753,
			},
		},
		[1431] = {
			{
				kind = "spirithealer",
				x = 0.2,
				y = 0.494,
			},
			{
				kind = "spirithealer",
				x = 0.448,
				y = 0.672,
			},
			{
				kind = "spirithealer",
				x = 0.478,
				y = 0.456,
			},
			{
				kind = "spirithealer",
				x = 0.75,
				y = 0.59,
			},
		},
		[1432] = {
			{
				kind = "spirithealer",
				x = 0.325,
				y = 0.467,
			},
		},
		[1433] = {
			{
				kind = "spirithealer",
				x = 0.158,
				y = 0.565,
			},
			{
				kind = "spirithealer",
				x = 0.208,
				y = 0.565,
			},
		},
		[1434] = {
			{
				kind = "spirithealer",
				x = 0.3,
				y = 0.73,
			},
			{
				kind = "spirithealer",
				x = 0.384,
				y = 0.088,
			},
		},
		[1435] = {
			{
				kind = "spirithealer",
				x = 0.502,
				y = 0.622,
			},
		},
		[1436] = {
			{
				kind = "spirithealer",
				x = 0.516,
				y = 0.496,
			},
		},
		[1437] = {
			{
				kind = "spirithealer",
				x = 0.115,
				y = 0.434,
			},
			{
				kind = "spirithealer",
				x = 0.495,
				y = 0.415,
			},
		},
		[1438] = {
			{
				kind = "spirithealer",
				x = 0.562,
				y = 0.632,
			},
			{
				kind = "spirithealer",
				x = 0.587,
				y = 0.425,
			},
		},
		[1439] = {
			{
				kind = "spirithealer",
				x = 0.418,
				y = 0.365,
			},
			{
				kind = "spirithealer",
				x = 0.435,
				y = 0.923,
			},
		},
		[1440] = {
			{
				kind = "spirithealer",
				x = 0.178,
				y = 0.11,
			},
			{
				kind = "spirithealer",
				x = 0.222,
				y = 0.282,
			},
			{
				kind = "spirithealer",
				x = 0.402,
				y = 0.53,
			},
			{
				kind = "spirithealer",
				x = 0.515,
				y = 0.632,
			},
			{
				kind = "spirithealer",
				x = 0.806,
				y = 0.58,
			},
			{
				kind = "spirithealer",
				x = 0.842,
				y = 0.568,
			},
			{
				kind = "spirithealer",
				x = 0.932,
				y = 0.422,
			},
		},
		[1441] = {
			{
				kind = "spirithealer",
				x = 0.305,
				y = 0.235,
			},
			{
				kind = "spirithealer",
				x = 0.691,
				y = 0.535,
			},
		},
		[1442] = {
			{
				kind = "spirithealer",
				x = 0.575,
				y = 0.62,
			},
		},
		[1443] = {
			{
				kind = "spirithealer",
				x = 0.502,
				y = 0.628,
			},
		},
		[1444] = {
			{
				kind = "spirithealer",
				x = 0.315,
				y = 0.48,
			},
			{
				kind = "spirithealer",
				x = 0.44,
				y = 0.074,
			},
			{
				kind = "spirithealer",
				x = 0.504,
				y = 0.134,
			},
			{
				kind = "spirithealer",
				x = 0.548,
				y = 0.476,
			},
			{
				kind = "spirithealer",
				x = 0.73,
				y = 0.448,
			},
		},
		[1445] = {
			{
				kind = "spirithealer",
				x = 0.396,
				y = 0.308,
			},
			{
				kind = "spirithealer",
				x = 0.635,
				y = 0.43,
			},
		},
		[1446] = {
			{
				kind = "spirithealer",
				x = 0.54,
				y = 0.286,
			},
		},
		[1447] = {
			{
				kind = "spirithealer",
				x = 0.145,
				y = 0.785,
			},
			{
				kind = "spirithealer",
				x = 0.542,
				y = 0.714,
			},
			{
				kind = "spirithealer",
				x = 0.704,
				y = 0.156,
			},
		},
		[1448] = {
			{
				kind = "spirithealer",
				x = 0.495,
				y = 0.306,
			},
			{
				kind = "spirithealer",
				x = 0.562,
				y = 0.866,
			},
		},
		[1449] = {
			{
				kind = "spirithealer",
				x = 0.8,
				y = 0.498,
			},
		},
		[1450] = {
			{
				kind = "spirithealer",
				x = 0.62,
				y = 0.695,
			},
		},
		[1451] = {
			{
				kind = "spirithealer",
				x = 0.28,
				y = 0.875,
			},
			{
				kind = "spirithealer",
				x = 0.47,
				y = 0.385,
			},
			{
				kind = "spirithealer",
				x = 0.806,
				y = 0.198,
			},
		},
		[1452] = {
			{
				kind = "spirithealer",
				x = 0.612,
				y = 0.348,
			},
		},
		[1456] = {
			{
				kind = "spirithealer",
				x = 0.565,
				y = 0.179,
			},
		},
		[1457] = {
			{
				kind = "spirithealer",
				x = 0.772,
				y = 0.267,
			},
		},
		[1458] = {
			{
				kind = "spirithealer",
				x = 0.676,
				y = 0.139,
			},
		},
		[2482] = {
			{
				kind = "spirithealer",
				x = 0.095,
				y = 0.47,
			},
			{
				kind = "spirithealer",
				x = 0.812,
				y = 0.405,
			},
			{
				kind = "spirithealer",
				x = 0.856,
				y = 0.688,
			},
		},
		[2521] = {
			{
				kind = "spirithealer",
				x = 0.402,
				y = 0.638,
			},
			{
				kind = "spirithealer",
				x = 0.41,
				y = 0.224,
			},
			{
				kind = "spirithealer",
				x = 0.55,
				y = 0.682,
			},
			{
				kind = "spirithealer",
				x = 0.554,
				y = 0.45,
			},
			{
				kind = "spirithealer",
				x = 0.686,
				y = 0.502,
			},
		},
		[2548] = {
			{
				kind = "spirithealer",
				x = 0.608,
				y = 0.456,
			},
			{
				kind = "spirithealer",
				x = 0.62,
				y = 0.835,
			},
			{
				kind = "spirithealer",
				x = 0.759,
				y = 0.545,
			},
		},
	},
	stones = {
		[1434] = {
			{
				foreverOnly = true,
				instance = 2970,
				kind = "meetingstone",
				name = "The Drowned City",
				x = 0.21756,
				y = 0.27748,
			},
		},
		[1437] = {
			{
				foreverOnly = true,
				instance = 2998,
				kind = "meetingstone",
				lfg = 3274,
				name = "Excavation Site: Wetlands",
				x = 0.53788,
				y = 0.65724,
			},
		},
	},
}
