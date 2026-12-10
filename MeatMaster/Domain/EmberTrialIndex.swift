import Foundation

enum EmberTrialIndex {
    static func competitions() -> [EmberCompetition] {
        [
            ironSkilletOpen(), provencalTable(), theTuscanFlame(), parrillaClassic(),
            misoMasters(), seoulGrillNight(), jaliscoAdoboCup(), casablancaCookOff(),
            theCedarGrill(), aegeanGrillCup(), tandoorInvitational(), chengduPepperCup(),
            havanaMojoOpen(), lyonnaiseService(), memphisSmokeMeet(), bangkokNightMarket(),
            normandyOrchardCup(), lisbonFlameCup(), sicilianCharcoalOpen(), burgundyBraiseCup(),
            crescentCitySear(), shanghaiRedBraise(), emilianSlowTable(), texasSmokehouseCup(),
            hanoiStreetGrill(), kingstonJerkFinals(), bosphorusKebabCup(), bavarianBrauhausBowl(),
            tehranSaffronCup(), santaFeMesaCup(), osakaTareCup(), northernMapleCup(),
            piedmontWineTable(), achioteCoastCup(), javaSatayStand(), manilaAdoboTrial(),
            basqueAsadorCup(), bretonHearthTrial(), malabarPepperCup(), addisSpiceTrial(),
            dublinStoutKitchen(), highlandHeatherCup(), viennaSchnitzelOpen(), danubePaprikaCup(),
            caucasusSkewerMeet(), limaAnticuchoCup(), montevideoParrilla(), rioChurrascoCup(),
            islandHuliGrill(), newEnglandMapleMeet(), catalanRomescoTable(), andalusianSherryCup(),
            welshValleyTable(), nordicBerryTrial(), copenhagenRoastCup(), capeSosatieOpen(),
            southernAlpsGrill(), adelaideShirazCup(), cretanHoneyTable(), straitsGingerCup(),
            cantonLacquerTrial(), chiangMaiGrill(), musicCityHeatMeet(), kyotoYuzuFinale(),
            thePeppercornCup(), theLavenderTerrace(), florentineGrillCup(), theGauchoPlate(),
            theTokyoCounter(), pearGlazeTrophy(), theGuajilloGrill(), theBrassTagine(),
            levantineTable(), theSouvlakiStand(), theCopperSkewer(), theWoksidePlate(),
            theCitrusPress(), theMustardPot(), theBarkCrown(), theCorianderRoot(),
            theCiderHouse(), thePiriPiriPlate(), theIslandBaste(), theCopperCocotte(),
            theCreoleSkillet(), theLacqueredBowl(), theSoffrittoPot(), theBrisketBlock(),
            theLemongrassCup(), thePimentoTrophy(), theCharcoalSkewer(), theMaltKettle(),
            theSumacGrill(), theGreenChileGrill(), theYakitoriCounter(), theBirchwoodPlate()
        ]
    }

    static func ironSkilletOpen() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-001", name: "Iron Skillet Open",
                         subtitle: "Serve Cast-Iron Ribeye with 72 points to take the service prize.",
                         recipeID: "cast-iron-ribeye", targetScore: 72, prize: 40)
    }

    static func provencalTable() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-002", name: "Provençal Table",
                         subtitle: "Serve Provençal Pork Loin with 75 points to take the service prize.",
                         recipeID: "provencal-pork-loin", targetScore: 75, prize: 50)
    }

    static func theTuscanFlame() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-003", name: "The Tuscan Flame",
                         subtitle: "Serve Tuscan Lamb Steaks with 78 points to take the service prize.",
                         recipeID: "tuscan-lamb-steaks", targetScore: 78, prize: 60)
    }

    static func parrillaClassic() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-004", name: "Parrilla Classic",
                         subtitle: "Serve Chimichurri Chicken Legs with 81 points to take the service prize.",
                         recipeID: "chimichurri-chicken-legs", targetScore: 81, prize: 70)
    }

    static func misoMasters() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-005", name: "Miso Masters",
                         subtitle: "Serve Miso Hanger Steak with 84 points to take the service prize.",
                         recipeID: "miso-hanger-steak", targetScore: 84, prize: 80)
    }

    static func seoulGrillNight() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-006", name: "Seoul Grill Night",
                         subtitle: "Serve Bulgogi Pork Shoulder with 87 points to take the service prize.",
                         recipeID: "bulgogi-pork-shoulder", targetScore: 87, prize: 90)
    }

    static func jaliscoAdoboCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-007", name: "Jalisco Adobo Cup",
                         subtitle: "Serve Red Adobo Lamb Shank with 72 points to take the service prize.",
                         recipeID: "red-adobo-lamb-shank", targetScore: 72, prize: 40)
    }

    static func casablancaCookOff() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-008", name: "Casablanca Cook-Off",
                         subtitle: "Serve Preserved Lemon Chicken with 75 points to take the service prize.",
                         recipeID: "preserved-lemon-chicken", targetScore: 75, prize: 50)
    }

    static func theCedarGrill() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-009", name: "The Cedar Grill",
                         subtitle: "Serve Seven-Spice Beef Skewers with 78 points to take the service prize.",
                         recipeID: "seven-spice-beef-skewers", targetScore: 78, prize: 60)
    }

    static func aegeanGrillCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-010", name: "Aegean Grill Cup",
                         subtitle: "Serve Pork Souvlaki with 81 points to take the service prize.",
                         recipeID: "pork-souvlaki", targetScore: 81, prize: 70)
    }

    static func tandoorInvitational() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-011", name: "Tandoor Invitational",
                         subtitle: "Serve Tandoori Lamb Chops with 84 points to take the service prize.",
                         recipeID: "tandoori-lamb-chops", targetScore: 84, prize: 80)
    }

    static func chengduPepperCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-012", name: "Chengdu Pepper Cup",
                         subtitle: "Serve Peppercorn Chicken Thighs with 87 points to take the service prize.",
                         recipeID: "peppercorn-chicken-thighs", targetScore: 87, prize: 90)
    }

    static func havanaMojoOpen() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-013", name: "Havana Mojo Open",
                         subtitle: "Serve Mojo Flat Iron with 72 points to take the service prize.",
                         recipeID: "mojo-flat-iron", targetScore: 72, prize: 40)
    }

    static func lyonnaiseService() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-014", name: "Lyonnaise Service",
                         subtitle: "Serve Creamy Dijon Tenderloin with 75 points to take the service prize.",
                         recipeID: "creamy-dijon-tenderloin", targetScore: 75, prize: 50)
    }

    static func memphisSmokeMeet() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-015", name: "Memphis Smoke Meet",
                         subtitle: "Serve Memphis Lamb Riblets with 78 points to take the service prize.",
                         recipeID: "memphis-lamb-riblets", targetScore: 78, prize: 60)
    }

    static func bangkokNightMarket() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-016", name: "Bangkok Night Market",
                         subtitle: "Serve Gai Yang Chicken with 81 points to take the service prize.",
                         recipeID: "gai-yang-chicken", targetScore: 81, prize: 70)
    }

    static func normandyOrchardCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-017", name: "Normandy Orchard Cup",
                         subtitle: "Serve Cider-Braised Beef Cheeks with 84 points to take the service prize.",
                         recipeID: "cider-braised-beef-cheeks", targetScore: 84, prize: 80)
    }

    static func lisbonFlameCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-018", name: "Lisbon Flame Cup",
                         subtitle: "Serve Lisbon Garlic Pork with 87 points to take the service prize.",
                         recipeID: "lisbon-garlic-pork", targetScore: 87, prize: 90)
    }

    static func sicilianCharcoalOpen() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-019", name: "Sicilian Charcoal Open",
                         subtitle: "Serve Orange-Zest Lamb Rack with 72 points to take the service prize.",
                         recipeID: "orange-zest-lamb-rack", targetScore: 72, prize: 40)
    }

    static func burgundyBraiseCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-020", name: "Burgundy Braise Cup",
                         subtitle: "Serve Coq au Vin with 75 points to take the service prize.",
                         recipeID: "coq-au-vin", targetScore: 75, prize: 50)
    }

    static func crescentCitySear() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-021", name: "Crescent City Sear",
                         subtitle: "Serve Blackened New York Strip with 78 points to take the service prize.",
                         recipeID: "blackened-new-york-strip", targetScore: 78, prize: 60)
    }

    static func shanghaiRedBraise() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-022", name: "Shanghai Red Braise",
                         subtitle: "Serve Shanghai Pork Belly with 81 points to take the service prize.",
                         recipeID: "shanghai-pork-belly", targetScore: 81, prize: 70)
    }

    static func emilianSlowTable() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-023", name: "Emilian Slow Table",
                         subtitle: "Serve Emilian Lamb Ragù with 84 points to take the service prize.",
                         recipeID: "emilian-lamb-ragu", targetScore: 84, prize: 80)
    }

    static func texasSmokehouseCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-024", name: "Texas Smokehouse Cup",
                         subtitle: "Serve Oak-Smoked Turkey Breast with 87 points to take the service prize.",
                         recipeID: "oak-smoked-turkey-breast", targetScore: 87, prize: 90)
    }

    static func hanoiStreetGrill() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-025", name: "Hanoi Street Grill",
                         subtitle: "Serve Lemongrass Beef Cubes with 72 points to take the service prize.",
                         recipeID: "lemongrass-beef-cubes", targetScore: 72, prize: 40)
    }

    static func kingstonJerkFinals() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-026", name: "Kingston Jerk Finals",
                         subtitle: "Serve Jerk Pork Shoulder with 75 points to take the service prize.",
                         recipeID: "jerk-pork-shoulder", targetScore: 75, prize: 50)
    }

    static func bosphorusKebabCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-027", name: "Bosphorus Kebab Cup",
                         subtitle: "Serve Urfa Lamb Kebab with 78 points to take the service prize.",
                         recipeID: "urfa-lamb-kebab", targetScore: 78, prize: 60)
    }

    static func bavarianBrauhausBowl() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-028", name: "Bavarian Brauhaus Bowl",
                         subtitle: "Serve Malt-Glazed Roast Duck with 81 points to take the service prize.",
                         recipeID: "malt-glazed-roast-duck", targetScore: 81, prize: 70)
    }

    static func tehranSaffronCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-029", name: "Tehran Saffron Cup",
                         subtitle: "Serve Saffron Beef Barg with 84 points to take the service prize.",
                         recipeID: "saffron-beef-barg", targetScore: 84, prize: 80)
    }

    static func santaFeMesaCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-030", name: "Santa Fe Mesa Cup",
                         subtitle: "Serve Santa Fe Pork Loin with 87 points to take the service prize.",
                         recipeID: "santa-fe-pork-loin", targetScore: 87, prize: 90)
    }

    static func osakaTareCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-031", name: "Osaka Tare Cup",
                         subtitle: "Serve Shichimi Lamb Cutlets with 72 points to take the service prize.",
                         recipeID: "shichimi-lamb-cutlets", targetScore: 72, prize: 40)
    }

    static func northernMapleCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-032", name: "Northern Maple Cup",
                         subtitle: "Serve Maple Turkey Breast with 75 points to take the service prize.",
                         recipeID: "maple-turkey-breast", targetScore: 75, prize: 50)
    }

    static func piedmontWineTable() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-033", name: "Piedmont Wine Table",
                         subtitle: "Serve Barolo Beef Chuck with 78 points to take the service prize.",
                         recipeID: "barolo-beef-chuck", targetScore: 78, prize: 60)
    }

    static func achioteCoastCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-034", name: "Achiote Coast Cup",
                         subtitle: "Serve Citrus Achiote Pork with 81 points to take the service prize.",
                         recipeID: "citrus-achiote-pork", targetScore: 81, prize: 70)
    }

    static func javaSatayStand() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-035", name: "Java Satay Stand",
                         subtitle: "Serve Lamb Satay Kecap with 84 points to take the service prize.",
                         recipeID: "lamb-satay-kecap", targetScore: 84, prize: 80)
    }

    static func manilaAdoboTrial() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-036", name: "Manila Adobo Trial",
                         subtitle: "Serve Chicken Adobo with 87 points to take the service prize.",
                         recipeID: "chicken-adobo", targetScore: 87, prize: 90)
    }

    static func basqueAsadorCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-037", name: "Basque Asador Cup",
                         subtitle: "Serve Basque Beef Txuleta with 72 points to take the service prize.",
                         recipeID: "basque-beef-txuleta", targetScore: 72, prize: 40)
    }

    static func bretonHearthTrial() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-038", name: "Breton Hearth Trial",
                         subtitle: "Serve Cider Butter Pork Chops with 75 points to take the service prize.",
                         recipeID: "cider-butter-pork-chops", targetScore: 75, prize: 50)
    }

    static func malabarPepperCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-039", name: "Malabar Pepper Cup",
                         subtitle: "Serve Coconut Lamb Curry with 78 points to take the service prize.",
                         recipeID: "coconut-lamb-curry", targetScore: 78, prize: 60)
    }

    static func addisSpiceTrial() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-040", name: "Addis Spice Trial",
                         subtitle: "Serve Berbere Chicken Stew with 81 points to take the service prize.",
                         recipeID: "berbere-chicken-stew", targetScore: 81, prize: 70)
    }

    static func dublinStoutKitchen() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-041", name: "Dublin Stout Kitchen",
                         subtitle: "Serve Stout Beef Shin with 84 points to take the service prize.",
                         recipeID: "stout-beef-shin", targetScore: 84, prize: 80)
    }

    static func highlandHeatherCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-042", name: "Highland Heather Cup",
                         subtitle: "Serve Whisky Pork Cutlets with 87 points to take the service prize.",
                         recipeID: "whisky-pork-cutlets", targetScore: 87, prize: 90)
    }

    static func viennaSchnitzelOpen() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-043", name: "Vienna Schnitzel Open",
                         subtitle: "Serve Lamb Cutlet Schnitzel with 72 points to take the service prize.",
                         recipeID: "lamb-cutlet-schnitzel", targetScore: 72, prize: 40)
    }

    static func danubePaprikaCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-044", name: "Danube Paprika Cup",
                         subtitle: "Serve Chicken Paprikash with 75 points to take the service prize.",
                         recipeID: "chicken-paprikash", targetScore: 75, prize: 50)
    }

    static func caucasusSkewerMeet() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-045", name: "Caucasus Skewer Meet",
                         subtitle: "Serve Georgian Beef Mtsvadi with 78 points to take the service prize.",
                         recipeID: "georgian-beef-mtsvadi", targetScore: 78, prize: 60)
    }

    static func limaAnticuchoCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-046", name: "Lima Anticucho Cup",
                         subtitle: "Serve Ají Panca Pork Skewers with 81 points to take the service prize.",
                         recipeID: "aji-panca-pork-skewers", targetScore: 81, prize: 70)
    }

    static func montevideoParrilla() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-047", name: "Montevideo Parrilla",
                         subtitle: "Serve Uruguayan Lamb Flank with 84 points to take the service prize.",
                         recipeID: "uruguayan-lamb-flank", targetScore: 84, prize: 80)
    }

    static func rioChurrascoCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-048", name: "Rio Churrasco Cup",
                         subtitle: "Serve Lime Chicken Hearts with 87 points to take the service prize.",
                         recipeID: "lime-chicken-hearts", targetScore: 87, prize: 90)
    }

    static func islandHuliGrill() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-049", name: "Island Huli Grill",
                         subtitle: "Serve Pineapple Beef Kabobs with 72 points to take the service prize.",
                         recipeID: "pineapple-beef-kabobs", targetScore: 72, prize: 40)
    }

    static func newEnglandMapleMeet() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-050", name: "New England Maple Meet",
                         subtitle: "Serve Maple Mustard Ham Steak with 75 points to take the service prize.",
                         recipeID: "maple-mustard-ham-steak", targetScore: 75, prize: 50)
    }

    static func catalanRomescoTable() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-051", name: "Catalan Romesco Table",
                         subtitle: "Serve Romesco Lamb Chops with 78 points to take the service prize.",
                         recipeID: "romesco-lamb-chops", targetScore: 78, prize: 60)
    }

    static func andalusianSherryCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-052", name: "Andalusian Sherry Cup",
                         subtitle: "Serve Sherry Garlic Chicken with 81 points to take the service prize.",
                         recipeID: "sherry-garlic-chicken", targetScore: 81, prize: 70)
    }

    static func welshValleyTable() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-053", name: "Welsh Valley Table",
                         subtitle: "Serve Welsh Braised Beef with 84 points to take the service prize.",
                         recipeID: "welsh-braised-beef", targetScore: 84, prize: 80)
    }

    static func nordicBerryTrial() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-054", name: "Nordic Berry Trial",
                         subtitle: "Serve Juniper Pork Loin with 87 points to take the service prize.",
                         recipeID: "juniper-pork-loin", targetScore: 87, prize: 90)
    }

    static func copenhagenRoastCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-055", name: "Copenhagen Roast Cup",
                         subtitle: "Serve Dill Lamb Shoulder with 72 points to take the service prize.",
                         recipeID: "dill-lamb-shoulder", targetScore: 72, prize: 40)
    }

    static func capeSosatieOpen() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-056", name: "Cape Sosatie Open",
                         subtitle: "Serve Apricot Chicken Sosaties with 75 points to take the service prize.",
                         recipeID: "apricot-chicken-sosaties", targetScore: 75, prize: 50)
    }

    static func southernAlpsGrill() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-057", name: "Southern Alps Grill",
                         subtitle: "Serve Manuka Beef Sirloin with 78 points to take the service prize.",
                         recipeID: "manuka-beef-sirloin", targetScore: 78, prize: 60)
    }

    static func adelaideShirazCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-058", name: "Adelaide Shiraz Cup",
                         subtitle: "Serve Myrtle Pork Tenderloin with 81 points to take the service prize.",
                         recipeID: "myrtle-pork-tenderloin", targetScore: 81, prize: 70)
    }

    static func cretanHoneyTable() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-059", name: "Cretan Honey Table",
                         subtitle: "Serve Cretan Honey Lamb Leg with 84 points to take the service prize.",
                         recipeID: "cretan-honey-lamb-leg", targetScore: 84, prize: 80)
    }

    static func straitsGingerCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-060", name: "Straits Ginger Cup",
                         subtitle: "Serve Hainanese Poached Chicken with 87 points to take the service prize.",
                         recipeID: "hainanese-poached-chicken", targetScore: 87, prize: 90)
    }

    static func cantonLacquerTrial() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-061", name: "Canton Lacquer Trial",
                         subtitle: "Serve Char Siu Beef Ribs with 72 points to take the service prize.",
                         recipeID: "char-siu-beef-ribs", targetScore: 72, prize: 40)
    }

    static func chiangMaiGrill() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-062", name: "Chiang Mai Grill",
                         subtitle: "Serve Herbal Sai Oua Patties with 75 points to take the service prize.",
                         recipeID: "herbal-sai-oua-patties", targetScore: 75, prize: 50)
    }

    static func musicCityHeatMeet() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-063", name: "Music City Heat Meet",
                         subtitle: "Serve Cayenne Lamb Cutlets with 78 points to take the service prize.",
                         recipeID: "cayenne-lamb-cutlets", targetScore: 78, prize: 60)
    }

    static func kyotoYuzuFinale() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-064", name: "Kyoto Yuzu Finale",
                         subtitle: "Serve Yuzu Miso Chicken with 81 points to take the service prize.",
                         recipeID: "yuzu-miso-chicken", targetScore: 81, prize: 70)
    }

    static func thePeppercornCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-065", name: "The Peppercorn Cup",
                         subtitle: "Serve Butter-Basted Lamb Loin with 86 points to take the mastery prize.",
                         recipeID: "butter-basted-lamb-loin", targetScore: 86, prize: 105)
    }

    static func theLavenderTerrace() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-066", name: "The Lavender Terrace",
                         subtitle: "Serve Farmhouse Herb Chicken with 88 points to take the mastery prize.",
                         recipeID: "farmhouse-herb-chicken", targetScore: 88, prize: 120)
    }

    static func florentineGrillCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-067", name: "Florentine Grill Cup",
                         subtitle: "Serve Florentine T-Bone with 90 points to take the mastery prize.",
                         recipeID: "florentine-t-bone", targetScore: 90, prize: 135)
    }

    static func theGauchoPlate() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-068", name: "The Gaucho Plate",
                         subtitle: "Serve Parrilla Pork Ribs with 92 points to take the mastery prize.",
                         recipeID: "parrilla-pork-ribs", targetScore: 92, prize: 150)
    }

    static func theTokyoCounter() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-069", name: "The Tokyo Counter",
                         subtitle: "Serve Sansho Lamb Chops with 94 points to take the mastery prize.",
                         recipeID: "sansho-lamb-chops", targetScore: 94, prize: 165)
    }

    static func pearGlazeTrophy() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-070", name: "Pear Glaze Trophy",
                         subtitle: "Serve Pear-Glazed Chicken with 86 points to take the mastery prize.",
                         recipeID: "pear-glazed-chicken", targetScore: 86, prize: 105)
    }

    static func theGuajilloGrill() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-071", name: "The Guajillo Grill",
                         subtitle: "Serve Adobo Flank Steak with 88 points to take the mastery prize.",
                         recipeID: "adobo-flank-steak", targetScore: 88, prize: 120)
    }

    static func theBrassTagine() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-072", name: "The Brass Tagine",
                         subtitle: "Serve Lemon-Cumin Pork Loin with 90 points to take the mastery prize.",
                         recipeID: "lemon-cumin-pork-loin", targetScore: 90, prize: 135)
    }

    static func levantineTable() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-073", name: "Levantine Table",
                         subtitle: "Serve Lebanese Lamb Kebabs with 92 points to take the mastery prize.",
                         recipeID: "lebanese-lamb-kebabs", targetScore: 92, prize: 150)
    }

    static func theSouvlakiStand() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-074", name: "The Souvlaki Stand",
                         subtitle: "Serve Lemon Chicken Souvlaki with 94 points to take the mastery prize.",
                         recipeID: "lemon-chicken-souvlaki", targetScore: 94, prize: 165)
    }

    static func theCopperSkewer() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-075", name: "The Copper Skewer",
                         subtitle: "Serve Tandoori Beef Tips with 86 points to take the mastery prize.",
                         recipeID: "tandoori-beef-tips", targetScore: 86, prize: 105)
    }

    static func theWoksidePlate() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-076", name: "The Wokside Plate",
                         subtitle: "Serve Black Vinegar Pork Ribs with 88 points to take the mastery prize.",
                         recipeID: "black-vinegar-pork-ribs", targetScore: 88, prize: 120)
    }

    static func theCitrusPress() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-077", name: "The Citrus Press",
                         subtitle: "Serve Sour Orange Lamb Chops with 90 points to take the mastery prize.",
                         recipeID: "sour-orange-lamb-chops", targetScore: 90, prize: 135)
    }

    static func theMustardPot() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-078", name: "The Mustard Pot",
                         subtitle: "Serve Tarragon Chicken Supreme with 92 points to take the mastery prize.",
                         recipeID: "tarragon-chicken-supreme", targetScore: 92, prize: 150)
    }

    static func theBarkCrown() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-079", name: "The Bark Crown",
                         subtitle: "Serve Memphis Beef Plate Ribs with 94 points to take the mastery prize.",
                         recipeID: "memphis-beef-plate-ribs", targetScore: 94, prize: 165)
    }

    static func theCorianderRoot() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-080", name: "The Coriander Root",
                         subtitle: "Serve Moo Ping Pork Skewers with 86 points to take the mastery prize.",
                         recipeID: "moo-ping-pork-skewers", targetScore: 86, prize: 105)
    }

    static func theCiderHouse() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-081", name: "The Cider House",
                         subtitle: "Serve Orchard Lamb Shoulder with 88 points to take the mastery prize.",
                         recipeID: "orchard-lamb-shoulder", targetScore: 88, prize: 120)
    }

    static func thePiriPiriPlate() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-082", name: "The Piri Piri Plate",
                         subtitle: "Serve Piri Piri Chicken with 90 points to take the mastery prize.",
                         recipeID: "piri-piri-chicken", targetScore: 90, prize: 135)
    }

    static func theIslandBaste() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-083", name: "The Island Baste",
                         subtitle: "Serve Salmoriglio Beef Tagliata with 92 points to take the mastery prize.",
                         recipeID: "salmoriglio-beef-tagliata", targetScore: 92, prize: 150)
    }

    static func theCopperCocotte() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-084", name: "The Copper Cocotte",
                         subtitle: "Serve Wine-Braised Pork Cheeks with 94 points to take the mastery prize.",
                         recipeID: "wine-braised-pork-cheeks", targetScore: 94, prize: 165)
    }

    static func theCreoleSkillet() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-085", name: "The Creole Skillet",
                         subtitle: "Serve Blackened Lamb Steaks with 86 points to take the mastery prize.",
                         recipeID: "blackened-lamb-steaks", targetScore: 86, prize: 105)
    }

    static func theLacqueredBowl() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-086", name: "The Lacquered Bowl",
                         subtitle: "Serve Soy-Braised Duck Legs with 88 points to take the mastery prize.",
                         recipeID: "soy-braised-duck-legs", targetScore: 88, prize: 120)
    }

    static func theSoffrittoPot() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-087", name: "The Soffritto Pot",
                         subtitle: "Serve Bolognese Beef Ragù with 90 points to take the mastery prize.",
                         recipeID: "bolognese-beef-ragu", targetScore: 90, prize: 135)
    }

    static func theBrisketBlock() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-088", name: "The Brisket Block",
                         subtitle: "Serve Texas Pulled Pork with 92 points to take the mastery prize.",
                         recipeID: "texas-pulled-pork", targetScore: 92, prize: 150)
    }

    static func theLemongrassCup() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-089", name: "The Lemongrass Cup",
                         subtitle: "Serve Turmeric Lamb Ribs with 94 points to take the mastery prize.",
                         recipeID: "turmeric-lamb-ribs", targetScore: 94, prize: 165)
    }

    static func thePimentoTrophy() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-090", name: "The Pimento Trophy",
                         subtitle: "Serve Jamaican Jerk Chicken with 86 points to take the mastery prize.",
                         recipeID: "jamaican-jerk-chicken", targetScore: 86, prize: 105)
    }

    static func theCharcoalSkewer() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-091", name: "The Charcoal Skewer",
                         subtitle: "Serve Istanbul Beef Shish with 88 points to take the mastery prize.",
                         recipeID: "istanbul-beef-shish", targetScore: 88, prize: 120)
    }

    static func theMaltKettle() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-092", name: "The Malt Kettle",
                         subtitle: "Serve Crisp Bavarian Pork Knuckle with 90 points to take the mastery prize.",
                         recipeID: "crisp-bavarian-pork-knuckle", targetScore: 90, prize: 135)
    }

    static func theSumacGrill() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-093", name: "The Sumac Grill",
                         subtitle: "Serve Persian Lamb Chops with 92 points to take the mastery prize.",
                         recipeID: "persian-lamb-chops", targetScore: 92, prize: 150)
    }

    static func theGreenChileGrill() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-094", name: "The Green Chile Grill",
                         subtitle: "Serve Green Chile Turkey Cutlets with 94 points to take the mastery prize.",
                         recipeID: "green-chile-turkey-cutlets", targetScore: 94, prize: 165)
    }

    static func theYakitoriCounter() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-095", name: "The Yakitori Counter",
                         subtitle: "Serve Teriyaki Beef Tips with 86 points to take the mastery prize.",
                         recipeID: "teriyaki-beef-tips", targetScore: 86, prize: 105)
    }

    static func theBirchwoodPlate() -> EmberCompetition {
        EmberCompetition(id: "mise-trial-096", name: "The Birchwood Plate",
                         subtitle: "Serve Maple Pork Tenderloin with 88 points to take the mastery prize.",
                         recipeID: "maple-pork-tenderloin", targetScore: 88, prize: 120)
    }
}
