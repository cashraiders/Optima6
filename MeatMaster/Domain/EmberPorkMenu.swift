import Foundation

enum EmberPorkMenu {
    static func bistroPorkChop() -> EmberRecipe {
        EmberRecipe(id: "bistro-pork-chop", name: "Bistro Pork Chop",
                    serviceNote: "A thick-cut chop with crisp golden edges and pepper-flecked butter.",
                    protein: .pork, method: .pan, targetTemperature: 64, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.garlicButter(), spiceProfile: EmberSeasoningBook.crackedPepper(),
                    ingredientID: "kampot-black-pepper", aging: "Short salt rest")
    }

    static func provencalPorkLoin() -> EmberRecipe {
        EmberRecipe(id: "provencal-pork-loin", name: "Provençal Pork Loin",
                    protein: .pork, method: .roast, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.provencalOliveOil(), spiceProfile: EmberSeasoningBook.provencalHerbs(),
                    ingredientID: "wild-winter-savory", aging: "Overnight salt")
    }

    static func fennelPorchetta() -> EmberRecipe {
        EmberRecipe(id: "fennel-porchetta", name: "Fennel Porchetta",
                    protein: .pork, method: .roast, targetTemperature: 73, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.tuscanRosemaryOil(), spiceProfile: EmberSeasoningBook.fennelPollenRub(),
                    ingredientID: "wild-fennel-pollen", aging: "Overnight salt")
    }

    static func parrillaPorkRibs() -> EmberRecipe {
        EmberRecipe(id: "parrilla-pork-ribs", name: "Parrilla Pork Ribs",
                    protein: .pork, method: .grill, targetTemperature: 88, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.parsleyChimichurri(), spiceProfile: EmberSeasoningBook.asadoSalt(),
                    ingredientID: "patagonian-flake-salt", aging: "Overnight salt")
    }

    static func misoPorkCollar() -> EmberRecipe {
        EmberRecipe(id: "miso-pork-collar", name: "Miso Pork Collar",
                    protein: .pork, method: .grill, targetTemperature: 70, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.whiteMisoGlaze(), spiceProfile: EmberSeasoningBook.toastedSansho(),
                    ingredientID: "fresh-sansho-berries", aging: "Short salt rest")
    }

    static func bulgogiPorkShoulder() -> EmberRecipe {
        EmberRecipe(id: "bulgogi-pork-shoulder", name: "Bulgogi Pork Shoulder",
                    protein: .pork, method: .griddle, targetTemperature: 68, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.pearBulgogi(), spiceProfile: EmberSeasoningBook.sesameScallionSalt(),
                    ingredientID: "perilla-seed-powder", aging: "Fresh cut")
    }

    static func guajilloPorkShoulder() -> EmberRecipe {
        EmberRecipe(id: "guajillo-pork-shoulder", name: "Guajillo Pork Shoulder",
                    protein: .pork, method: .braise, targetTemperature: 93, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.guajilloAdobo(), spiceProfile: EmberSeasoningBook.toastedCumin(),
                    ingredientID: "smoked-pasilla-chile", aging: "Overnight salt")
    }

    static func lemonCuminPorkLoin() -> EmberRecipe {
        EmberRecipe(id: "lemon-cumin-pork-loin", name: "Lemon-Cumin Pork Loin",
                    protein: .pork, method: .roast, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.preservedLemon(), spiceProfile: EmberSeasoningBook.rasElHanout(),
                    ingredientID: "moroccan-preserved-lemon", aging: "Short salt rest")
    }

    static func garlicPorkMedallions() -> EmberRecipe {
        EmberRecipe(id: "garlic-pork-medallions", name: "Garlic Pork Medallions",
                    protein: .pork, method: .pan, targetTemperature: 65, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.lemonToum(), spiceProfile: EmberSeasoningBook.lebaneseSevenSpice(),
                    ingredientID: "lebanese-allspice", aging: "Short salt rest")
    }

    static func porkSouvlaki() -> EmberRecipe {
        EmberRecipe(id: "pork-souvlaki", name: "Pork Souvlaki",
                    protein: .pork, method: .grill, targetTemperature: 65, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.greekYogurt(), spiceProfile: EmberSeasoningBook.aegeanOregano(),
                    ingredientID: "mountain-oregano", aging: "Short salt rest")
    }

    static func tandooriPorkChops() -> EmberRecipe {
        EmberRecipe(id: "tandoori-pork-chops", name: "Tandoori Pork Chops",
                    protein: .pork, method: .broil, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.tandooriYogurt(), spiceProfile: EmberSeasoningBook.kashmiriMasala(),
                    ingredientID: "kashmiri-chilli", aging: "Short salt rest")
    }

    static func blackVinegarPorkRibs() -> EmberRecipe {
        EmberRecipe(id: "black-vinegar-pork-ribs", name: "Black Vinegar Pork Ribs",
                    protein: .pork, method: .braise, targetTemperature: 92, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.chinkiangSoy(), spiceProfile: EmberSeasoningBook.malaPepper(),
                    ingredientID: "green-sichuan-pepper", aging: "Short salt rest")
    }

    static func citrusLechon() -> EmberRecipe {
        EmberRecipe(id: "citrus-lechon", name: "Citrus Lechón",
                    protein: .pork, method: .roast, targetTemperature: 91, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.sourOrangeMojo(), spiceProfile: EmberSeasoningBook.cubanOregano(),
                    ingredientID: "seville-orange-juice", aging: "Overnight brine")
    }

    static func creamyDijonTenderloin() -> EmberRecipe {
        EmberRecipe(id: "creamy-dijon-tenderloin", name: "Creamy Dijon Tenderloin",
                    protein: .pork, method: .pan, targetTemperature: 64, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.dijonCream(), spiceProfile: EmberSeasoningBook.tarragonPepper(),
                    ingredientID: "green-peppercorns", aging: "Short salt rest")
    }

    static func dryRubStLouisRibs() -> EmberRecipe {
        EmberRecipe(id: "dry-rub-st-louis-ribs", name: "Dry-Rub St. Louis Ribs",
                    protein: .pork, method: .smoke, targetTemperature: 94, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.ciderMop(), spiceProfile: EmberSeasoningBook.memphisDryRub(),
                    ingredientID: "hickory-smoked-paprika", aging: "Overnight salt")
    }

    static func mooPingPorkSkewers() -> EmberRecipe {
        EmberRecipe(id: "moo-ping-pork-skewers", name: "Moo Ping Pork Skewers",
                    protein: .pork, method: .grill, targetTemperature: 67, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.fishSauceCaramel(), spiceProfile: EmberSeasoningBook.corianderRootRub(),
                    ingredientID: "palm-sugar-syrup", aging: "Short salt rest")
    }

    static func normandyApplePork() -> EmberRecipe {
        EmberRecipe(id: "normandy-apple-pork", name: "Normandy Apple Pork",
                    protein: .pork, method: .pan, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.appleCiderCream(), spiceProfile: EmberSeasoningBook.orchardThyme(),
                    ingredientID: "pommeau-reduction", aging: "Short salt rest")
    }

    static func lisbonGarlicPork() -> EmberRecipe {
        EmberRecipe(id: "lisbon-garlic-pork", name: "Lisbon Garlic Pork",
                    protein: .pork, method: .griddle, targetTemperature: 66, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.piriPiriOil(), spiceProfile: EmberSeasoningBook.bayLeafDust(),
                    ingredientID: "african-birds-eye-chilli", aging: "Short salt rest")
    }

    static func sicilianPorkSpiedini() -> EmberRecipe {
        EmberRecipe(id: "sicilian-pork-spiedini", name: "Sicilian Pork Spiedini",
                    protein: .pork, method: .grill, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.salmoriglio(), spiceProfile: EmberSeasoningBook.sicilianOrangeSalt(),
                    ingredientID: "blood-orange-zest", aging: "Short salt rest")
    }

    static func wineBraisedPorkCheeks() -> EmberRecipe {
        EmberRecipe(id: "wine-braised-pork-cheeks", name: "Wine-Braised Pork Cheeks",
                    protein: .pork, method: .braise, targetTemperature: 94, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.redWineReduction(), spiceProfile: EmberSeasoningBook.bouquetGarniRub(),
                    ingredientID: "burgundy-verjus", aging: "Overnight salt")
    }

    static func creoleMustardPork() -> EmberRecipe {
        EmberRecipe(id: "creole-mustard-pork", name: "Creole Mustard Pork",
                    protein: .pork, method: .roast, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.creoleMustard(), spiceProfile: EmberSeasoningBook.blackeningSpice(),
                    ingredientID: "file-powder", aging: "Overnight salt")
    }

    static func shanghaiPorkBelly() -> EmberRecipe {
        EmberRecipe(id: "shanghai-pork-belly", name: "Shanghai Pork Belly",
                    protein: .pork, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.redCookingSoy(), spiceProfile: EmberSeasoningBook.starAniseDust(),
                    ingredientID: "aged-shaoxing-wine", aging: "Short salt rest")
    }

    static func milkBraisedPorkLoin() -> EmberRecipe {
        EmberRecipe(id: "milk-braised-pork-loin", name: "Milk-Braised Pork Loin",
                    protein: .pork, method: .braise, targetTemperature: 78, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.whiteWineSoffritto(), spiceProfile: EmberSeasoningBook.nutmegSage(),
                    ingredientID: "whole-mace-blades", aging: "Overnight brine")
    }

    static func texasPulledPork() -> EmberRecipe {
        EmberRecipe(id: "texas-pulled-pork", name: "Texas Pulled Pork",
                    protein: .pork, method: .smoke, targetTemperature: 94, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.beefStockMop(), spiceProfile: EmberSeasoningBook.saltAndPepperBark(),
                    ingredientID: "mesquite-smoked-salt", aging: "Overnight salt")
    }

    static func hanoiGrilledPork() -> EmberRecipe {
        EmberRecipe(id: "hanoi-grilled-pork", name: "Hanoi Grilled Pork",
                    protein: .pork, method: .grill, targetTemperature: 66, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.lemongrassFishSauce(), spiceProfile: EmberSeasoningBook.turmericShallot(),
                    ingredientID: "phu-quoc-pepper", aging: "Short salt rest")
    }

    static func jerkPorkShoulder() -> EmberRecipe {
        EmberRecipe(id: "jerk-pork-shoulder", name: "Jerk Pork Shoulder",
                    protein: .pork, method: .smoke, targetTemperature: 93, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.scallionJerkPaste(), spiceProfile: EmberSeasoningBook.pimentoJerkSpice(),
                    ingredientID: "pimento-wood-salt", aging: "Overnight salt")
    }

    static func onionYogurtPorkSkewers() -> EmberRecipe {
        EmberRecipe(id: "onion-yogurt-pork-skewers", name: "Onion-Yogurt Pork Skewers",
                    protein: .pork, method: .grill, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.onionYogurt(), spiceProfile: EmberSeasoningBook.urfaChilli(),
                    ingredientID: "urfa-biber", aging: "Short salt rest")
    }

    static func crispBavarianPorkKnuckle() -> EmberRecipe {
        EmberRecipe(id: "crisp-bavarian-pork-knuckle", name: "Crisp Bavarian Pork Knuckle",
                    protein: .pork, method: .roast, targetTemperature: 92, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.darkLager(), spiceProfile: EmberSeasoningBook.carawaySalt(),
                    ingredientID: "bavarian-malt-extract", aging: "Overnight brine")
    }

    static func sumacPorkStrips() -> EmberRecipe {
        EmberRecipe(id: "sumac-pork-strips", name: "Sumac Pork Strips",
                    protein: .pork, method: .griddle, targetTemperature: 66, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.saffronLemon(), spiceProfile: EmberSeasoningBook.sumacDust(),
                    ingredientID: "saffron-threads", aging: "Short salt rest")
    }

    static func santaFePorkLoin() -> EmberRecipe {
        EmberRecipe(id: "santa-fe-pork-loin", name: "Santa Fe Pork Loin",
                    protein: .pork, method: .roast, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.greenChileButtermilk(), spiceProfile: EmberSeasoningBook.blueCornSpice(),
                    ingredientID: "hatch-green-chile", aging: "Overnight brine")
    }

    static func tarePorkBellySkewers() -> EmberRecipe {
        EmberRecipe(id: "tare-pork-belly-skewers", name: "Tare Pork Belly Skewers",
                    protein: .pork, method: .grill, targetTemperature: 75, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.teriyakiTare(), spiceProfile: EmberSeasoningBook.shichimiBlend(),
                    ingredientID: "sudachi-peel", aging: "Short salt rest")
    }

    static func maplePorkTenderloin() -> EmberRecipe {
        EmberRecipe(id: "maple-pork-tenderloin", name: "Maple Pork Tenderloin",
                    protein: .pork, method: .roast, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.mapleJuniper(), spiceProfile: EmberSeasoningBook.maplePepper(),
                    ingredientID: "birch-syrup", aging: "Overnight brine")
    }

    static func hazelnutPorkFillet() -> EmberRecipe {
        EmberRecipe(id: "hazelnut-pork-fillet", name: "Hazelnut Pork Fillet",
                    protein: .pork, method: .roast, targetTemperature: 64, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.baroloWine(), spiceProfile: EmberSeasoningBook.rosemaryJuniper(),
                    ingredientID: "piedmont-hazelnuts", aging: "Short salt rest")
    }

    static func citrusAchiotePork() -> EmberRecipe {
        EmberRecipe(id: "citrus-achiote-pork", name: "Citrus Achiote Pork",
                    protein: .pork, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.orangeAchiote(), spiceProfile: EmberSeasoningBook.mexicanEpazote(),
                    ingredientID: "annatto-seed-oil", aging: "Short salt rest")
    }

    static func sweetSoyPorkSatay() -> EmberRecipe {
        EmberRecipe(id: "sweet-soy-pork-satay", name: "Sweet Soy Pork Satay",
                    protein: .pork, method: .grill, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.kecapManisGlaze(), spiceProfile: EmberSeasoningBook.corianderPeanutRub(),
                    ingredientID: "candlenut-paste", aging: "Short salt rest")
    }

    static func porkBellyAdobo() -> EmberRecipe {
        EmberRecipe(id: "pork-belly-adobo", name: "Pork Belly Adobo",
                    protein: .pork, method: .braise, targetTemperature: 91, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.caneVinegarSoy(), spiceProfile: EmberSeasoningBook.garlicBaySalt(),
                    ingredientID: "coconut-vinegar", aging: "Short salt rest")
    }

    static func basquePorkPresa() -> EmberRecipe {
        EmberRecipe(id: "basque-pork-presa", name: "Basque Pork Presa",
                    protein: .pork, method: .grill, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.txakoliGarlic(), spiceProfile: EmberSeasoningBook.espelettePepper(),
                    ingredientID: "piment-despelette", aging: "Short salt rest")
    }

    static func ciderButterPorkChops() -> EmberRecipe {
        EmberRecipe(id: "cider-butter-pork-chops", name: "Cider Butter Pork Chops",
                    protein: .pork, method: .pan, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.saltedCiderButter(), spiceProfile: EmberSeasoningBook.buckwheatPepper(),
                    ingredientID: "buckwheat-groats", aging: "Overnight brine")
    }

    static func tamarindPorkShoulder() -> EmberRecipe {
        EmberRecipe(id: "tamarind-pork-shoulder", name: "Tamarind Pork Shoulder",
                    protein: .pork, method: .braise, targetTemperature: 93, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.coconutTamarind(), spiceProfile: EmberSeasoningBook.curryLeafPepper(),
                    ingredientID: "malabar-black-pepper", aging: "Short salt rest")
    }

    static func berberePorkMedallions() -> EmberRecipe {
        EmberRecipe(id: "berbere-pork-medallions", name: "Berbere Pork Medallions",
                    protein: .pork, method: .pan, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.spicedClarifiedButter(), spiceProfile: EmberSeasoningBook.berbereSpice(),
                    ingredientID: "ethiopian-korarima", aging: "Short salt rest")
    }

    static func stoutGlazedPorkRibs() -> EmberRecipe {
        EmberRecipe(id: "stout-glazed-pork-ribs", name: "Stout-Glazed Pork Ribs",
                    protein: .pork, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.irishStout(), spiceProfile: EmberSeasoningBook.heatherThyme(),
                    ingredientID: "barrel-aged-malt-vinegar", aging: "Overnight salt")
    }

    static func whiskyPorkCutlets() -> EmberRecipe {
        EmberRecipe(id: "whisky-pork-cutlets", name: "Whisky Pork Cutlets",
                    protein: .pork, method: .pan, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.whiskyHoney(), spiceProfile: EmberSeasoningBook.heatherPepper(),
                    ingredientID: "heather-honey", aging: "Overnight brine")
    }

    static func porkSchnitzel() -> EmberRecipe {
        EmberRecipe(id: "pork-schnitzel", name: "Pork Schnitzel",
                    protein: .pork, method: .pan, targetTemperature: 66, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.lemonEggWash(), spiceProfile: EmberSeasoningBook.goldenBreadCrumb(),
                    ingredientID: "pumpkin-seed-crumb", aging: "Fresh cut")
    }

    static func paprikaPorkPorkolt() -> EmberRecipe {
        EmberRecipe(id: "paprika-pork-porkolt", name: "Paprika Pork Pörkölt",
                    protein: .pork, method: .braise, targetTemperature: 91, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.paprikaSourCream(), spiceProfile: EmberSeasoningBook.carawayPaprika(),
                    ingredientID: "hungarian-rose-paprika", aging: "Short salt rest")
    }

    static func pomegranatePorkMtsvadi() -> EmberRecipe {
        EmberRecipe(id: "pomegranate-pork-mtsvadi", name: "Pomegranate Pork Mtsvadi",
                    protein: .pork, method: .grill, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pomegranateOnion(), spiceProfile: EmberSeasoningBook.blueFenugreek(),
                    ingredientID: "blue-fenugreek-seed", aging: "Short salt rest")
    }

    static func ajiPancaPorkSkewers() -> EmberRecipe {
        EmberRecipe(id: "aji-panca-pork-skewers", name: "Ají Panca Pork Skewers",
                    protein: .pork, method: .grill, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.ajiPancaPaste(), spiceProfile: EmberSeasoningBook.andeanCumin(),
                    ingredientID: "aji-amarillo-paste", aging: "Short salt rest")
    }

    static func garlicPorkMatambre() -> EmberRecipe {
        EmberRecipe(id: "garlic-pork-matambre", name: "Garlic Pork Matambre",
                    protein: .pork, method: .grill, targetTemperature: 68, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.garlicParsleyOil(), spiceProfile: EmberSeasoningBook.coastalFlakeSalt(),
                    ingredientID: "hand-raked-sea-salt", aging: "Short salt rest")
    }

    static func brazilianPorkLoin() -> EmberRecipe {
        EmberRecipe(id: "brazilian-pork-loin", name: "Brazilian Pork Loin",
                    protein: .pork, method: .grill, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.limeCachaca(), spiceProfile: EmberSeasoningBook.churrascoGarlicSalt(),
                    ingredientID: "roasted-cassava-crumb", aging: "Overnight brine")
    }

    static func shoyuPorkCollar() -> EmberRecipe {
        EmberRecipe(id: "shoyu-pork-collar", name: "Shoyu Pork Collar",
                    protein: .pork, method: .smoke, targetTemperature: 91, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.pineappleShoyu(), spiceProfile: EmberSeasoningBook.gingerSeaSalt(),
                    ingredientID: "molasses-pineapple-syrup", aging: "Overnight salt")
    }

    static func mapleMustardHamSteak() -> EmberRecipe {
        EmberRecipe(id: "maple-mustard-ham-steak", name: "Maple Mustard Ham Steak",
                    protein: .pork, method: .griddle, targetTemperature: 66, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.mapleMustard(), spiceProfile: EmberSeasoningBook.celerySeedPepper(),
                    ingredientID: "maple-sugar-flakes", aging: "Short salt rest")
    }

    static func almondPorkTenderloin() -> EmberRecipe {
        EmberRecipe(id: "almond-pork-tenderloin", name: "Almond Pork Tenderloin",
                    protein: .pork, method: .roast, targetTemperature: 64, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.romescoOil(), spiceProfile: EmberSeasoningBook.marconaAlmondCrust(),
                    ingredientID: "marcona-almonds", aging: "Short salt rest")
    }

    static func iberianPorkSecreto() -> EmberRecipe {
        EmberRecipe(id: "iberian-pork-secreto", name: "Iberian Pork Secreto",
                    protein: .pork, method: .grill, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.sherryGarlic(), spiceProfile: EmberSeasoningBook.smokedSweetPaprika(),
                    ingredientID: "jerez-sherry-vinegar", aging: "Short salt rest")
    }

    static func leekPorkLoin() -> EmberRecipe {
        EmberRecipe(id: "leek-pork-loin", name: "Leek Pork Loin",
                    protein: .pork, method: .roast, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.leekButtermilk(), spiceProfile: EmberSeasoningBook.mustardLeekSalt(),
                    ingredientID: "anglesey-sea-salt", aging: "Overnight brine")
    }

    static func juniperPorkLoin() -> EmberRecipe {
        EmberRecipe(id: "juniper-pork-loin", name: "Juniper Pork Loin",
                    protein: .pork, method: .roast, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.lingonberryGlaze(), spiceProfile: EmberSeasoningBook.dillJuniper(),
                    ingredientID: "wild-lingonberry-preserve", aging: "Overnight salt")
    }

    static func danishCracklingPork() -> EmberRecipe {
        EmberRecipe(id: "danish-crackling-pork", name: "Danish Crackling Pork",
                    protein: .pork, method: .roast, targetTemperature: 69, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.brownAleMustard(), spiceProfile: EmberSeasoningBook.dillSeedSalt(),
                    ingredientID: "smoked-dill-salt", aging: "Overnight salt")
    }

    static func apricotPorkSosaties() -> EmberRecipe {
        EmberRecipe(id: "apricot-pork-sosaties", name: "Apricot Pork Sosaties",
                    protein: .pork, method: .grill, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.apricotCurryGlaze(), spiceProfile: EmberSeasoningBook.capeMasala(),
                    ingredientID: "cape-apricot-preserve", aging: "Short salt rest")
    }

    static func manukaPorkChops() -> EmberRecipe {
        EmberRecipe(id: "manuka-pork-chops", name: "Manuka Pork Chops",
                    protein: .pork, method: .pan, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.manukaMustard(), spiceProfile: EmberSeasoningBook.horopitoPepper(),
                    ingredientID: "horopito-leaf", aging: "Overnight brine")
    }

    static func myrtlePorkTenderloin() -> EmberRecipe {
        EmberRecipe(id: "myrtle-pork-tenderloin", name: "Myrtle Pork Tenderloin",
                    protein: .pork, method: .roast, targetTemperature: 64, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.shirazShallot(), spiceProfile: EmberSeasoningBook.lemonMyrtleSalt(),
                    ingredientID: "lemon-myrtle-leaf", aging: "Short salt rest")
    }

    static func thymeHoneyPorkSteaks() -> EmberRecipe {
        EmberRecipe(id: "thyme-honey-pork-steaks", name: "Thyme Honey Pork Steaks",
                    protein: .pork, method: .grill, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.thymeHoneyLemon(), spiceProfile: EmberSeasoningBook.cretanMarjoram(),
                    ingredientID: "cretan-thyme-honey", aging: "Short salt rest")
    }

    static func gingerOilPorkCollar() -> EmberRecipe {
        EmberRecipe(id: "ginger-oil-pork-collar", name: "Ginger Oil Pork Collar",
                    protein: .pork, method: .poach, targetTemperature: 73, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.hainanGingerOil(), spiceProfile: EmberSeasoningBook.whitePepperSalt(),
                    ingredientID: "muntok-white-pepper", aging: "Overnight brine")
    }

    static func cantoneseCharSiu() -> EmberRecipe {
        EmberRecipe(id: "cantonese-char-siu", name: "Cantonese Char Siu",
                    protein: .pork, method: .roast, targetTemperature: 71, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.charSiuGlaze(), spiceProfile: EmberSeasoningBook.fiveSpicePowder(),
                    ingredientID: "red-fermented-bean-curd", aging: "Short salt rest")
    }

    static func herbalSaiOuaPatties() -> EmberRecipe {
        EmberRecipe(id: "herbal-sai-oua-patties", name: "Herbal Sai Oua Patties",
                    protein: .pork, method: .griddle, targetTemperature: 72, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.northernCurryPaste(), spiceProfile: EmberSeasoningBook.roastedRicePowder(),
                    ingredientID: "makrut-lime-rind", aging: "Fresh cut")
    }

    static func hotPorkCutlet() -> EmberRecipe {
        EmberRecipe(id: "hot-pork-cutlet", name: "Hot Pork Cutlet",
                    protein: .pork, method: .pan, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pickleButtermilk(), spiceProfile: EmberSeasoningBook.cayenneCrust(),
                    ingredientID: "aged-cayenne-flakes", aging: "Overnight brine")
    }

    static func kyotoMisoPork() -> EmberRecipe {
        EmberRecipe(id: "kyoto-miso-pork", name: "Kyoto Miso Pork",
                    protein: .pork, method: .broil, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.saikyoMiso(), spiceProfile: EmberSeasoningBook.yuzuSesame(),
                    ingredientID: "yuzu-kosho", aging: "Short salt rest")
    }

    static func blackVinegarPorkChop() -> EmberRecipe {
        EmberRecipe(id: "black-vinegar-pork-chop", name: "Black Vinegar Pork Chop",
                    protein: .pork, method: .pan, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.blackVinegarGarlic(), spiceProfile: EmberSeasoningBook.xianCuminChilli(),
                    ingredientID: "wild-cumin-seed", aging: "Short salt rest")
    }

    static func czechRoastPorkNeck() -> EmberRecipe {
        EmberRecipe(id: "czech-roast-pork-neck", name: "Czech Roast Pork Neck",
                    protein: .pork, method: .roast, targetTemperature: 89, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pilsnerOnion(), spiceProfile: EmberSeasoningBook.bohemianMarjoram(),
                    ingredientID: "czech-caraway-seed", aging: "Overnight salt")
    }

    static func greenHerbPorkSkewers() -> EmberRecipe {
        EmberRecipe(id: "green-herb-pork-skewers", name: "Green Herb Pork Skewers",
                    protein: .pork, method: .grill, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.chermoula(), spiceProfile: EmberSeasoningBook.chermoulaCumin(),
                    ingredientID: "argan-culinary-oil", aging: "Short salt rest")
    }

    static func dijonPorkRibRoast() -> EmberRecipe {
        EmberRecipe(id: "dijon-pork-rib-roast", name: "Dijon Pork Rib Roast",
                    protein: .pork, method: .roast, targetTemperature: 66, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.grainMustardVerjus(), spiceProfile: EmberSeasoningBook.mustardSeedCrumb(),
                    ingredientID: "brown-mustard-seeds", aging: "Overnight brine")
    }

    static func islandCoconutPork() -> EmberRecipe {
        EmberRecipe(id: "island-coconut-pork", name: "Island Coconut Pork",
                    protein: .pork, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.limeCoconutCream(), spiceProfile: EmberSeasoningBook.toastedCoconutSalt(),
                    ingredientID: "tahitian-vanilla-salt", aging: "Short salt rest")
    }

    static func sardinianRoastPork() -> EmberRecipe {
        EmberRecipe(id: "sardinian-roast-pork", name: "Sardinian Roast Pork",
                    protein: .pork, method: .roast, targetTemperature: 89, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.myrtleOliveOil(), spiceProfile: EmberSeasoningBook.sardinianFennelSalt(),
                    ingredientID: "myrtle-berries", aging: "Overnight salt")
    }

    static func ajiPorkRibs() -> EmberRecipe {
        EmberRecipe(id: "aji-pork-ribs", name: "Ají Pork Ribs",
                    protein: .pork, method: .grill, targetTemperature: 90, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.salsaCriolla(), spiceProfile: EmberSeasoningBook.ajiMolido(),
                    ingredientID: "calchaqui-paprika", aging: "Overnight salt")
    }

    static func perryPorkBelly() -> EmberRecipe {
        EmberRecipe(id: "perry-pork-belly", name: "Perry Pork Belly",
                    protein: .pork, method: .roast, targetTemperature: 92, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.pearCiderGlaze(), spiceProfile: EmberSeasoningBook.sageAndCelerySalt(),
                    ingredientID: "perry-vinegar", aging: "Overnight salt")
    }
}
