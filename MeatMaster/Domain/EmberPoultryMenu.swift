import Foundation

enum EmberPoultryMenu {
    static func goldenBistroChicken() -> EmberRecipe {
        EmberRecipe(id: "golden-bistro-chicken", name: "Golden Bistro Chicken",
                    serviceNote: "A golden roast with garlic butter tucked beneath the skin.",
                    protein: .poultry, method: .roast, targetTemperature: 74, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.garlicButter(), spiceProfile: EmberSeasoningBook.crackedPepper(),
                    ingredientID: "kampot-black-pepper", aging: "Overnight brine")
    }

    static func farmhouseHerbChicken() -> EmberRecipe {
        EmberRecipe(id: "farmhouse-herb-chicken", name: "Farmhouse Herb Chicken",
                    protein: .poultry, method: .roast, targetTemperature: 75, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.provencalOliveOil(), spiceProfile: EmberSeasoningBook.provencalHerbs(),
                    ingredientID: "wild-winter-savory", aging: "Overnight salt")
    }

    static func rosemaryBrickChicken() -> EmberRecipe {
        EmberRecipe(id: "rosemary-brick-chicken", name: "Rosemary Brick Chicken",
                    protein: .poultry, method: .griddle, targetTemperature: 75, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.tuscanRosemaryOil(), spiceProfile: EmberSeasoningBook.fennelPollenRub(),
                    ingredientID: "wild-fennel-pollen", aging: "Overnight salt")
    }

    static func chimichurriChickenLegs() -> EmberRecipe {
        EmberRecipe(id: "chimichurri-chicken-legs", name: "Chimichurri Chicken Legs",
                    protein: .poultry, method: .grill, targetTemperature: 79, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.parsleyChimichurri(), spiceProfile: EmberSeasoningBook.asadoSalt(),
                    ingredientID: "patagonian-flake-salt", aging: "Short salt rest")
    }

    static func whiteMisoChicken() -> EmberRecipe {
        EmberRecipe(id: "white-miso-chicken", name: "White Miso Chicken",
                    protein: .poultry, method: .broil, targetTemperature: 76, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.whiteMisoGlaze(), spiceProfile: EmberSeasoningBook.toastedSansho(),
                    ingredientID: "fresh-sansho-berries", aging: "Short salt rest")
    }

    static func pearGlazedChicken() -> EmberRecipe {
        EmberRecipe(id: "pear-glazed-chicken", name: "Pear-Glazed Chicken",
                    protein: .poultry, method: .griddle, targetTemperature: 74, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.pearBulgogi(), spiceProfile: EmberSeasoningBook.sesameScallionSalt(),
                    ingredientID: "perilla-seed-powder", aging: "Fresh cut")
    }

    static func adoboChickenThighs() -> EmberRecipe {
        EmberRecipe(id: "adobo-chicken-thighs", name: "Adobo Chicken Thighs",
                    protein: .poultry, method: .grill, targetTemperature: 78, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.guajilloAdobo(), spiceProfile: EmberSeasoningBook.toastedCumin(),
                    ingredientID: "smoked-pasilla-chile", aging: "Short salt rest")
    }

    static func preservedLemonChicken() -> EmberRecipe {
        EmberRecipe(id: "preserved-lemon-chicken", name: "Preserved Lemon Chicken",
                    protein: .poultry, method: .braise, targetTemperature: 82, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.preservedLemon(), spiceProfile: EmberSeasoningBook.rasElHanout(),
                    ingredientID: "moroccan-preserved-lemon", aging: "Short salt rest")
    }

    static func toumChickenSkewers() -> EmberRecipe {
        EmberRecipe(id: "toum-chicken-skewers", name: "Toum Chicken Skewers",
                    protein: .poultry, method: .grill, targetTemperature: 75, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.lemonToum(), spiceProfile: EmberSeasoningBook.lebaneseSevenSpice(),
                    ingredientID: "lebanese-allspice", aging: "Short salt rest")
    }

    static func lemonChickenSouvlaki() -> EmberRecipe {
        EmberRecipe(id: "lemon-chicken-souvlaki", name: "Lemon Chicken Souvlaki",
                    protein: .poultry, method: .grill, targetTemperature: 75, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.greekYogurt(), spiceProfile: EmberSeasoningBook.aegeanOregano(),
                    ingredientID: "mountain-oregano", aging: "Short salt rest")
    }

    static func tandooriChickenLegs() -> EmberRecipe {
        EmberRecipe(id: "tandoori-chicken-legs", name: "Tandoori Chicken Legs",
                    protein: .poultry, method: .broil, targetTemperature: 79, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.tandooriYogurt(), spiceProfile: EmberSeasoningBook.kashmiriMasala(),
                    ingredientID: "kashmiri-chilli", aging: "Short salt rest")
    }

    static func peppercornChickenThighs() -> EmberRecipe {
        EmberRecipe(id: "peppercorn-chicken-thighs", name: "Peppercorn Chicken Thighs",
                    protein: .poultry, method: .griddle, targetTemperature: 77, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.chinkiangSoy(), spiceProfile: EmberSeasoningBook.malaPepper(),
                    ingredientID: "green-sichuan-pepper", aging: "Short salt rest")
    }

    static func mojoChickenQuarters() -> EmberRecipe {
        EmberRecipe(id: "mojo-chicken-quarters", name: "Mojo Chicken Quarters",
                    protein: .poultry, method: .roast, targetTemperature: 79, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.sourOrangeMojo(), spiceProfile: EmberSeasoningBook.cubanOregano(),
                    ingredientID: "seville-orange-juice", aging: "Overnight brine")
    }

    static func tarragonChickenSupreme() -> EmberRecipe {
        EmberRecipe(id: "tarragon-chicken-supreme", name: "Tarragon Chicken Supreme",
                    protein: .poultry, method: .poach, targetTemperature: 74, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.dijonCream(), spiceProfile: EmberSeasoningBook.tarragonPepper(),
                    ingredientID: "green-peppercorns", aging: "Overnight brine")
    }

    static func ciderMoppedChicken() -> EmberRecipe {
        EmberRecipe(id: "cider-mopped-chicken", name: "Cider-Mopped Chicken",
                    protein: .poultry, method: .smoke, targetTemperature: 78, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.ciderMop(), spiceProfile: EmberSeasoningBook.memphisDryRub(),
                    ingredientID: "hickory-smoked-paprika", aging: "Overnight brine")
    }

    static func gaiYangChicken() -> EmberRecipe {
        EmberRecipe(id: "gai-yang-chicken", name: "Gai Yang Chicken",
                    protein: .poultry, method: .grill, targetTemperature: 78, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.fishSauceCaramel(), spiceProfile: EmberSeasoningBook.corianderRootRub(),
                    ingredientID: "palm-sugar-syrup", aging: "Short salt rest")
    }

    static func normandyChickenThighs() -> EmberRecipe {
        EmberRecipe(id: "normandy-chicken-thighs", name: "Normandy Chicken Thighs",
                    protein: .poultry, method: .braise, targetTemperature: 81, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.appleCiderCream(), spiceProfile: EmberSeasoningBook.orchardThyme(),
                    ingredientID: "pommeau-reduction", aging: "Overnight brine")
    }

    static func piriPiriChicken() -> EmberRecipe {
        EmberRecipe(id: "piri-piri-chicken", name: "Piri Piri Chicken",
                    protein: .poultry, method: .grill, targetTemperature: 79, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.piriPiriOil(), spiceProfile: EmberSeasoningBook.bayLeafDust(),
                    ingredientID: "african-birds-eye-chilli", aging: "Overnight brine")
    }

    static func sicilianCitrusChicken() -> EmberRecipe {
        EmberRecipe(id: "sicilian-citrus-chicken", name: "Sicilian Citrus Chicken",
                    protein: .poultry, method: .roast, targetTemperature: 76, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.salmoriglio(), spiceProfile: EmberSeasoningBook.sicilianOrangeSalt(),
                    ingredientID: "blood-orange-zest", aging: "Overnight brine")
    }

    static func coqAuVin() -> EmberRecipe {
        EmberRecipe(id: "coq-au-vin", name: "Coq au Vin",
                    protein: .poultry, method: .braise, targetTemperature: 82, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.redWineReduction(), spiceProfile: EmberSeasoningBook.bouquetGarniRub(),
                    ingredientID: "burgundy-verjus", aging: "Short salt rest")
    }

    static func blackenedChickenBreast() -> EmberRecipe {
        EmberRecipe(id: "blackened-chicken-breast", name: "Blackened Chicken Breast",
                    protein: .poultry, method: .pan, targetTemperature: 74, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.creoleMustard(), spiceProfile: EmberSeasoningBook.blackeningSpice(),
                    ingredientID: "file-powder", aging: "Short salt rest")
    }

    static func soyBraisedDuckLegs() -> EmberRecipe {
        EmberRecipe(id: "soy-braised-duck-legs", name: "Soy-Braised Duck Legs",
                    protein: .poultry, method: .braise, targetTemperature: 84, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.redCookingSoy(), spiceProfile: EmberSeasoningBook.starAniseDust(),
                    ingredientID: "aged-shaoxing-wine", aging: "Short salt rest")
    }

    static func whiteWineTurkeyThigh() -> EmberRecipe {
        EmberRecipe(id: "white-wine-turkey-thigh", name: "White Wine Turkey Thigh",
                    protein: .poultry, method: .braise, targetTemperature: 82, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.whiteWineSoffritto(), spiceProfile: EmberSeasoningBook.nutmegSage(),
                    ingredientID: "whole-mace-blades", aging: "Short salt rest")
    }

    static func oakSmokedTurkeyBreast() -> EmberRecipe {
        EmberRecipe(id: "oak-smoked-turkey-breast", name: "Oak-Smoked Turkey Breast",
                    protein: .poultry, method: .smoke, targetTemperature: 74, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.beefStockMop(), spiceProfile: EmberSeasoningBook.saltAndPepperBark(),
                    ingredientID: "mesquite-smoked-salt", aging: "Overnight brine")
    }

    static func lemongrassChicken() -> EmberRecipe {
        EmberRecipe(id: "lemongrass-chicken", name: "Lemongrass Chicken",
                    protein: .poultry, method: .grill, targetTemperature: 77, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.lemongrassFishSauce(), spiceProfile: EmberSeasoningBook.turmericShallot(),
                    ingredientID: "phu-quoc-pepper", aging: "Short salt rest")
    }

    static func jamaicanJerkChicken() -> EmberRecipe {
        EmberRecipe(id: "jamaican-jerk-chicken", name: "Jamaican Jerk Chicken",
                    protein: .poultry, method: .grill, targetTemperature: 79, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.scallionJerkPaste(), spiceProfile: EmberSeasoningBook.pimentoJerkSpice(),
                    ingredientID: "pimento-wood-salt", aging: "Short salt rest")
    }

    static func turkishChickenShish() -> EmberRecipe {
        EmberRecipe(id: "turkish-chicken-shish", name: "Turkish Chicken Shish",
                    protein: .poultry, method: .grill, targetTemperature: 76, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.onionYogurt(), spiceProfile: EmberSeasoningBook.urfaChilli(),
                    ingredientID: "urfa-biber", aging: "Short salt rest")
    }

    static func maltGlazedRoastDuck() -> EmberRecipe {
        EmberRecipe(id: "malt-glazed-roast-duck", name: "Malt-Glazed Roast Duck",
                    protein: .poultry, method: .roast, targetTemperature: 78, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.darkLager(), spiceProfile: EmberSeasoningBook.carawaySalt(),
                    ingredientID: "bavarian-malt-extract", aging: "Overnight brine")
    }

    static func saffronJoojehChicken() -> EmberRecipe {
        EmberRecipe(id: "saffron-joojeh-chicken", name: "Saffron Joojeh Chicken",
                    protein: .poultry, method: .grill, targetTemperature: 76, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.saffronLemon(), spiceProfile: EmberSeasoningBook.sumacDust(),
                    ingredientID: "saffron-threads", aging: "Short salt rest")
    }

    static func greenChileTurkeyCutlets() -> EmberRecipe {
        EmberRecipe(id: "green-chile-turkey-cutlets", name: "Green Chile Turkey Cutlets",
                    protein: .poultry, method: .pan, targetTemperature: 74, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.greenChileButtermilk(), spiceProfile: EmberSeasoningBook.blueCornSpice(),
                    ingredientID: "hatch-green-chile", aging: "Overnight brine")
    }

    static func negimaChickenSkewers() -> EmberRecipe {
        EmberRecipe(id: "negima-chicken-skewers", name: "Negima Chicken Skewers",
                    protein: .poultry, method: .grill, targetTemperature: 76, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.teriyakiTare(), spiceProfile: EmberSeasoningBook.shichimiBlend(),
                    ingredientID: "sudachi-peel", aging: "Short salt rest")
    }

    static func mapleTurkeyBreast() -> EmberRecipe {
        EmberRecipe(id: "maple-turkey-breast", name: "Maple Turkey Breast",
                    protein: .poultry, method: .roast, targetTemperature: 74, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.mapleJuniper(), spiceProfile: EmberSeasoningBook.maplePepper(),
                    ingredientID: "birch-syrup", aging: "Overnight brine")
    }

    static func wineBraisedGuineaFowl() -> EmberRecipe {
        EmberRecipe(id: "wine-braised-guinea-fowl", name: "Wine-Braised Guinea Fowl",
                    protein: .poultry, method: .braise, targetTemperature: 81, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.baroloWine(), spiceProfile: EmberSeasoningBook.rosemaryJuniper(),
                    ingredientID: "piedmont-hazelnuts", aging: "Short salt rest")
    }

    static func achioteChickenQuarters() -> EmberRecipe {
        EmberRecipe(id: "achiote-chicken-quarters", name: "Achiote Chicken Quarters",
                    protein: .poultry, method: .roast, targetTemperature: 78, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.orangeAchiote(), spiceProfile: EmberSeasoningBook.mexicanEpazote(),
                    ingredientID: "annatto-seed-oil", aging: "Overnight brine")
    }

    static func javaChickenSatay() -> EmberRecipe {
        EmberRecipe(id: "java-chicken-satay", name: "Java Chicken Satay",
                    protein: .poultry, method: .grill, targetTemperature: 75, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.kecapManisGlaze(), spiceProfile: EmberSeasoningBook.corianderPeanutRub(),
                    ingredientID: "candlenut-paste", aging: "Short salt rest")
    }

    static func chickenAdobo() -> EmberRecipe {
        EmberRecipe(id: "chicken-adobo", name: "Chicken Adobo",
                    protein: .poultry, method: .braise, targetTemperature: 80, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.caneVinegarSoy(), spiceProfile: EmberSeasoningBook.garlicBaySalt(),
                    ingredientID: "coconut-vinegar", aging: "Short salt rest")
    }

    static func basquePepperChicken() -> EmberRecipe {
        EmberRecipe(id: "basque-pepper-chicken", name: "Basque Pepper Chicken",
                    protein: .poultry, method: .braise, targetTemperature: 80, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.txakoliGarlic(), spiceProfile: EmberSeasoningBook.espelettePepper(),
                    ingredientID: "piment-despelette", aging: "Short salt rest")
    }

    static func buckwheatCrustedChicken() -> EmberRecipe {
        EmberRecipe(id: "buckwheat-crusted-chicken", name: "Buckwheat-Crusted Chicken",
                    protein: .poultry, method: .pan, targetTemperature: 74, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.saltedCiderButter(), spiceProfile: EmberSeasoningBook.buckwheatPepper(),
                    ingredientID: "buckwheat-groats", aging: "Overnight brine")
    }

    static func curryLeafChicken() -> EmberRecipe {
        EmberRecipe(id: "curry-leaf-chicken", name: "Curry Leaf Chicken",
                    protein: .poultry, method: .pan, targetTemperature: 76, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.coconutTamarind(), spiceProfile: EmberSeasoningBook.curryLeafPepper(),
                    ingredientID: "malabar-black-pepper", aging: "Short salt rest")
    }

    static func berbereChickenStew() -> EmberRecipe {
        EmberRecipe(id: "berbere-chicken-stew", name: "Berbere Chicken Stew",
                    protein: .poultry, method: .braise, targetTemperature: 81, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.spicedClarifiedButter(), spiceProfile: EmberSeasoningBook.berbereSpice(),
                    ingredientID: "ethiopian-korarima", aging: "Short salt rest")
    }

    static func thymeAndStoutChicken() -> EmberRecipe {
        EmberRecipe(id: "thyme-and-stout-chicken", name: "Thyme and Stout Chicken",
                    protein: .poultry, method: .braise, targetTemperature: 80, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.irishStout(), spiceProfile: EmberSeasoningBook.heatherThyme(),
                    ingredientID: "barrel-aged-malt-vinegar", aging: "Overnight brine")
    }

    static func honeyGlazedPheasant() -> EmberRecipe {
        EmberRecipe(id: "honey-glazed-pheasant", name: "Honey-Glazed Pheasant",
                    protein: .poultry, method: .roast, targetTemperature: 74, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.whiskyHoney(), spiceProfile: EmberSeasoningBook.heatherPepper(),
                    ingredientID: "heather-honey", aging: "Overnight brine")
    }

    static func turkeySchnitzel() -> EmberRecipe {
        EmberRecipe(id: "turkey-schnitzel", name: "Turkey Schnitzel",
                    protein: .poultry, method: .pan, targetTemperature: 74, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.lemonEggWash(), spiceProfile: EmberSeasoningBook.goldenBreadCrumb(),
                    ingredientID: "pumpkin-seed-crumb", aging: "Fresh cut")
    }

    static func chickenPaprikash() -> EmberRecipe {
        EmberRecipe(id: "chicken-paprikash", name: "Chicken Paprikash",
                    protein: .poultry, method: .braise, targetTemperature: 80, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.paprikaSourCream(), spiceProfile: EmberSeasoningBook.carawayPaprika(),
                    ingredientID: "hungarian-rose-paprika", aging: "Short salt rest")
    }

    static func georgianGarlicChicken() -> EmberRecipe {
        EmberRecipe(id: "georgian-garlic-chicken", name: "Georgian Garlic Chicken",
                    protein: .poultry, method: .griddle, targetTemperature: 77, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pomegranateOnion(), spiceProfile: EmberSeasoningBook.blueFenugreek(),
                    ingredientID: "blue-fenugreek-seed", aging: "Short salt rest")
    }

    static func ajiChickenAnticuchos() -> EmberRecipe {
        EmberRecipe(id: "aji-chicken-anticuchos", name: "Ají Chicken Anticuchos",
                    protein: .poultry, method: .grill, targetTemperature: 76, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.ajiPancaPaste(), spiceProfile: EmberSeasoningBook.andeanCumin(),
                    ingredientID: "aji-amarillo-paste", aging: "Short salt rest")
    }

    static func parrillaChickenHalves() -> EmberRecipe {
        EmberRecipe(id: "parrilla-chicken-halves", name: "Parrilla Chicken Halves",
                    protein: .poultry, method: .grill, targetTemperature: 78, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.garlicParsleyOil(), spiceProfile: EmberSeasoningBook.coastalFlakeSalt(),
                    ingredientID: "hand-raked-sea-salt", aging: "Overnight brine")
    }

    static func limeChickenHearts() -> EmberRecipe {
        EmberRecipe(id: "lime-chicken-hearts", name: "Lime Chicken Hearts",
                    protein: .poultry, method: .grill, targetTemperature: 75, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.limeCachaca(), spiceProfile: EmberSeasoningBook.churrascoGarlicSalt(),
                    ingredientID: "roasted-cassava-crumb", aging: "Short salt rest")
    }

    static func huliHuliChicken() -> EmberRecipe {
        EmberRecipe(id: "huli-huli-chicken", name: "Huli Huli Chicken",
                    protein: .poultry, method: .grill, targetTemperature: 78, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pineappleShoyu(), spiceProfile: EmberSeasoningBook.gingerSeaSalt(),
                    ingredientID: "molasses-pineapple-syrup", aging: "Overnight brine")
    }

    static func mustardTurkeyRoast() -> EmberRecipe {
        EmberRecipe(id: "mustard-turkey-roast", name: "Mustard Turkey Roast",
                    protein: .poultry, method: .roast, targetTemperature: 74, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.mapleMustard(), spiceProfile: EmberSeasoningBook.celerySeedPepper(),
                    ingredientID: "maple-sugar-flakes", aging: "Overnight brine")
    }

    static func catalanAlmondChicken() -> EmberRecipe {
        EmberRecipe(id: "catalan-almond-chicken", name: "Catalan Almond Chicken",
                    protein: .poultry, method: .roast, targetTemperature: 75, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.romescoOil(), spiceProfile: EmberSeasoningBook.marconaAlmondCrust(),
                    ingredientID: "marcona-almonds", aging: "Overnight brine")
    }

    static func sherryGarlicChicken() -> EmberRecipe {
        EmberRecipe(id: "sherry-garlic-chicken", name: "Sherry Garlic Chicken",
                    protein: .poultry, method: .braise, targetTemperature: 80, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.sherryGarlic(), spiceProfile: EmberSeasoningBook.smokedSweetPaprika(),
                    ingredientID: "jerez-sherry-vinegar", aging: "Short salt rest")
    }

    static func leekButtermilkChicken() -> EmberRecipe {
        EmberRecipe(id: "leek-buttermilk-chicken", name: "Leek Buttermilk Chicken",
                    protein: .poultry, method: .roast, targetTemperature: 76, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.leekButtermilk(), spiceProfile: EmberSeasoningBook.mustardLeekSalt(),
                    ingredientID: "anglesey-sea-salt", aging: "Overnight brine")
    }

    static func berryGlazedDuck() -> EmberRecipe {
        EmberRecipe(id: "berry-glazed-duck", name: "Berry-Glazed Duck",
                    protein: .poultry, method: .roast, targetTemperature: 75, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.lingonberryGlaze(), spiceProfile: EmberSeasoningBook.dillJuniper(),
                    ingredientID: "wild-lingonberry-preserve", aging: "Overnight brine")
    }

    static func mustardRoastGoose() -> EmberRecipe {
        EmberRecipe(id: "mustard-roast-goose", name: "Mustard Roast Goose",
                    protein: .poultry, method: .roast, targetTemperature: 78, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.brownAleMustard(), spiceProfile: EmberSeasoningBook.dillSeedSalt(),
                    ingredientID: "smoked-dill-salt", aging: "Overnight brine")
    }

    static func apricotChickenSosaties() -> EmberRecipe {
        EmberRecipe(id: "apricot-chicken-sosaties", name: "Apricot Chicken Sosaties",
                    protein: .poultry, method: .grill, targetTemperature: 76, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.apricotCurryGlaze(), spiceProfile: EmberSeasoningBook.capeMasala(),
                    ingredientID: "cape-apricot-preserve", aging: "Short salt rest")
    }

    static func manukaRoastChicken() -> EmberRecipe {
        EmberRecipe(id: "manuka-roast-chicken", name: "Manuka Roast Chicken",
                    protein: .poultry, method: .roast, targetTemperature: 76, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.manukaMustard(), spiceProfile: EmberSeasoningBook.horopitoPepper(),
                    ingredientID: "horopito-leaf", aging: "Overnight brine")
    }

    static func lemonMyrtleChicken() -> EmberRecipe {
        EmberRecipe(id: "lemon-myrtle-chicken", name: "Lemon Myrtle Chicken",
                    protein: .poultry, method: .grill, targetTemperature: 75, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.shirazShallot(), spiceProfile: EmberSeasoningBook.lemonMyrtleSalt(),
                    ingredientID: "lemon-myrtle-leaf", aging: "Short salt rest")
    }

    static func marjoramChicken() -> EmberRecipe {
        EmberRecipe(id: "marjoram-chicken", name: "Marjoram Chicken",
                    protein: .poultry, method: .roast, targetTemperature: 76, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.thymeHoneyLemon(), spiceProfile: EmberSeasoningBook.cretanMarjoram(),
                    ingredientID: "cretan-thyme-honey", aging: "Overnight brine")
    }

    static func hainanesePoachedChicken() -> EmberRecipe {
        EmberRecipe(id: "hainanese-poached-chicken", name: "Hainanese Poached Chicken",
                    protein: .poultry, method: .poach, targetTemperature: 74, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.hainanGingerOil(), spiceProfile: EmberSeasoningBook.whitePepperSalt(),
                    ingredientID: "muntok-white-pepper", aging: "Overnight brine")
    }

    static func cantoneseGlazedDuck() -> EmberRecipe {
        EmberRecipe(id: "cantonese-glazed-duck", name: "Cantonese Glazed Duck",
                    protein: .poultry, method: .roast, targetTemperature: 78, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.charSiuGlaze(), spiceProfile: EmberSeasoningBook.fiveSpicePowder(),
                    ingredientID: "red-fermented-bean-curd", aging: "Overnight salt")
    }

    static func galangalChickenSkewers() -> EmberRecipe {
        EmberRecipe(id: "galangal-chicken-skewers", name: "Galangal Chicken Skewers",
                    protein: .poultry, method: .grill, targetTemperature: 76, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.northernCurryPaste(), spiceProfile: EmberSeasoningBook.roastedRicePowder(),
                    ingredientID: "makrut-lime-rind", aging: "Short salt rest")
    }

    static func nashvilleHotChicken() -> EmberRecipe {
        EmberRecipe(id: "nashville-hot-chicken", name: "Nashville Hot Chicken",
                    protein: .poultry, method: .pan, targetTemperature: 75, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pickleButtermilk(), spiceProfile: EmberSeasoningBook.cayenneCrust(),
                    ingredientID: "aged-cayenne-flakes", aging: "Overnight brine")
    }

    static func yuzuMisoChicken() -> EmberRecipe {
        EmberRecipe(id: "yuzu-miso-chicken", name: "Yuzu Miso Chicken",
                    protein: .poultry, method: .broil, targetTemperature: 76, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.saikyoMiso(), spiceProfile: EmberSeasoningBook.yuzuSesame(),
                    ingredientID: "yuzu-kosho", aging: "Short salt rest")
    }

    static func cuminChickenWings() -> EmberRecipe {
        EmberRecipe(id: "cumin-chicken-wings", name: "Cumin Chicken Wings",
                    protein: .poultry, method: .broil, targetTemperature: 80, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.blackVinegarGarlic(), spiceProfile: EmberSeasoningBook.xianCuminChilli(),
                    ingredientID: "wild-cumin-seed", aging: "Short salt rest")
    }

    static func marjoramRoastDuck() -> EmberRecipe {
        EmberRecipe(id: "marjoram-roast-duck", name: "Marjoram Roast Duck",
                    protein: .poultry, method: .roast, targetTemperature: 78, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.pilsnerOnion(), spiceProfile: EmberSeasoningBook.bohemianMarjoram(),
                    ingredientID: "czech-caraway-seed", aging: "Overnight brine")
    }

    static func chermoulaChickenHalves() -> EmberRecipe {
        EmberRecipe(id: "chermoula-chicken-halves", name: "Chermoula Chicken Halves",
                    protein: .poultry, method: .grill, targetTemperature: 78, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.chermoula(), spiceProfile: EmberSeasoningBook.chermoulaCumin(),
                    ingredientID: "argan-culinary-oil", aging: "Short salt rest")
    }

    static func verjusChickenSupreme() -> EmberRecipe {
        EmberRecipe(id: "verjus-chicken-supreme", name: "Verjus Chicken Supreme",
                    protein: .poultry, method: .poach, targetTemperature: 74, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.grainMustardVerjus(), spiceProfile: EmberSeasoningBook.mustardSeedCrumb(),
                    ingredientID: "brown-mustard-seeds", aging: "Overnight brine")
    }

    static func coconutPoachedChicken() -> EmberRecipe {
        EmberRecipe(id: "coconut-poached-chicken", name: "Coconut-Poached Chicken",
                    protein: .poultry, method: .poach, targetTemperature: 74, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.limeCoconutCream(), spiceProfile: EmberSeasoningBook.toastedCoconutSalt(),
                    ingredientID: "tahitian-vanilla-salt", aging: "Overnight brine")
    }

    static func fennelRoastGuineaFowl() -> EmberRecipe {
        EmberRecipe(id: "fennel-roast-guinea-fowl", name: "Fennel Roast Guinea Fowl",
                    protein: .poultry, method: .roast, targetTemperature: 75, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.myrtleOliveOil(), spiceProfile: EmberSeasoningBook.sardinianFennelSalt(),
                    ingredientID: "myrtle-berries", aging: "Overnight brine")
    }

    static func ajiGrilledChicken() -> EmberRecipe {
        EmberRecipe(id: "aji-grilled-chicken", name: "Ají Grilled Chicken",
                    protein: .poultry, method: .grill, targetTemperature: 78, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.salsaCriolla(), spiceProfile: EmberSeasoningBook.ajiMolido(),
                    ingredientID: "calchaqui-paprika", aging: "Short salt rest")
    }

    static func sageAndPearRoastTurkey() -> EmberRecipe {
        EmberRecipe(id: "sage-and-pear-roast-turkey", name: "Sage and Pear Roast Turkey",
                    protein: .poultry, method: .roast, targetTemperature: 74, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pearCiderGlaze(), spiceProfile: EmberSeasoningBook.sageAndCelerySalt(),
                    ingredientID: "perry-vinegar", aging: "Overnight brine")
    }
}
