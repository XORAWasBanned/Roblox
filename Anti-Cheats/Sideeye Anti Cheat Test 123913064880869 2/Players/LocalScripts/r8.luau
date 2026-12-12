-- Path: Players.lIllIllIIllIllIlIII.PlayerGui.SideeyeReport.r8
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("TweenService")
local v3 = game:GetService("UserInputService")
local v_u_4 = game:GetService("TextChatService")
local v_u_5 = game:GetService("Workspace")
local v_u_6 = script.Parent
local v_u_7 = v_u_6:WaitForChild("Request")
local v8 = v_u_6:WaitForChild("Signal")
local v_u_9 = v1.LocalPlayer
local v_u_10 = {
	["Dim"] = Color3.fromRGB(6, 7, 10),
	["Card"] = Color3.fromRGB(20, 22, 28),
	["CardTop"] = Color3.fromRGB(26, 28, 36),
	["Surface"] = Color3.fromRGB(14, 15, 20),
	["Border"] = Color3.fromRGB(44, 47, 58),
	["Text"] = Color3.fromRGB(236, 238, 244),
	["Muted"] = Color3.fromRGB(150, 156, 172),
	["Subtle"] = Color3.fromRGB(104, 110, 126),
	["Accent"] = Color3.fromRGB(99, 102, 241),
	["Accent2"] = Color3.fromRGB(139, 92, 246),
	["Danger"] = Color3.fromRGB(242, 85, 90),
	["Success"] = Color3.fromRGB(46, 204, 138),
	["Warning"] = Color3.fromRGB(245, 166, 35)
}
local v_u_11 = {
	["Medium"] = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium),
	["Semi"] = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold),
	["Bold"] = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold)
}
local v_u_12 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v_u_13 = TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local v_u_14 = {
	["EN"] = {
		["title"] = "Report a player",
		["sub"] = "Your report goes to this game\'s staff team.",
		["who"] = "WHO IS IT ABOUT?",
		["none"] = "Not about a specific player",
		["what"] = "WHAT HAPPENED?",
		["details"] = "DETAILS (OPTIONAL)",
		["detailsPh"] = "Describe what happened. Do not share personal information.",
		["noText"] = "Your account\'s chat settings don\'t allow typed messages. Choosing a category is enough.",
		["cancel"] = "Cancel",
		["send"] = "Send report",
		["sending"] = "Sending\226\128\166",
		["pick"] = "Pick what happened first.",
		["wait"] = "You can send another report in %ds.",
		["loading"] = "Loading\226\128\166",
		["failed"] = "Could not reach the server. Try again.",
		["falseNote"] = "Abusing reports can lead to moderation.",
		["reviewed"] = "A staff member reviewed your report. Thank you!",
		["search"] = "Search players",
		["cat.Exploiting"] = "Cheating / exploits",
		["cat.Harassment"] = "Bullying or harassment",
		["cat.Language"] = "Inappropriate language",
		["cat.Scamming"] = "Scamming",
		["cat.Griefing"] = "Griefing / trolling",
		["cat.Other"] = "Something else"
	},
	["TR"] = {
		["title"] = "Oyuncu raporla",
		["sub"] = "Raporun bu oyunun yetkili ekibine iletilir.",
		["who"] = "K\196\176M\196\176N HAKKINDA?",
		["none"] = "Belirli bir oyuncu de\196\159il",
		["what"] = "NE OLDU?",
		["details"] = "AYRINTILAR (\196\176STE\196\158E BA\196\158LI)",
		["detailsPh"] = "Ne oldu\196\159unu anlat. Ki\197\159isel bilgi payla\197\159ma.",
		["noText"] = "Hesab\196\177n\196\177n sohbet ayarlar\196\177 yaz\196\177l\196\177 mesaja izin vermiyor. Kategori se\195\167men yeterli.",
		["cancel"] = "Vazge\195\167",
		["send"] = "Raporu g\195\182nder",
		["sending"] = "G\195\182nderiliyor\226\128\166",
		["pick"] = "\195\150nce ne oldu\196\159unu se\195\167.",
		["wait"] = "%d sn sonra yeni rapor g\195\182nderebilirsin.",
		["loading"] = "Y\195\188kleniyor\226\128\166",
		["failed"] = "Sunucuya ula\197\159\196\177lamad\196\177. Tekrar dene.",
		["falseNote"] = "Raporlar\196\177 k\195\182t\195\188ye kullanmak yapt\196\177r\196\177ma yol a\195\167abilir.",
		["reviewed"] = "Bir yetkili raporunu inceledi. Te\197\159ekk\195\188rler!",
		["search"] = "Oyuncu ara",
		["cat.Exploiting"] = "Hile / exploit",
		["cat.Harassment"] = "Zorbal\196\177k veya taciz",
		["cat.Language"] = "Uygunsuz dil",
		["cat.Scamming"] = "Doland\196\177r\196\177c\196\177l\196\177k",
		["cat.Griefing"] = "Troll / oyunu bozma",
		["cat.Other"] = "Ba\197\159ka bir \197\159ey"
	},
	["ES"] = {
		["title"] = "Reportar a un jugador",
		["sub"] = "Tu reporte llega al equipo de este juego.",
		["who"] = "\194\191SOBRE QUI\195\137N?",
		["none"] = "No es sobre un jugador concreto",
		["what"] = "\194\191QU\195\137 PAS\195\147?",
		["details"] = "DETALLES (OPCIONAL)",
		["detailsPh"] = "Cuenta lo que pas\195\179. No compartas informaci\195\179n personal.",
		["noText"] = "La configuraci\195\179n de chat de tu cuenta no permite mensajes escritos. Basta con elegir una categor\195\173a.",
		["cancel"] = "Cancelar",
		["send"] = "Enviar reporte",
		["sending"] = "Enviando\226\128\166",
		["pick"] = "Primero elige qu\195\169 pas\195\179.",
		["wait"] = "Podr\195\161s enviar otro reporte en %ds.",
		["loading"] = "Cargando\226\128\166",
		["failed"] = "No se pudo conectar con el servidor. Int\195\169ntalo de nuevo.",
		["falseNote"] = "Abusar de los reportes puede tener sanciones.",
		["reviewed"] = "Un miembro del equipo revis\195\179 tu reporte. \194\161Gracias!",
		["search"] = "Buscar jugadores",
		["cat.Exploiting"] = "Trampas / exploits",
		["cat.Harassment"] = "Acoso o intimidaci\195\179n",
		["cat.Language"] = "Lenguaje inapropiado",
		["cat.Scamming"] = "Estafa",
		["cat.Griefing"] = "Troleo / arruinar el juego",
		["cat.Other"] = "Otra cosa",
		["msg.sent"] = "\194\161Gracias! Tu reporte se envi\195\179 al equipo.",
		["msg.category"] = "Elige una categor\195\173a.",
		["msg.cooldown"] = "Espera %ds antes de enviar otro reporte.",
		["msg.hourly"] = "Enviaste demasiados reportes en esta hora.",
		["msg.gone"] = "Ese jugador ya no est\195\161 en este servidor.",
		["msg.self"] = "No puedes reportarte a ti mismo.",
		["msg.noTyping"] = "Tu cuenta no permite mensajes escritos. Elige una categor\195\173a.",
		["msg.filter"] = "El filtro de texto no est\195\161 disponible ahora. Int\195\169ntalo en un momento.",
		["msg.save"] = "No se pudo guardar tu reporte. Int\195\169ntalo de nuevo."
	},
	["PT"] = {
		["title"] = "Denunciar um jogador",
		["sub"] = "Sua den\195\186ncia vai para a equipe deste jogo.",
		["who"] = "SOBRE QUEM?",
		["none"] = "N\195\163o \195\169 sobre um jogador espec\195\173fico",
		["what"] = "O QUE ACONTECEU?",
		["details"] = "DETALHES (OPCIONAL)",
		["detailsPh"] = "Conte o que aconteceu. N\195\163o compartilhe informa\195\167\195\181es pessoais.",
		["noText"] = "As configura\195\167\195\181es de chat da sua conta n\195\163o permitem mensagens escritas. Escolher uma categoria j\195\161 basta.",
		["cancel"] = "Cancelar",
		["send"] = "Enviar den\195\186ncia",
		["sending"] = "Enviando\226\128\166",
		["pick"] = "Primeiro escolha o que aconteceu.",
		["wait"] = "Voc\195\170 pode enviar outra den\195\186ncia em %ds.",
		["loading"] = "Carregando\226\128\166",
		["failed"] = "N\195\163o foi poss\195\173vel falar com o servidor. Tente de novo.",
		["falseNote"] = "Abusar das den\195\186ncias pode gerar puni\195\167\195\163o.",
		["reviewed"] = "Um membro da equipe analisou sua den\195\186ncia. Obrigado!",
		["search"] = "Procurar jogadores",
		["cat.Exploiting"] = "Trapa\195\167a / exploits",
		["cat.Harassment"] = "Bullying ou ass\195\169dio",
		["cat.Language"] = "Linguagem inadequada",
		["cat.Scamming"] = "Golpe",
		["cat.Griefing"] = "Trollagem / estragar o jogo",
		["cat.Other"] = "Outra coisa",
		["msg.sent"] = "Obrigado! Sua den\195\186ncia foi enviada para a equipe.",
		["msg.category"] = "Escolha uma categoria.",
		["msg.cooldown"] = "Espere %ds antes de enviar outra den\195\186ncia.",
		["msg.hourly"] = "Voc\195\170 enviou den\195\186ncias demais nesta hora.",
		["msg.gone"] = "Esse jogador n\195\163o est\195\161 mais neste servidor.",
		["msg.self"] = "Voc\195\170 n\195\163o pode denunciar a si mesmo.",
		["msg.noTyping"] = "Sua conta n\195\163o permite mensagens escritas. Escolha uma categoria.",
		["msg.filter"] = "O filtro de texto est\195\161 indispon\195\173vel agora. Tente daqui a pouco.",
		["msg.save"] = "N\195\163o foi poss\195\173vel salvar sua den\195\186ncia. Tente de novo."
	},
	["RU"] = {
		["title"] = "\208\159\208\190\208\182\208\176\208\187\208\190\208\178\208\176\209\130\209\140\209\129\209\143 \208\189\208\176 \208\184\208\179\209\128\208\190\208\186\208\176",
		["sub"] = "\208\150\208\176\208\187\208\190\208\177\208\176 \208\191\208\190\208\191\208\176\208\180\209\145\209\130 \208\186 \208\186\208\190\208\188\208\176\208\189\208\180\208\181 \209\141\209\130\208\190\208\185 \208\184\208\179\209\128\209\139.",
		["who"] = "\208\157\208\144 \208\154\208\158\208\147\208\158?",
		["none"] = "\208\157\208\181 \208\189\208\176 \208\186\208\190\208\189\208\186\209\128\208\181\209\130\208\189\208\190\208\179\208\190 \208\184\208\179\209\128\208\190\208\186\208\176",
		["what"] = "\208\167\208\162\208\158 \208\161\208\155\208\163\208\167\208\152\208\155\208\158\208\161\208\172?",
		["details"] = "\208\159\208\158\208\148\208\160\208\158\208\145\208\157\208\158\208\161\208\162\208\152 (\208\157\208\149\208\158\208\145\208\175\208\151\208\144\208\162\208\149\208\155\208\172\208\157\208\158)",
		["detailsPh"] = "\208\158\208\191\208\184\209\136\208\184\209\130\208\181, \209\135\209\130\208\190 \208\191\209\128\208\190\208\184\208\183\208\190\209\136\208\187\208\190. \208\157\208\181 \209\131\208\186\208\176\208\183\209\139\208\178\208\176\208\185\209\130\208\181 \208\187\208\184\209\135\208\189\209\139\208\181 \208\180\208\176\208\189\208\189\209\139\208\181.",
		["noText"] = "\208\157\208\176\209\129\209\130\209\128\208\190\208\185\208\186\208\184 \209\135\208\176\209\130\208\176 \208\178\208\176\209\136\208\181\208\179\208\190 \208\176\208\186\208\186\208\176\209\131\208\189\209\130\208\176 \208\189\208\181 \209\128\208\176\208\183\209\128\208\181\209\136\208\176\209\142\209\130 \208\191\208\184\209\129\208\176\209\130\209\140 \209\129\208\190\208\190\208\177\209\137\208\181\208\189\208\184\209\143. \208\148\208\190\209\129\209\130\208\176\209\130\208\190\209\135\208\189\208\190 \208\178\209\139\208\177\209\128\208\176\209\130\209\140 \208\186\208\176\209\130\208\181\208\179\208\190\209\128\208\184\209\142.",
		["cancel"] = "\208\158\209\130\208\188\208\181\208\189\208\176",
		["send"] = "\208\158\209\130\208\191\209\128\208\176\208\178\208\184\209\130\209\140",
		["sending"] = "\208\158\209\130\208\191\209\128\208\176\208\178\208\186\208\176\226\128\166",
		["pick"] = "\208\161\208\189\208\176\209\135\208\176\208\187\208\176 \208\178\209\139\208\177\208\181\209\128\208\184\209\130\208\181, \209\135\209\130\208\190 \209\129\208\187\209\131\209\135\208\184\208\187\208\190\209\129\209\140.",
		["wait"] = "\208\161\208\187\208\181\208\180\209\131\209\142\209\137\209\131\209\142 \208\182\208\176\208\187\208\190\208\177\209\131 \208\188\208\190\208\182\208\189\208\190 \208\190\209\130\208\191\209\128\208\176\208\178\208\184\209\130\209\140 \209\135\208\181\209\128\208\181\208\183 %d \209\129.",
		["loading"] = "\208\151\208\176\208\179\209\128\209\131\208\183\208\186\208\176\226\128\166",
		["failed"] = "\208\157\208\181 \209\131\208\180\208\176\208\187\208\190\209\129\209\140 \209\129\208\178\209\143\208\183\208\176\209\130\209\140\209\129\209\143 \209\129 \209\129\208\181\209\128\208\178\208\181\209\128\208\190\208\188. \208\159\208\190\208\191\209\128\208\190\208\177\209\131\208\185\209\130\208\181 \208\181\209\137\209\145 \209\128\208\176\208\183.",
		["falseNote"] = "\208\151\208\176 \208\187\208\190\208\182\208\189\209\139\208\181 \208\182\208\176\208\187\208\190\208\177\209\139 \208\188\208\190\208\179\209\131\209\130 \208\189\208\176\208\186\208\176\208\183\208\176\209\130\209\140.",
		["reviewed"] = "\208\156\208\190\208\180\208\181\209\128\208\176\209\130\208\190\209\128 \209\128\208\176\209\129\209\129\208\188\208\190\209\130\209\128\208\181\208\187 \208\178\208\176\209\136\209\131 \208\182\208\176\208\187\208\190\208\177\209\131. \208\161\208\191\208\176\209\129\208\184\208\177\208\190!",
		["search"] = "\208\159\208\190\208\184\209\129\208\186 \208\184\208\179\209\128\208\190\208\186\208\190\208\178",
		["cat.Exploiting"] = "\208\167\208\184\209\130\209\139 / \209\141\208\186\209\129\208\191\208\187\208\190\208\185\209\130\209\139",
		["cat.Harassment"] = "\208\162\209\128\208\176\208\178\208\187\209\143 \208\184\208\187\208\184 \208\190\209\129\208\186\208\190\209\128\208\177\208\187\208\181\208\189\208\184\209\143",
		["cat.Language"] = "\208\157\208\181\208\191\209\128\208\184\208\181\208\188\208\187\208\181\208\188\208\176\209\143 \208\187\208\181\208\186\209\129\208\184\208\186\208\176",
		["cat.Scamming"] = "\208\156\208\190\209\136\208\181\208\189\208\189\208\184\209\135\208\181\209\129\209\130\208\178\208\190",
		["cat.Griefing"] = "\208\162\209\128\208\190\208\187\208\187\208\184\208\189\208\179 / \208\191\208\190\209\128\209\135\208\176 \208\184\208\179\209\128\209\139",
		["cat.Other"] = "\208\148\209\128\209\131\208\179\208\190\208\181",
		["msg.sent"] = "\208\161\208\191\208\176\209\129\208\184\208\177\208\190! \208\150\208\176\208\187\208\190\208\177\208\176 \208\190\209\130\208\191\209\128\208\176\208\178\208\187\208\181\208\189\208\176 \208\186\208\190\208\188\208\176\208\189\208\180\208\181.",
		["msg.category"] = "\208\146\209\139\208\177\208\181\209\128\208\184\209\130\208\181 \208\186\208\176\209\130\208\181\208\179\208\190\209\128\208\184\209\142.",
		["msg.cooldown"] = "\208\159\208\190\208\180\208\190\208\182\208\180\208\184\209\130\208\181 %d \209\129 \208\191\208\181\209\128\208\181\208\180 \209\129\208\187\208\181\208\180\209\131\209\142\209\137\208\181\208\185 \208\182\208\176\208\187\208\190\208\177\208\190\208\185.",
		["msg.hourly"] = "\208\151\208\176 \209\141\209\130\208\190\209\130 \209\135\208\176\209\129 \208\178\209\139 \208\190\209\130\208\191\209\128\208\176\208\178\208\184\208\187\208\184 \209\129\208\187\208\184\209\136\208\186\208\190\208\188 \208\188\208\189\208\190\208\179\208\190 \208\182\208\176\208\187\208\190\208\177.",
		["msg.gone"] = "\208\173\209\130\208\190\208\179\208\190 \208\184\208\179\209\128\208\190\208\186\208\176 \209\131\208\182\208\181 \208\189\208\181\209\130 \208\189\208\176 \209\129\208\181\209\128\208\178\208\181\209\128\208\181.",
		["msg.self"] = "\208\157\208\181\208\187\209\140\208\183\209\143 \208\191\208\190\208\182\208\176\208\187\208\190\208\178\208\176\209\130\209\140\209\129\209\143 \208\189\208\176 \209\129\208\181\208\177\209\143.",
		["msg.noTyping"] = "\208\146\208\176\209\136 \208\176\208\186\208\186\208\176\209\131\208\189\209\130 \208\189\208\181 \208\188\208\190\208\182\208\181\209\130 \208\191\208\184\209\129\208\176\209\130\209\140 \209\129\208\190\208\190\208\177\209\137\208\181\208\189\208\184\209\143. \208\146\209\139\208\177\208\181\209\128\208\184\209\130\208\181 \208\186\208\176\209\130\208\181\208\179\208\190\209\128\208\184\209\142.",
		["msg.filter"] = "\208\164\208\184\208\187\209\140\209\130\209\128 \209\130\208\181\208\186\209\129\209\130\208\176 \209\129\208\181\208\185\209\135\208\176\209\129 \208\189\208\181\208\180\208\190\209\129\209\130\209\131\208\191\208\181\208\189. \208\159\208\190\208\191\209\128\208\190\208\177\209\131\208\185\209\130\208\181 \208\191\208\190\208\183\208\182\208\181.",
		["msg.save"] = "\208\157\208\181 \209\131\208\180\208\176\208\187\208\190\209\129\209\140 \209\129\208\190\209\133\209\128\208\176\208\189\208\184\209\130\209\140 \208\182\208\176\208\187\208\190\208\177\209\131. \208\159\208\190\208\191\209\128\208\190\208\177\209\131\208\185\209\130\208\181 \208\181\209\137\209\145 \209\128\208\176\208\183."
	},
	["DE"] = {
		["title"] = "Spieler melden",
		["sub"] = "Deine Meldung geht an das Team dieses Spiels.",
		["who"] = "UM WEN GEHT ES?",
		["none"] = "Nicht um einen bestimmten Spieler",
		["what"] = "WAS IST PASSIERT?",
		["details"] = "DETAILS (OPTIONAL)",
		["detailsPh"] = "Beschreibe, was passiert ist. Teile keine pers\195\182nlichen Daten.",
		["noText"] = "Die Chateinstellungen deines Kontos erlauben keine geschriebenen Nachrichten. Eine Kategorie zu w\195\164hlen reicht.",
		["cancel"] = "Abbrechen",
		["send"] = "Meldung senden",
		["sending"] = "Wird gesendet\226\128\166",
		["pick"] = "W\195\164hle zuerst, was passiert ist.",
		["wait"] = "Du kannst in %d s eine weitere Meldung senden.",
		["loading"] = "Wird geladen\226\128\166",
		["failed"] = "Server nicht erreichbar. Versuche es erneut.",
		["falseNote"] = "Missbrauch von Meldungen kann bestraft werden.",
		["reviewed"] = "Ein Teammitglied hat deine Meldung gepr\195\188ft. Danke!",
		["search"] = "Spieler suchen",
		["cat.Exploiting"] = "Cheaten / Exploits",
		["cat.Harassment"] = "Mobbing oder Bel\195\164stigung",
		["cat.Language"] = "Unangemessene Sprache",
		["cat.Scamming"] = "Betrug",
		["cat.Griefing"] = "Trollen / Spiel st\195\182ren",
		["cat.Other"] = "Etwas anderes",
		["msg.sent"] = "Danke! Deine Meldung wurde an das Team gesendet.",
		["msg.category"] = "W\195\164hle eine Kategorie.",
		["msg.cooldown"] = "Warte %d s, bevor du eine weitere Meldung sendest.",
		["msg.hourly"] = "Du hast in dieser Stunde zu viele Meldungen gesendet.",
		["msg.gone"] = "Dieser Spieler ist nicht mehr auf dem Server.",
		["msg.self"] = "Du kannst dich nicht selbst melden.",
		["msg.noTyping"] = "Dein Konto erlaubt keine geschriebenen Nachrichten. W\195\164hle eine Kategorie.",
		["msg.filter"] = "Der Textfilter ist gerade nicht verf\195\188gbar. Versuche es gleich noch einmal.",
		["msg.save"] = "Deine Meldung konnte nicht gespeichert werden. Versuche es erneut."
	},
	["AR"] = {
		["title"] = "\216\167\217\132\216\165\216\168\217\132\216\167\216\186 \216\185\217\134 \217\132\216\167\216\185\216\168",
		["sub"] = "\217\138\216\181\217\132 \216\168\217\132\216\167\216\186\217\131 \216\165\217\132\217\137 \217\129\216\177\217\138\217\130 \217\135\216\176\217\135 \216\167\217\132\217\132\216\185\216\168\216\169.",
		["who"] = "\216\185\217\133\217\145\217\134\216\159",
		["none"] = "\217\132\217\138\216\179 \216\185\217\134 \217\132\216\167\216\185\216\168 \217\133\216\173\216\175\216\175",
		["what"] = "\217\133\216\167\216\176\216\167 \216\173\216\175\216\171\216\159",
		["details"] = "\216\167\217\132\216\170\217\129\216\167\216\181\217\138\217\132 (\216\167\216\174\216\170\217\138\216\167\216\177\217\138)",
		["detailsPh"] = "\216\181\217\129 \217\133\216\167 \216\173\216\175\216\171. \217\132\216\167 \216\170\216\180\216\167\216\177\217\131 \217\133\216\185\217\132\217\136\217\133\216\167\216\170 \216\180\216\174\216\181\217\138\216\169.",
		["noText"] = "\216\165\216\185\216\175\216\167\216\175\216\167\216\170 \216\167\217\132\216\175\216\177\216\175\216\180\216\169 \217\129\217\138 \216\173\216\179\216\167\216\168\217\131 \217\132\216\167 \216\170\216\179\217\133\216\173 \216\168\216\167\217\132\216\177\216\179\216\167\216\166\217\132 \216\167\217\132\217\133\217\131\216\170\217\136\216\168\216\169. \217\138\217\131\217\129\217\138 \216\167\216\174\216\170\217\138\216\167\216\177 \217\129\216\166\216\169.",
		["cancel"] = "\216\165\217\132\216\186\216\167\216\161",
		["send"] = "\216\165\216\177\216\179\216\167\217\132 \216\167\217\132\216\168\217\132\216\167\216\186",
		["sending"] = "\216\172\216\167\216\177\217\141 \216\167\217\132\216\165\216\177\216\179\216\167\217\132\226\128\166",
		["pick"] = "\216\167\216\174\216\170\216\177 \216\163\217\136\217\132\217\139\216\167 \217\133\216\167 \216\173\216\175\216\171.",
		["wait"] = "\217\138\217\133\217\131\217\134\217\131 \216\165\216\177\216\179\216\167\217\132 \216\168\217\132\216\167\216\186 \216\162\216\174\216\177 \216\168\216\185\216\175 %d \216\171.",
		["loading"] = "\216\172\216\167\216\177\217\141 \216\167\217\132\216\170\216\173\217\133\217\138\217\132\226\128\166",
		["failed"] = "\216\170\216\185\216\176\217\145\216\177 \216\167\217\132\216\167\216\170\216\181\216\167\217\132 \216\168\216\167\217\132\216\174\216\167\216\175\217\133. \216\173\216\167\217\136\217\132 \217\133\216\177\216\169 \216\163\216\174\216\177\217\137.",
		["falseNote"] = "\216\165\216\179\216\167\216\161\216\169 \216\167\216\179\216\170\216\174\216\175\216\167\217\133 \216\167\217\132\216\168\217\132\216\167\216\186\216\167\216\170 \217\130\216\175 \216\170\216\164\216\175\217\138 \216\165\217\132\217\137 \216\185\217\130\217\136\216\168\216\169.",
		["reviewed"] = "\216\177\216\167\216\172\216\185 \216\163\216\173\216\175 \216\163\216\185\216\182\216\167\216\161 \216\167\217\132\217\129\216\177\217\138\217\130 \216\168\217\132\216\167\216\186\217\131. \216\180\217\131\216\177\217\139\216\167 \217\132\217\131!",
		["search"] = "\216\167\217\132\216\168\216\173\216\171 \216\185\217\134 \217\132\216\167\216\185\216\168\217\138\217\134",
		["cat.Exploiting"] = "\216\186\216\180 / \216\171\216\186\216\177\216\167\216\170",
		["cat.Harassment"] = "\216\170\217\134\217\133\217\145\216\177 \216\163\217\136 \217\133\216\182\216\167\217\138\217\130\216\169",
		["cat.Language"] = "\216\163\217\132\217\129\216\167\216\184 \216\186\217\138\216\177 \217\132\216\167\216\166\217\130\216\169",
		["cat.Scamming"] = "\216\167\216\173\216\170\217\138\216\167\217\132",
		["cat.Griefing"] = "\216\170\216\174\216\177\217\138\216\168 \216\167\217\132\217\132\216\185\216\168",
		["cat.Other"] = "\216\180\217\138\216\161 \216\162\216\174\216\177",
		["msg.sent"] = "\216\180\217\131\216\177\217\139\216\167! \216\163\217\143\216\177\216\179\217\132 \216\168\217\132\216\167\216\186\217\131 \216\165\217\132\217\137 \216\167\217\132\217\129\216\177\217\138\217\130.",
		["msg.category"] = "\216\167\216\174\216\170\216\177 \217\129\216\166\216\169.",
		["msg.cooldown"] = "\216\167\217\134\216\170\216\184\216\177 %d \216\171 \217\130\216\168\217\132 \216\165\216\177\216\179\216\167\217\132 \216\168\217\132\216\167\216\186 \216\162\216\174\216\177.",
		["msg.hourly"] = "\216\163\216\177\216\179\217\132\216\170 \216\168\217\132\216\167\216\186\216\167\216\170 \217\131\216\171\217\138\216\177\216\169 \216\172\216\175\217\139\216\167 \217\129\217\138 \217\135\216\176\217\135 \216\167\217\132\216\179\216\167\216\185\216\169.",
		["msg.gone"] = "\217\132\217\133 \217\138\216\185\216\175 \217\135\216\176\216\167 \216\167\217\132\217\132\216\167\216\185\216\168 \217\129\217\138 \216\167\217\132\216\174\216\167\216\175\217\133.",
		["msg.self"] = "\217\132\216\167 \217\138\217\133\217\131\217\134\217\131 \216\167\217\132\216\165\216\168\217\132\216\167\216\186 \216\185\217\134 \217\134\217\129\216\179\217\131.",
		["msg.noTyping"] = "\216\173\216\179\216\167\216\168\217\131 \217\132\216\167 \217\138\216\179\217\133\216\173 \216\168\216\167\217\132\216\177\216\179\216\167\216\166\217\132 \216\167\217\132\217\133\217\131\216\170\217\136\216\168\216\169. \216\167\216\174\216\170\216\177 \217\129\216\166\216\169.",
		["msg.filter"] = "\217\133\216\177\216\180\217\145\216\173 \216\167\217\132\217\134\216\181\217\136\216\181 \216\186\217\138\216\177 \217\133\216\170\216\167\216\173 \216\167\217\132\216\162\217\134. \216\173\216\167\217\136\217\132 \216\168\216\185\216\175 \217\130\217\132\217\138\217\132.",
		["msg.save"] = "\216\170\216\185\216\176\217\145\216\177 \216\173\217\129\216\184 \216\168\217\132\216\167\216\186\217\131. \216\173\216\167\217\136\217\132 \217\133\216\177\216\169 \216\163\216\174\216\177\217\137."
	}
}
local v15 = {
	["EN"] = {
		["msg.sent"] = "Thanks! Your report was sent to the staff team.",
		["msg.category"] = "Pick a category.",
		["msg.cooldown"] = "Please wait %ds before sending another report.",
		["msg.hourly"] = "You have sent too many reports this hour.",
		["msg.gone"] = "That player is no longer in this server.",
		["msg.self"] = "You cannot report yourself.",
		["msg.noTyping"] = "Your account settings do not allow typed messages. Pick a category instead.",
		["msg.filter"] = "Text filtering is unavailable right now. Try again in a moment.",
		["msg.save"] = "Your report could not be saved. Try again."
	},
	["TR"] = {
		["msg.sent"] = "Raporun yetkililere iletildi. Te\197\159ekk\195\188rler!",
		["msg.category"] = "Bir kategori se\195\167.",
		["msg.cooldown"] = "Yeni rapor i\195\167in %d sn bekle.",
		["msg.hourly"] = "Bu saat i\195\167inde \195\167ok fazla rapor g\195\182nderdin.",
		["msg.gone"] = "Bu oyuncu art\196\177k sunucuda de\196\159il.",
		["msg.self"] = "Kendini raporlayamazs\196\177n.",
		["msg.noTyping"] = "Hesap ayarlar\196\177n yaz\196\177l\196\177 mesaja izin vermiyor. Bunun yerine bir kategori se\195\167.",
		["msg.filter"] = "Metin filtresi \197\159u an kullan\196\177lam\196\177yor. Biraz sonra tekrar dene.",
		["msg.save"] = "Raporun kaydedilemedi. Tekrar dene."
	}
}
for v16, v17 in pairs(v15) do
	for v18, v19 in pairs(v17) do
		v_u_14[v16][v18] = v19
	end
end
local v_u_20 = {
	["AR"] = true
}
local function v_u_24() -- name: detectLang
	-- upvalues: (copy) v_u_14
	local v21, v22 = pcall(function()
		return game:GetService("LocalizationService").RobloxLocaleId
	end)
	local v23 = v21 and (type(v22) == "string" and string.upper((string.sub(v22, 1, 2)))) or "EN"
	return v_u_14[v23] and v23 and v23 or "EN"
end
local v_u_25 = v_u_24()
local function v_u_28(p26, ...) -- name: L
	-- upvalues: (copy) v_u_14, (ref) v_u_25
	local v27 = (v_u_14[v_u_25] or v_u_14.EN)[p26] or (v_u_14.EN[p26] or p26)
	if select("#", ...) > 0 then
		return v27:format(...)
	else
		return v27
	end
end
local function v_u_36(p29, p30, p31) -- name: text
	-- upvalues: (copy) v_u_11, (copy) v_u_10, (copy) v_u_20, (ref) v_u_25
	local v32 = {
		["BackgroundTransparency"] = 1,
		["FontFace"] = nil,
		["TextSize"] = nil,
		["TextColor3"] = nil,
		["Text"] = nil,
		["TextScaled"] = false,
		["TextXAlignment"] = nil,
		["TextWrapped"] = nil,
		["Size"] = nil,
		["Position"] = nil,
		["LayoutOrder"] = nil,
		["AutomaticSize"] = nil,
		["TextTruncate"] = nil,
		["FontFace"] = p31.font or v_u_11.Medium,
		["TextSize"] = p31.size or 14,
		["TextColor3"] = p31.color or v_u_10.Text,
		["Text"] = p30,
		["TextXAlignment"] = p31.x or (v_u_20[v_u_25] and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left),
		["TextWrapped"] = p31.wrap == true,
		["Size"] = p31.dim or UDim2.new(1, 0, 0, (p31.size or 14) + 6),
		["Position"] = p31.pos or UDim2.new(),
		["LayoutOrder"] = p31.order or 0,
		["AutomaticSize"] = p31.auto or Enum.AutomaticSize.None,
		["TextTruncate"] = p31.wrap and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd
	}
	local v33 = Instance.new("TextLabel")
	for v34, v35 in pairs(v32) do
		v33[v34] = v35
	end
	v33.Parent = p29
	return v33
end
local v_u_37 = {
	["open"] = false,
	["busy"] = false,
	["data"] = nil,
	["target"] = 0,
	["category"] = nil,
	["text"] = "",
	["query"] = ""
}
local v_u_38 = nil
local v_u_39 = nil
local v_u_40 = nil
local function v_u_61(p41, p42) -- name: toast
	-- upvalues: (copy) v_u_10, (copy) v_u_6, (copy) v_u_36, (copy) v_u_11, (copy) v_u_2, (copy) v_u_13, (copy) v_u_12
	local v43 = {
		["Name"] = "Toast",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["BackgroundColor3"] = nil,
		["ZIndex"] = 50,
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.new(0.5, 0, 0, -60),
		["Size"] = UDim2.fromOffset(0, 44),
		["AutomaticSize"] = Enum.AutomaticSize.X,
		["BackgroundColor3"] = v_u_10.Card
	}
	local v44 = v_u_6
	local v_u_45 = Instance.new("Frame")
	for v46, v47 in pairs(v43) do
		v_u_45[v46] = v47
	end
	v_u_45.Parent = v44
	local v48 = {
		["CornerRadius"] = UDim.new(0, 12)
	}
	local v49 = Instance.new("UICorner")
	for v50, v51 in pairs(v48) do
		v49[v50] = v51
	end
	v49.Parent = v_u_45
	local v52 = {
		["Color"] = nil,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = nil,
		["Color"] = p42 or v_u_10.Border or v_u_10.Border,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	}
	local v53 = Instance.new("UIStroke")
	for v54, v55 in pairs(v52) do
		v53[v54] = v55
	end
	v53.Parent = v_u_45
	local v56 = {
		["PaddingLeft"] = UDim.new(0, 16),
		["PaddingRight"] = UDim.new(0, 16)
	}
	local v57 = Instance.new("UIPadding")
	for v58, v59 in pairs(v56) do
		v57[v58] = v59
	end
	v57.Parent = v_u_45
	v_u_36(v_u_45, p41, {
		["font"] = nil,
		["size"] = 14,
		["dim"] = nil,
		["auto"] = nil,
		["font"] = v_u_11.Semi,
		["dim"] = UDim2.fromOffset(0, 44),
		["auto"] = Enum.AutomaticSize.X
	}).ZIndex = 51
	v_u_2:Create(v_u_45, v_u_13, {
		["Position"] = UDim2.new(0.5, 0, 0, 72)
	}):Play()
	task.delay(4, function()
		-- upvalues: (ref) v_u_2, (copy) v_u_45, (ref) v_u_12
		local v60 = v_u_2:Create(v_u_45, v_u_12, {
			["Position"] = UDim2.new(0.5, 0, 0, -60)
		})
		v60:Play()
		v60.Completed:Wait()
		v_u_45:Destroy()
	end)
end
local function v_u_64() -- name: close
	-- upvalues: (copy) v_u_37, (ref) v_u_38, (copy) v_u_2, (copy) v_u_12, (ref) v_u_39
	if v_u_37.open then
		v_u_37.open = false
		local v_u_62 = v_u_38
		v_u_38 = nil
		if v_u_62 then
			v_u_2:Create(v_u_62, v_u_12, {
				["BackgroundTransparency"] = 1
			}):Play()
			if v_u_39 then
				v_u_2:Create(v_u_39, v_u_12, {
					["Position"] = UDim2.new(0.5, 0, 0.5, 24)
				}):Play()
				local v63 = v_u_39:FindFirstChildOfClass("CanvasGroup")
				if v63 then
					v_u_2:Create(v63, v_u_12, {
						["GroupTransparency"] = 1
					}):Play()
				end
			end
			task.delay(0.17, function()
				-- upvalues: (copy) v_u_62
				v_u_62:Destroy()
			end)
		end
		v_u_39 = nil
	end
end
local function v71() -- name: fitScale
	-- upvalues: (ref) v_u_40, (copy) v_u_5
	if v_u_40 then
		local v65 = v_u_5.CurrentCamera
		local v66 = v65 and v65.ViewportSize or Vector2.new(1280, 720)
		local v67 = v_u_40
		local v68 = (v66.X - 24) / 460
		local v69 = (v66.Y - 24) / 600
		local v70 = math.min(v68, v69)
		v67.Scale = math.clamp(v70, 0.55, 1)
	end
end
local function v_u_89(p72, p73, p74, p75, p76) -- name: chip
	-- upvalues: (copy) v_u_10, (copy) v_u_36, (copy) v_u_11
	local v77 = {
		["Text"] = "",
		["AutoButtonColor"] = false,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["LayoutOrder"] = nil,
		["BackgroundColor3"] = p74 and v_u_10.Accent or v_u_10.Surface,
		["BackgroundTransparency"] = p74 and 0.82 or 0,
		["LayoutOrder"] = p75
	}
	local v78 = Instance.new("TextButton")
	for v79, v80 in pairs(v77) do
		v78[v79] = v80
	end
	v78.Parent = p72
	local v81 = {
		["CornerRadius"] = UDim.new(0, 10)
	}
	local v82 = Instance.new("UICorner")
	for v83, v84 in pairs(v81) do
		v82[v83] = v84
	end
	v82.Parent = v78
	local v85 = {
		["Color"] = p74 and v_u_10.Accent or v_u_10.Border or v_u_10.Border,
		["Thickness"] = p74 and 1.5 or 1 or 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	}
	local v86 = Instance.new("UIStroke")
	for v87, v88 in pairs(v85) do
		v86[v87] = v88
	end
	v86.Parent = v78
	v_u_36(v78, p73, {
		["font"] = nil,
		["size"] = 13,
		["color"] = nil,
		["x"] = nil,
		["dim"] = nil,
		["font"] = p74 and v_u_11.Semi or v_u_11.Medium,
		["color"] = p74 and v_u_10.Text or v_u_10.Muted,
		["x"] = Enum.TextXAlignment.Center,
		["dim"] = UDim2.fromScale(1, 1)
	})
	v78.Activated:Connect(p76)
	return v78
end
local function v_u_112(p90, p91, p92, p93, p94) -- name: button
	-- upvalues: (copy) v_u_10, (copy) v_u_36, (copy) v_u_11
	local v95 = {
		["Text"] = "",
		["AutoButtonColor"] = false,
		["Size"] = nil,
		["Position"] = nil,
		["AnchorPoint"] = nil,
		["BackgroundColor3"] = nil,
		["Size"] = p94.size,
		["Position"] = p94.pos or UDim2.new(),
		["AnchorPoint"] = p94.anchor or Vector2.zero,
		["BackgroundColor3"] = p92 and Color3.new(1, 1, 1) or v_u_10.Surface
	}
	local v96 = Instance.new("TextButton")
	for v97, v98 in pairs(v95) do
		v96[v97] = v98
	end
	v96.Parent = p90
	local v99 = {
		["CornerRadius"] = UDim.new(0, 10)
	}
	local v100 = Instance.new("UICorner")
	for v101, v102 in pairs(v99) do
		v100[v101] = v102
	end
	v100.Parent = v96
	if p92 then
		local v103 = {
			["Color"] = ColorSequence.new(v_u_10.Accent, v_u_10.Accent2)
		}
		local v104 = Instance.new("UIGradient")
		for v105, v106 in pairs(v103) do
			v104[v105] = v106
		end
		v104.Parent = v96
	else
		local v107 = {
			["Color"] = nil,
			["Thickness"] = 1,
			["ApplyStrokeMode"] = nil,
			["Color"] = v_u_10.Border or v_u_10.Border,
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
		}
		local v108 = Instance.new("UIStroke")
		for v109, v110 in pairs(v107) do
			v108[v109] = v110
		end
		v108.Parent = v96
	end
	local v111 = v_u_36(v96, p91, {
		["font"] = nil,
		["size"] = 14,
		["color"] = nil,
		["x"] = nil,
		["dim"] = nil,
		["font"] = v_u_11.Semi,
		["color"] = p92 and Color3.new(1, 1, 1) or v_u_10.Text,
		["x"] = Enum.TextXAlignment.Center,
		["dim"] = UDim2.fromScale(1, 1)
	})
	if not p94.disabled then
		v96.Activated:Connect(p93)
		return v96
	end
	v96.Active = false
	v96.AutoButtonColor = false
	v96.BackgroundTransparency = 0.55
	v111.TextTransparency = 0.35
	return v96
end
local function v_u_128(p113) -- name: submit
	-- upvalues: (copy) v_u_37, (copy) v_u_28, (copy) v_u_10, (copy) v_u_7, (copy) v_u_14, (ref) v_u_25, (copy) v_u_64, (copy) v_u_61
	if v_u_37.busy then
		return
	end
	if not v_u_37.category then
		p113.Text = v_u_28("pick")
		p113.TextColor3 = v_u_10.Warning
		return
	end
	v_u_37.busy = true
	p113.Text = v_u_28("sending")
	p113.TextColor3 = v_u_10.Muted
	local v114 = v_u_7.InvokeServer
	local v115 = v_u_7
	local v116 = "submit"
	local v117 = {}
	local v118
	if v_u_37.target == 0 then
		v118 = nil
	else
		v118 = v_u_37.target or nil
	end
	v117.Target = v118
	v117.Category = v_u_37.category
	v117.Text = v_u_37.data and (v_u_37.data.CanText and v_u_37.text) or nil
	local v119, v120 = pcall(v114, v115, v116, v117)
	v_u_37.busy = false
	if not v119 or type(v120) ~= "table" then
		p113.Text = v_u_28("failed")
		p113.TextColor3 = v_u_10.Danger
		return
	end
	local v121 = v120.Code
	if v121 then
		local v122 = v120.Code
		v121 = "msg." .. tostring(v122)
	end
	local v123, v124, v125
	if v121 and v_u_14[v_u_25][v121] then
		local v126 = v_u_28
		local v127 = v120.N
		v123 = v126(v121, tonumber(v127) or 0)
		if v123 then
			if v121 and not v_u_14[v_u_25][v121] then
				v124 = v120.Message
				v123 = tostring(v124)
			end
			if v120.Ok then
				v_u_64()
				v_u_61(v123, v_u_10.Success)
			else
				p113.Text = v123
				p113.TextColor3 = v_u_10.Danger
			end
		else
			v125 = v120.Message
			v123 = tostring(v125)
			if v121 and not v_u_14[v_u_25][v121] then
				v124 = v120.Message
				v123 = tostring(v124)
			end
			if v120.Ok then
				v_u_64()
				v_u_61(v123, v_u_10.Success)
			else
				p113.Text = v123
				p113.TextColor3 = v_u_10.Danger
			end
		end
	else
		v125 = v120.Message
		v123 = tostring(v125)
		if v121 and not v_u_14[v_u_25][v121] then
			v124 = v120.Message
			v123 = tostring(v124)
		end
		if v120.Ok then
			v_u_64()
			v_u_61(v123, v_u_10.Success)
		else
			p113.Text = v123
			p113.TextColor3 = v_u_10.Danger
		end
	end
end
local function v_u_157(p_u_129) -- name: playerList
	-- upvalues: (copy) v_u_37, (copy) v_u_28, (copy) v_u_10, (copy) v_u_36, (copy) v_u_11, (copy) v_u_157
	for _, v130 in ipairs(p_u_129:GetChildren()) do
		if not v130:IsA("GuiObject") then
			continue
		end
		v130:Destroy()
	end
	local v131 = string.lower(v_u_37.query)
	local v132 = {
		{
			["UserId"] = 0,
			["DisplayName"] = nil,
			["Name"] = nil,
			["DisplayName"] = v_u_28("none")
		}
	}
	for _, v133 in ipairs(v_u_37.data.Players) do
		if v131 ~= "" and not (string.find(string.lower(v133.DisplayName), v131, 1, true) or string.find(string.lower(v133.Name), v131, 1, true)) then
			continue
		end
		v132[#v132 + 1] = v133
	end
	for v134, v_u_135 in ipairs(v132) do
		local v136 = v_u_37.target == v_u_135.UserId
		local v137 = {
			["Text"] = "",
			["AutoButtonColor"] = false,
			["Size"] = nil,
			["LayoutOrder"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = nil,
			["Size"] = UDim2.new(1, 0, 0, 40),
			["LayoutOrder"] = v134,
			["BackgroundColor3"] = v136 and v_u_10.Accent or v_u_10.Surface,
			["BackgroundTransparency"] = v136 and 0.82 or 1
		}
		local v138 = Instance.new("TextButton")
		for v139, v140 in pairs(v137) do
			v138[v139] = v140
		end
		v138.Parent = p_u_129
		local v141 = {
			["CornerRadius"] = UDim.new(0, 8)
		}
		local v142 = Instance.new("UICorner")
		for v143, v144 in pairs(v141) do
			v142[v143] = v144
		end
		v142.Parent = v138
		if v136 then
			local v145 = {
				["Color"] = nil,
				["Thickness"] = 1.5,
				["ApplyStrokeMode"] = nil,
				["Color"] = v_u_10.Accent or v_u_10.Border,
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
			}
			local v146 = Instance.new("UIStroke")
			for v147, v148 in pairs(v145) do
				v146[v147] = v148
			end
			v146.Parent = v138
		end
		if v_u_135.UserId == 0 then
			v_u_36(v138, v_u_135.DisplayName, {
				["font"] = nil,
				["size"] = 14,
				["color"] = nil,
				["dim"] = nil,
				["pos"] = nil,
				["font"] = v_u_11.Medium,
				["color"] = v_u_10.Muted,
				["dim"] = UDim2.new(1, -24, 1, 0),
				["pos"] = UDim2.fromOffset(12, 0)
			})
		else
			local v149 = {
				["Size"] = UDim2.fromOffset(28, 28),
				["Position"] = UDim2.new(0, 8, 0.5, 0),
				["AnchorPoint"] = Vector2.new(0, 0.5),
				["BackgroundColor3"] = v_u_10.CardTop,
				["Image"] = ("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48"):format(v_u_135.UserId)
			}
			local v150 = Instance.new("ImageLabel")
			for v151, v152 in pairs(v149) do
				v150[v151] = v152
			end
			v150.Parent = v138
			local v153 = {
				["CornerRadius"] = UDim.new(0, 14)
			}
			local v154 = Instance.new("UICorner")
			for v155, v156 in pairs(v153) do
				v154[v155] = v156
			end
			v154.Parent = v150
			v_u_36(v138, v_u_135.DisplayName, {
				["font"] = nil,
				["size"] = 14,
				["dim"] = nil,
				["pos"] = nil,
				["font"] = v_u_11.Semi,
				["dim"] = UDim2.new(1, -150, 0, 18),
				["pos"] = UDim2.fromOffset(46, 4)
			})
			v_u_36(v138, "@" .. v_u_135.Name, {
				["size"] = 12,
				["color"] = nil,
				["dim"] = nil,
				["pos"] = nil,
				["color"] = v_u_10.Subtle,
				["dim"] = UDim2.new(1, -150, 0, 14),
				["pos"] = UDim2.fromOffset(46, 22)
			})
		end
		v138.Activated:Connect(function()
			-- upvalues: (ref) v_u_37, (copy) v_u_135, (ref) v_u_157, (copy) p_u_129
			v_u_37.target = v_u_135.UserId
			v_u_157(p_u_129)
		end)
	end
end
local function v_u_309()
	-- upvalues: (copy) v_u_37, (ref) v_u_38, (copy) v_u_10, (copy) v_u_6, (copy) v_u_64, (copy) v_u_2, (copy) v_u_13, (ref) v_u_39, (ref) v_u_40, (copy) v_u_5, (copy) v_u_36, (copy) v_u_11, (copy) v_u_28, (copy) v_u_20, (ref) v_u_25, (copy) v_u_157, (copy) v_u_89, (copy) v_u_112, (copy) v_u_128
	local v_u_158 = v_u_37.data
	local v159 = {
		["Name"] = "Report",
		["Text"] = "",
		["AutoButtonColor"] = false,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 1,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_10.Dim
	}
	local v160 = v_u_6
	local v161 = Instance.new("TextButton")
	for v162, v163 in pairs(v159) do
		v161[v162] = v163
	end
	v161.Parent = v160
	v_u_38 = v161
	v_u_38.Activated:Connect(v_u_64)
	v_u_2:Create(v_u_38, v_u_13, {
		["BackgroundTransparency"] = 0.45
	}):Play()
	local v164 = {
		["Name"] = "Card",
		["Text"] = "",
		["AutoButtonColor"] = false,
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["BackgroundTransparency"] = 1,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.new(0.5, 0, 0.5, 24),
		["Size"] = UDim2.fromOffset(440, 0),
		["AutomaticSize"] = Enum.AutomaticSize.Y
	}
	local v165 = v_u_38
	local v166 = Instance.new("TextButton")
	for v167, v168 in pairs(v164) do
		v166[v167] = v168
	end
	v166.Parent = v165
	v_u_39 = v166
	local v169 = v_u_39
	local v170 = Instance.new("UIScale")
	for v171, v172 in pairs({}) do
		v170[v171] = v172
	end
	v170.Parent = v169
	v_u_40 = v170
	if v_u_40 then
		local v173 = v_u_5.CurrentCamera
		local v174 = v173 and v173.ViewportSize or Vector2.new(1280, 720)
		local v175 = v_u_40
		local v176 = (v174.X - 24) / 460
		local v177 = (v174.Y - 24) / 600
		local v178 = math.min(v176, v177)
		v175.Scale = math.clamp(v178, 0.55, 1)
	end
	local v179 = {
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["BackgroundColor3"] = nil,
		["GroupTransparency"] = 1,
		["Size"] = UDim2.fromOffset(440, 0),
		["AutomaticSize"] = Enum.AutomaticSize.Y,
		["BackgroundColor3"] = v_u_10.Card
	}
	local v180 = v_u_39
	local v181 = Instance.new("CanvasGroup")
	for v182, v183 in pairs(v179) do
		v181[v182] = v183
	end
	v181.Parent = v180
	local v184 = {
		["CornerRadius"] = UDim.new(0, 18)
	}
	local v185 = Instance.new("UICorner")
	for v186, v187 in pairs(v184) do
		v185[v186] = v187
	end
	v185.Parent = v181
	local v188 = {
		["Color"] = nil,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = nil,
		["Color"] = v_u_10.Border or v_u_10.Border,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	}
	local v189 = Instance.new("UIStroke")
	for v190, v191 in pairs(v188) do
		v189[v190] = v191
	end
	v189.Parent = v181
	local v192 = {
		["PaddingTop"] = UDim.new(0, 22),
		["PaddingBottom"] = UDim.new(0, 20),
		["PaddingLeft"] = UDim.new(0, 22),
		["PaddingRight"] = UDim.new(0, 22)
	}
	local v193 = Instance.new("UIPadding")
	for v194, v195 in pairs(v192) do
		v193[v194] = v195
	end
	v193.Parent = v181
	local v196 = {
		["Padding"] = UDim.new(0, 12),
		["SortOrder"] = Enum.SortOrder.LayoutOrder
	}
	local v197 = Instance.new("UIListLayout")
	for v198, v199 in pairs(v196) do
		v197[v198] = v199
	end
	v197.Parent = v181
	v_u_2:Create(v_u_39, v_u_13, {
		["Position"] = UDim2.fromScale(0.5, 0.5)
	}):Play()
	v_u_2:Create(v181, v_u_13, {
		["GroupTransparency"] = 0
	}):Play()
	local v200 = {
		["BackgroundTransparency"] = 1,
		["Size"] = nil,
		["LayoutOrder"] = 1,
		["Size"] = UDim2.new(1, 0, 0, 44)
	}
	local v201 = Instance.new("Frame")
	for v202, v203 in pairs(v200) do
		v201[v202] = v203
	end
	v201.Parent = v181
	local v204 = {
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.84,
		["Size"] = UDim2.fromOffset(40, 40),
		["BackgroundColor3"] = v_u_10.Danger
	}
	local v205 = Instance.new("Frame")
	for v206, v207 in pairs(v204) do
		v205[v206] = v207
	end
	v205.Parent = v201
	local v208 = {
		["CornerRadius"] = UDim.new(0, 12)
	}
	local v209 = Instance.new("UICorner")
	for v210, v211 in pairs(v208) do
		v209[v210] = v211
	end
	v209.Parent = v205
	v_u_36(v205, "!", {
		["font"] = nil,
		["size"] = 22,
		["color"] = nil,
		["x"] = nil,
		["dim"] = nil,
		["font"] = v_u_11.Bold,
		["color"] = v_u_10.Danger,
		["x"] = Enum.TextXAlignment.Center,
		["dim"] = UDim2.fromScale(1, 1)
	})
	v_u_36(v201, v_u_28("title"), {
		["font"] = nil,
		["size"] = 18,
		["dim"] = nil,
		["pos"] = nil,
		["font"] = v_u_11.Bold,
		["dim"] = UDim2.new(1, -96, 0, 22),
		["pos"] = UDim2.fromOffset(52, 0)
	})
	v_u_36(v201, v_u_28("sub"), {
		["size"] = 13,
		["color"] = nil,
		["dim"] = nil,
		["pos"] = nil,
		["color"] = v_u_10.Muted,
		["dim"] = UDim2.new(1, -96, 0, 18),
		["pos"] = UDim2.fromOffset(52, 23)
	})
	local v212 = {
		["Text"] = "\195\151",
		["FontFace"] = nil,
		["TextSize"] = 22,
		["TextColor3"] = nil,
		["BackgroundColor3"] = nil,
		["AutoButtonColor"] = false,
		["Size"] = nil,
		["Position"] = nil,
		["AnchorPoint"] = nil,
		["FontFace"] = v_u_11.Medium,
		["TextColor3"] = v_u_10.Muted,
		["BackgroundColor3"] = v_u_10.Surface,
		["Size"] = UDim2.fromOffset(32, 32),
		["Position"] = UDim2.new(1, 0, 0, 4),
		["AnchorPoint"] = Vector2.new(1, 0)
	}
	local v213 = Instance.new("TextButton")
	for v214, v215 in pairs(v212) do
		v213[v214] = v215
	end
	v213.Parent = v201
	local v216 = {
		["CornerRadius"] = UDim.new(0, 8)
	}
	local v217 = Instance.new("UICorner")
	for v218, v219 in pairs(v216) do
		v217[v218] = v219
	end
	v217.Parent = v213
	v213.Activated:Connect(v_u_64)
	v_u_36(v181, v_u_28("who"), {
		["font"] = nil,
		["size"] = 11,
		["color"] = nil,
		["order"] = 2,
		["font"] = v_u_11.Bold,
		["color"] = v_u_10.Subtle
	})
	local v220 = {
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["LayoutOrder"] = 3,
		["Size"] = UDim2.new(1, 0, 0, 36),
		["BackgroundColor3"] = v_u_10.Surface
	}
	local v221 = Instance.new("Frame")
	for v222, v223 in pairs(v220) do
		v221[v222] = v223
	end
	v221.Parent = v181
	local v224 = {
		["CornerRadius"] = UDim.new(0, 10)
	}
	local v225 = Instance.new("UICorner")
	for v226, v227 in pairs(v224) do
		v225[v226] = v227
	end
	v225.Parent = v221
	local v228 = {
		["Color"] = nil,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = nil,
		["Color"] = v_u_10.Border or v_u_10.Border,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	}
	local v_u_229 = Instance.new("UIStroke")
	for v230, v231 in pairs(v228) do
		v_u_229[v230] = v231
	end
	v_u_229.Parent = v221
	local v232 = {
		["BackgroundTransparency"] = 1,
		["Size"] = nil,
		["Position"] = nil,
		["FontFace"] = nil,
		["TextSize"] = 14,
		["TextColor3"] = nil,
		["PlaceholderText"] = nil,
		["PlaceholderColor3"] = nil,
		["Text"] = "",
		["TextXAlignment"] = nil,
		["ClearTextOnFocus"] = false,
		["Size"] = UDim2.new(1, -24, 1, 0),
		["Position"] = UDim2.fromOffset(12, 0),
		["FontFace"] = v_u_11.Medium,
		["TextColor3"] = v_u_10.Text,
		["PlaceholderText"] = v_u_28("search"),
		["PlaceholderColor3"] = v_u_10.Subtle,
		["TextXAlignment"] = v_u_20[v_u_25] and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
	}
	local v_u_233 = Instance.new("TextBox")
	for v234, v235 in pairs(v232) do
		v_u_233[v234] = v235
	end
	v_u_233.Parent = v221
	local v236 = {
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BorderSizePixel"] = 0,
		["LayoutOrder"] = 4,
		["CanvasSize"] = nil,
		["AutomaticCanvasSize"] = nil,
		["ScrollBarThickness"] = 4,
		["ScrollBarImageColor3"] = nil,
		["ScrollingDirection"] = nil,
		["Size"] = UDim2.new(1, 0, 0, 132),
		["BackgroundColor3"] = v_u_10.Surface,
		["CanvasSize"] = UDim2.new(),
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["ScrollBarImageColor3"] = v_u_10.Border,
		["ScrollingDirection"] = Enum.ScrollingDirection.Y
	}
	local v_u_237 = Instance.new("ScrollingFrame")
	for v238, v239 in pairs(v236) do
		v_u_237[v238] = v239
	end
	v_u_237.Parent = v181
	local v240 = {
		["CornerRadius"] = UDim.new(0, 10)
	}
	local v241 = Instance.new("UICorner")
	for v242, v243 in pairs(v240) do
		v241[v242] = v243
	end
	v241.Parent = v_u_237
	local v244 = {
		["Color"] = nil,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = nil,
		["Color"] = v_u_10.Border or v_u_10.Border,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	}
	local v245 = Instance.new("UIStroke")
	for v246, v247 in pairs(v244) do
		v245[v246] = v247
	end
	v245.Parent = v_u_237
	local v248 = {
		["PaddingTop"] = UDim.new(0, 4),
		["PaddingBottom"] = UDim.new(0, 4),
		["PaddingLeft"] = UDim.new(0, 4),
		["PaddingRight"] = UDim.new(0, 8)
	}
	local v249 = Instance.new("UIPadding")
	for v250, v251 in pairs(v248) do
		v249[v250] = v251
	end
	v249.Parent = v_u_237
	local v252 = {
		["Padding"] = UDim.new(0, 2),
		["SortOrder"] = Enum.SortOrder.LayoutOrder
	}
	local v253 = Instance.new("UIListLayout")
	for v254, v255 in pairs(v252) do
		v253[v254] = v255
	end
	v253.Parent = v_u_237
	v_u_157(v_u_237)
	v_u_233.Focused:Connect(function()
		-- upvalues: (copy) v_u_229, (ref) v_u_10
		v_u_229.Color = v_u_10.Accent
	end)
	v_u_233.FocusLost:Connect(function()
		-- upvalues: (copy) v_u_229, (ref) v_u_10
		v_u_229.Color = v_u_10.Border
	end)
	v_u_233:GetPropertyChangedSignal("Text"):Connect(function()
		-- upvalues: (ref) v_u_37, (copy) v_u_233, (ref) v_u_157, (copy) v_u_237
		v_u_37.query = v_u_233.Text
		v_u_157(v_u_237)
	end)
	v_u_36(v181, v_u_28("what"), {
		["font"] = nil,
		["size"] = 11,
		["color"] = nil,
		["order"] = 5,
		["font"] = v_u_11.Bold,
		["color"] = v_u_10.Subtle
	})
	local v256 = {
		["BackgroundTransparency"] = 1,
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["LayoutOrder"] = 6,
		["Size"] = UDim2.new(1, 0, 0, 0),
		["AutomaticSize"] = Enum.AutomaticSize.Y
	}
	local v_u_257 = Instance.new("Frame")
	for v258, v259 in pairs(v256) do
		v_u_257[v258] = v259
	end
	v_u_257.Parent = v181
	local v260 = {
		["CellSize"] = UDim2.new(0.5, -4, 0, 38),
		["CellPadding"] = UDim2.fromOffset(8, 8),
		["SortOrder"] = Enum.SortOrder.LayoutOrder
	}
	local v261 = Instance.new("UIGridLayout")
	for v262, v263 in pairs(v260) do
		v261[v262] = v263
	end
	v261.Parent = v_u_257
	local function v_u_267() -- name: drawCats
		-- upvalues: (copy) v_u_257, (copy) v_u_158, (ref) v_u_89, (ref) v_u_28, (ref) v_u_37, (copy) v_u_267
		for _, v264 in ipairs(v_u_257:GetChildren()) do
			if not v264:IsA("TextButton") then
				continue
			end
			v264:Destroy()
		end
		for v265, v_u_266 in ipairs(v_u_158.Categories) do
			v_u_89(v_u_257, v_u_28("cat." .. v_u_266), v_u_37.category == v_u_266, v265, function()
				-- upvalues: (ref) v_u_37, (copy) v_u_266, (ref) v_u_267
				v_u_37.category = v_u_266
				v_u_267()
			end)
		end
	end
	v_u_267()
	v_u_36(v181, v_u_28("details"), {
		["font"] = nil,
		["size"] = 11,
		["color"] = nil,
		["order"] = 7,
		["font"] = v_u_11.Bold,
		["color"] = v_u_10.Subtle
	})
	if v_u_158.CanText then
		local v268 = {
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["LayoutOrder"] = 8,
			["Size"] = UDim2.new(1, 0, 0, 86),
			["BackgroundColor3"] = v_u_10.Surface
		}
		local v269 = Instance.new("Frame")
		for v270, v271 in pairs(v268) do
			v269[v270] = v271
		end
		v269.Parent = v181
		local v272 = {
			["CornerRadius"] = UDim.new(0, 10)
		}
		local v273 = Instance.new("UICorner")
		for v274, v275 in pairs(v272) do
			v273[v274] = v275
		end
		v273.Parent = v269
		local v276 = {
			["Color"] = nil,
			["Thickness"] = 1,
			["ApplyStrokeMode"] = nil,
			["Color"] = v_u_10.Border or v_u_10.Border,
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
		}
		local v_u_277 = Instance.new("UIStroke")
		for v278, v279 in pairs(v276) do
			v_u_277[v278] = v279
		end
		v_u_277.Parent = v269
		local v280 = {
			["BackgroundTransparency"] = 1,
			["Size"] = nil,
			["Position"] = nil,
			["FontFace"] = nil,
			["TextSize"] = 14,
			["TextColor3"] = nil,
			["PlaceholderText"] = nil,
			["PlaceholderColor3"] = nil,
			["Text"] = nil,
			["TextXAlignment"] = nil,
			["TextYAlignment"] = nil,
			["MultiLine"] = true,
			["TextWrapped"] = true,
			["ClearTextOnFocus"] = false,
			["ClipsDescendants"] = true,
			["Size"] = UDim2.new(1, -24, 1, -30),
			["Position"] = UDim2.fromOffset(12, 10),
			["FontFace"] = v_u_11.Medium,
			["TextColor3"] = v_u_10.Text,
			["PlaceholderText"] = v_u_28("detailsPh"),
			["PlaceholderColor3"] = v_u_10.Subtle,
			["Text"] = v_u_37.text,
			["TextXAlignment"] = v_u_20[v_u_25] and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left,
			["TextYAlignment"] = Enum.TextYAlignment.Top
		}
		local v_u_281 = Instance.new("TextBox")
		for v282, v283 in pairs(v280) do
			v_u_281[v282] = v283
		end
		v_u_281.Parent = v269
		local v_u_284 = v_u_36(v269, ("0 / %d"):format(v_u_158.MaxText), {
			["size"] = 11,
			["color"] = nil,
			["x"] = nil,
			["dim"] = nil,
			["pos"] = nil,
			["color"] = v_u_10.Subtle,
			["x"] = Enum.TextXAlignment.Right,
			["dim"] = UDim2.new(1, -24, 0, 14),
			["pos"] = UDim2.new(0, 12, 1, -20)
		})
		v_u_281.Focused:Connect(function()
			-- upvalues: (copy) v_u_277, (ref) v_u_10
			v_u_277.Color = v_u_10.Accent
		end)
		v_u_281.FocusLost:Connect(function()
			-- upvalues: (copy) v_u_277, (ref) v_u_10
			v_u_277.Color = v_u_10.Border
		end)
		v_u_281:GetPropertyChangedSignal("Text"):Connect(function()
			-- upvalues: (copy) v_u_281, (copy) v_u_158, (ref) v_u_37, (copy) v_u_284
			if utf8.len(v_u_281.Text) and utf8.len(v_u_281.Text) > v_u_158.MaxText then
				local v285 = v_u_281
				local v286 = v_u_281.Text
				local v287 = utf8.offset(v_u_281.Text, v_u_158.MaxText + 1) - 1
				v285.Text = string.sub(v286, 1, v287)
			end
			v_u_37.text = v_u_281.Text
			v_u_284.Text = ("%d / %d"):format(utf8.len(v_u_281.Text) or #v_u_281.Text, v_u_158.MaxText)
		end)
	else
		local v288 = {
			["Size"] = nil,
			["AutomaticSize"] = nil,
			["BackgroundColor3"] = nil,
			["LayoutOrder"] = 8,
			["Size"] = UDim2.new(1, 0, 0, 0),
			["AutomaticSize"] = Enum.AutomaticSize.Y,
			["BackgroundColor3"] = v_u_10.Surface
		}
		local v289 = Instance.new("Frame")
		for v290, v291 in pairs(v288) do
			v289[v290] = v291
		end
		v289.Parent = v181
		local v292 = {
			["CornerRadius"] = UDim.new(0, 10)
		}
		local v293 = Instance.new("UICorner")
		for v294, v295 in pairs(v292) do
			v293[v294] = v295
		end
		v293.Parent = v289
		local v296 = {
			["Color"] = nil,
			["Thickness"] = 1,
			["ApplyStrokeMode"] = nil,
			["Color"] = v_u_10.Border or v_u_10.Border,
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
		}
		local v297 = Instance.new("UIStroke")
		for v298, v299 in pairs(v296) do
			v297[v298] = v299
		end
		v297.Parent = v289
		local v300 = {
			["PaddingTop"] = UDim.new(0, 10),
			["PaddingBottom"] = UDim.new(0, 10),
			["PaddingLeft"] = UDim.new(0, 12),
			["PaddingRight"] = UDim.new(0, 12)
		}
		local v301 = Instance.new("UIPadding")
		for v302, v303 in pairs(v300) do
			v301[v302] = v303
		end
		v301.Parent = v289
		v_u_36(v289, v_u_28("noText"), {
			["size"] = 13,
			["color"] = nil,
			["wrap"] = true,
			["dim"] = nil,
			["auto"] = nil,
			["color"] = v_u_10.Muted,
			["dim"] = UDim2.new(1, 0, 0, 0),
			["auto"] = Enum.AutomaticSize.Y
		})
	end
	local v_u_304 = v_u_36(v181, v_u_158.Cooldown > 0 and v_u_28("wait", v_u_158.Cooldown) or v_u_28("falseNote"), {
		["size"] = 12,
		["color"] = nil,
		["wrap"] = true,
		["dim"] = nil,
		["auto"] = nil,
		["order"] = 9,
		["color"] = v_u_158.Cooldown > 0 and v_u_10.Warning or v_u_10.Subtle,
		["dim"] = UDim2.new(1, 0, 0, 0),
		["auto"] = Enum.AutomaticSize.Y
	})
	local v305 = {
		["BackgroundTransparency"] = 1,
		["Size"] = nil,
		["LayoutOrder"] = 10,
		["Size"] = UDim2.new(1, 0, 0, 40)
	}
	local v306 = Instance.new("Frame")
	for v307, v308 in pairs(v305) do
		v306[v307] = v308
	end
	v306.Parent = v181
	v_u_112(v306, v_u_28("cancel"), false, v_u_64, {
		["size"] = UDim2.new(0.38, -5, 1, 0)
	})
	v_u_112(v306, v_u_28("send"), true, function()
		-- upvalues: (ref) v_u_128, (copy) v_u_304
		v_u_128(v_u_304)
	end, {
		["size"] = UDim2.new(0.62, -5, 1, 0),
		["pos"] = UDim2.fromScale(1, 0),
		["anchor"] = Vector2.new(1, 0)
	})
end
local function v_u_316() -- name: open
	-- upvalues: (copy) v_u_37, (copy) v_u_7, (copy) v_u_61, (copy) v_u_28, (copy) v_u_10, (ref) v_u_25, (copy) v_u_24, (ref) v_u_309
	if v_u_37.open or v_u_37.busy then
		return
	else
		v_u_37.busy = true
		local v310 = v_u_7.InvokeServer
		local v311 = v_u_7
		local v312, v313 = pcall(v310, v311, "init")
		v_u_37.busy = false
		if v312 and type(v313) == "table" then
			v_u_25 = v_u_24()
			v_u_37.data = v313
			if v_u_37.target ~= 0 then
				local v314 = false
				for _, v315 in ipairs(v313.Players) do
					if v315.UserId ~= v_u_37.target then
						continue
					end
					v314 = true
				end
				if not v314 then
					v_u_37.target = 0
				end
			end
			v_u_37.query = ""
			v_u_37.open = true
			v_u_309()
		else
			v_u_61(v_u_28("failed"), v_u_10.Danger)
		end
	end
end
v8.OnClientEvent:Connect(function(p317, p318)
	-- upvalues: (copy) v_u_316, (ref) v_u_25, (copy) v_u_24, (copy) v_u_61, (copy) v_u_28, (copy) v_u_10
	if p317 == "open" then
		v_u_316()
	elseif p317 == "status" and (p318 == "Resolved" or p318 == "Dismissed") then
		v_u_25 = v_u_24()
		v_u_61(v_u_28("reviewed"), v_u_10.Success)
	end
end)
task.spawn(function()
	-- upvalues: (copy) v_u_4, (copy) v_u_9, (copy) v_u_316
	local v319 = v_u_4:WaitForChild("TextChatCommands", 10) or v_u_4:FindFirstChild("SideeyeCommands")
	if v319 then
		v319 = v319:WaitForChild("SideeyeReport", 10)
	end
	if v319 then
		v319.Triggered:Connect(function(p320)
			-- upvalues: (ref) v_u_9, (ref) v_u_316
			if p320 and p320.UserId == v_u_9.UserId then
				v_u_316()
			end
		end)
	end
end)
v3.InputBegan:Connect(function(p321)
	-- upvalues: (copy) v_u_37, (copy) v_u_64
	if v_u_37.open and p321.KeyCode == Enum.KeyCode.Escape then
		v_u_64()
	end
end)
local v322 = v_u_5.CurrentCamera
if v322 then
	v322:GetPropertyChangedSignal("ViewportSize"):Connect(v71)
end