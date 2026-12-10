import Foundation

enum EmberLambMenu {
    static func butterBastedLambLoin() -> EmberRecipe {
        EmberRecipe(id: "butter-basted-lamb-loin", name: "Butter-Basted Lamb Loin",
                    serviceNote: "A tender lamb loin with browned butter and a fragrant pepper crust.",
                    protein: .lamb, method: .pan, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.garlicButter(), spiceProfile: EmberSeasoningBook.crackedPepper(),
                    ingredientID: "kampot-black-pepper", aging: "Short salt rest")
    }

    static func provencalLambRack() -> EmberRecipe {
        EmberRecipe(id: "provencal-lamb-rack", name: "Provençal Lamb Rack",
                    protein: .lamb, method: .roast, targetTemperature: 58, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.provencalOliveOil(), spiceProfile: EmberSeasoningBook.provencalHerbs(),
                    ingredientID: "wild-winter-savory", aging: "Short salt rest")
    }

    static func tuscanLambSteaks() -> EmberRecipe {
        EmberRecipe(id: "tuscan-lamb-steaks", name: "Tuscan Lamb Steaks",
                    protein: .lamb, method: .grill, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.tuscanRosemaryOil(), spiceProfile: EmberSeasoningBook.fennelPollenRub(),
                    ingredientID: "wild-fennel-pollen", aging: "Short salt rest")
    }

    static func patagonianLambSaddle() -> EmberRecipe {
        EmberRecipe(id: "patagonian-lamb-saddle", name: "Patagonian Lamb Saddle",
                    protein: .lamb, method: .grill, targetTemperature: 61, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.parsleyChimichurri(), spiceProfile: EmberSeasoningBook.asadoSalt(),
                    ingredientID: "patagonian-flake-salt", aging: "Wet-aged")
    }

    static func sanshoLambChops() -> EmberRecipe {
        EmberRecipe(id: "sansho-lamb-chops", name: "Sansho Lamb Chops",
                    protein: .lamb, method: .pan, targetTemperature: 58, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.whiteMisoGlaze(), spiceProfile: EmberSeasoningBook.toastedSansho(),
                    ingredientID: "fresh-sansho-berries", aging: "Short salt rest")
    }

    static func sesameLambStrips() -> EmberRecipe {
        EmberRecipe(id: "sesame-lamb-strips", name: "Sesame Lamb Strips",
                    protein: .lamb, method: .griddle, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pearBulgogi(), spiceProfile: EmberSeasoningBook.sesameScallionSalt(),
                    ingredientID: "perilla-seed-powder", aging: "Fresh cut")
    }

    static func redAdoboLambShank() -> EmberRecipe {
        EmberRecipe(id: "red-adobo-lamb-shank", name: "Red Adobo Lamb Shank",
                    protein: .lamb, method: .braise, targetTemperature: 94, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.guajilloAdobo(), spiceProfile: EmberSeasoningBook.toastedCumin(),
                    ingredientID: "smoked-pasilla-chile", aging: "Overnight salt")
    }

    static func apricotLambTagine() -> EmberRecipe {
        EmberRecipe(id: "apricot-lamb-tagine", name: "Apricot Lamb Tagine",
                    protein: .lamb, method: .braise, targetTemperature: 94, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.preservedLemon(), spiceProfile: EmberSeasoningBook.rasElHanout(),
                    ingredientID: "moroccan-preserved-lemon", aging: "Overnight salt")
    }

    static func lebaneseLambKebabs() -> EmberRecipe {
        EmberRecipe(id: "lebanese-lamb-kebabs", name: "Lebanese Lamb Kebabs",
                    protein: .lamb, method: .grill, targetTemperature: 63, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.lemonToum(), spiceProfile: EmberSeasoningBook.lebaneseSevenSpice(),
                    ingredientID: "lebanese-allspice", aging: "Short salt rest")
    }

    static func yogurtLambSouvlaki() -> EmberRecipe {
        EmberRecipe(id: "yogurt-lamb-souvlaki", name: "Yogurt Lamb Souvlaki",
                    protein: .lamb, method: .grill, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.greekYogurt(), spiceProfile: EmberSeasoningBook.aegeanOregano(),
                    ingredientID: "mountain-oregano", aging: "Short salt rest")
    }

    static func tandooriLambChops() -> EmberRecipe {
        EmberRecipe(id: "tandoori-lamb-chops", name: "Tandoori Lamb Chops",
                    protein: .lamb, method: .broil, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.tandooriYogurt(), spiceProfile: EmberSeasoningBook.kashmiriMasala(),
                    ingredientID: "kashmiri-chilli", aging: "Short salt rest")
    }

    static func cuminMalaLamb() -> EmberRecipe {
        EmberRecipe(id: "cumin-mala-lamb", name: "Cumin-Mala Lamb",
                    protein: .lamb, method: .griddle, targetTemperature: 64, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.chinkiangSoy(), spiceProfile: EmberSeasoningBook.malaPepper(),
                    ingredientID: "green-sichuan-pepper", aging: "Fresh cut")
    }

    static func sourOrangeLambChops() -> EmberRecipe {
        EmberRecipe(id: "sour-orange-lamb-chops", name: "Sour Orange Lamb Chops",
                    protein: .lamb, method: .grill, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.sourOrangeMojo(), spiceProfile: EmberSeasoningBook.cubanOregano(),
                    ingredientID: "seville-orange-juice", aging: "Short salt rest")
    }

    static func mustardLambNoisettes() -> EmberRecipe {
        EmberRecipe(id: "mustard-lamb-noisettes", name: "Mustard Lamb Noisettes",
                    protein: .lamb, method: .pan, targetTemperature: 60, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.dijonCream(), spiceProfile: EmberSeasoningBook.tarragonPepper(),
                    ingredientID: "green-peppercorns", aging: "Short salt rest")
    }

    static func memphisLambRiblets() -> EmberRecipe {
        EmberRecipe(id: "memphis-lamb-riblets", name: "Memphis Lamb Riblets",
                    protein: .lamb, method: .smoke, targetTemperature: 90, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.ciderMop(), spiceProfile: EmberSeasoningBook.memphisDryRub(),
                    ingredientID: "hickory-smoked-paprika", aging: "Overnight salt")
    }

    static func thaiCorianderLamb() -> EmberRecipe {
        EmberRecipe(id: "thai-coriander-lamb", name: "Thai Coriander Lamb",
                    protein: .lamb, method: .grill, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.fishSauceCaramel(), spiceProfile: EmberSeasoningBook.corianderRootRub(),
                    ingredientID: "palm-sugar-syrup", aging: "Short salt rest")
    }

    static func orchardLambShoulder() -> EmberRecipe {
        EmberRecipe(id: "orchard-lamb-shoulder", name: "Orchard Lamb Shoulder",
                    protein: .lamb, method: .braise, targetTemperature: 93, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.appleCiderCream(), spiceProfile: EmberSeasoningBook.orchardThyme(),
                    ingredientID: "pommeau-reduction", aging: "Overnight salt")
    }

    static func bayLeafLambChops() -> EmberRecipe {
        EmberRecipe(id: "bay-leaf-lamb-chops", name: "Bay Leaf Lamb Chops",
                    protein: .lamb, method: .grill, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.piriPiriOil(), spiceProfile: EmberSeasoningBook.bayLeafDust(),
                    ingredientID: "african-birds-eye-chilli", aging: "Short salt rest")
    }

    static func orangeZestLambRack() -> EmberRecipe {
        EmberRecipe(id: "orange-zest-lamb-rack", name: "Orange-Zest Lamb Rack",
                    protein: .lamb, method: .roast, targetTemperature: 59, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.salmoriglio(), spiceProfile: EmberSeasoningBook.sicilianOrangeSalt(),
                    ingredientID: "blood-orange-zest", aging: "Short salt rest")
    }

    static func burgundyLambShanks() -> EmberRecipe {
        EmberRecipe(id: "burgundy-lamb-shanks", name: "Burgundy Lamb Shanks",
                    protein: .lamb, method: .braise, targetTemperature: 94, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.redWineReduction(), spiceProfile: EmberSeasoningBook.bouquetGarniRub(),
                    ingredientID: "burgundy-verjus", aging: "Overnight salt")
    }

    static func blackenedLambSteaks() -> EmberRecipe {
        EmberRecipe(id: "blackened-lamb-steaks", name: "Blackened Lamb Steaks",
                    protein: .lamb, method: .pan, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.creoleMustard(), spiceProfile: EmberSeasoningBook.blackeningSpice(),
                    ingredientID: "file-powder", aging: "Short salt rest")
    }

    static func aniseLambShoulder() -> EmberRecipe {
        EmberRecipe(id: "anise-lamb-shoulder", name: "Anise Lamb Shoulder",
                    protein: .lamb, method: .braise, targetTemperature: 93, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.redCookingSoy(), spiceProfile: EmberSeasoningBook.starAniseDust(),
                    ingredientID: "aged-shaoxing-wine", aging: "Overnight salt")
    }

    static func emilianLambRagu() -> EmberRecipe {
        EmberRecipe(id: "emilian-lamb-ragu", name: "Emilian Lamb Ragù",
                    protein: .lamb, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.whiteWineSoffritto(), spiceProfile: EmberSeasoningBook.nutmegSage(),
                    ingredientID: "whole-mace-blades", aging: "Short salt rest")
    }

    static func smokedLambBreast() -> EmberRecipe {
        EmberRecipe(id: "smoked-lamb-breast", name: "Smoked Lamb Breast",
                    protein: .lamb, method: .smoke, targetTemperature: 91, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.beefStockMop(), spiceProfile: EmberSeasoningBook.saltAndPepperBark(),
                    ingredientID: "mesquite-smoked-salt", aging: "Overnight salt")
    }

    static func turmericLambRibs() -> EmberRecipe {
        EmberRecipe(id: "turmeric-lamb-ribs", name: "Turmeric Lamb Ribs",
                    protein: .lamb, method: .grill, targetTemperature: 90, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.lemongrassFishSauce(), spiceProfile: EmberSeasoningBook.turmericShallot(),
                    ingredientID: "phu-quoc-pepper", aging: "Short salt rest")
    }

    static func jerkLambChops() -> EmberRecipe {
        EmberRecipe(id: "jerk-lamb-chops", name: "Jerk Lamb Chops",
                    protein: .lamb, method: .grill, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.scallionJerkPaste(), spiceProfile: EmberSeasoningBook.pimentoJerkSpice(),
                    ingredientID: "pimento-wood-salt", aging: "Short salt rest")
    }

    static func urfaLambKebab() -> EmberRecipe {
        EmberRecipe(id: "urfa-lamb-kebab", name: "Urfa Lamb Kebab",
                    protein: .lamb, method: .grill, targetTemperature: 70, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.onionYogurt(), spiceProfile: EmberSeasoningBook.urfaChilli(),
                    ingredientID: "urfa-biber", aging: "Short salt rest")
    }

    static func carawayLambShoulder() -> EmberRecipe {
        EmberRecipe(id: "caraway-lamb-shoulder", name: "Caraway Lamb Shoulder",
                    protein: .lamb, method: .roast, targetTemperature: 88, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.darkLager(), spiceProfile: EmberSeasoningBook.carawaySalt(),
                    ingredientID: "bavarian-malt-extract", aging: "Overnight salt")
    }

    static func persianLambChops() -> EmberRecipe {
        EmberRecipe(id: "persian-lamb-chops", name: "Persian Lamb Chops",
                    protein: .lamb, method: .grill, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.saffronLemon(), spiceProfile: EmberSeasoningBook.sumacDust(),
                    ingredientID: "saffron-threads", aging: "Short salt rest")
    }

    static func blueCornLambCutlets() -> EmberRecipe {
        EmberRecipe(id: "blue-corn-lamb-cutlets", name: "Blue Corn Lamb Cutlets",
                    protein: .lamb, method: .pan, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.greenChileButtermilk(), spiceProfile: EmberSeasoningBook.blueCornSpice(),
                    ingredientID: "hatch-green-chile", aging: "Short salt rest")
    }

    static func shichimiLambCutlets() -> EmberRecipe {
        EmberRecipe(id: "shichimi-lamb-cutlets", name: "Shichimi Lamb Cutlets",
                    protein: .lamb, method: .pan, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.teriyakiTare(), spiceProfile: EmberSeasoningBook.shichimiBlend(),
                    ingredientID: "sudachi-peel", aging: "Short salt rest")
    }

    static func juniperLambLoin() -> EmberRecipe {
        EmberRecipe(id: "juniper-lamb-loin", name: "Juniper Lamb Loin",
                    protein: .lamb, method: .roast, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.mapleJuniper(), spiceProfile: EmberSeasoningBook.maplePepper(),
                    ingredientID: "birch-syrup", aging: "Short salt rest")
    }

    static func juniperLambBlade() -> EmberRecipe {
        EmberRecipe(id: "juniper-lamb-blade", name: "Juniper Lamb Blade",
                    protein: .lamb, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.baroloWine(), spiceProfile: EmberSeasoningBook.rosemaryJuniper(),
                    ingredientID: "piedmont-hazelnuts", aging: "Overnight salt")
    }

    static func veracruzLambRibs() -> EmberRecipe {
        EmberRecipe(id: "veracruz-lamb-ribs", name: "Veracruz Lamb Ribs",
                    protein: .lamb, method: .roast, targetTemperature: 90, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.orangeAchiote(), spiceProfile: EmberSeasoningBook.mexicanEpazote(),
                    ingredientID: "annatto-seed-oil", aging: "Overnight salt")
    }

    static func lambSatayKecap() -> EmberRecipe {
        EmberRecipe(id: "lamb-satay-kecap", name: "Lamb Satay Kecap",
                    protein: .lamb, method: .grill, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.kecapManisGlaze(), spiceProfile: EmberSeasoningBook.corianderPeanutRub(),
                    ingredientID: "candlenut-paste", aging: "Short salt rest")
    }

    static func garlicBayLambShanks() -> EmberRecipe {
        EmberRecipe(id: "garlic-bay-lamb-shanks", name: "Garlic-Bay Lamb Shanks",
                    protein: .lamb, method: .braise, targetTemperature: 94, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.caneVinegarSoy(), spiceProfile: EmberSeasoningBook.garlicBaySalt(),
                    ingredientID: "coconut-vinegar", aging: "Overnight salt")
    }

    static func espeletteLambChops() -> EmberRecipe {
        EmberRecipe(id: "espelette-lamb-chops", name: "Espelette Lamb Chops",
                    protein: .lamb, method: .grill, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.txakoliGarlic(), spiceProfile: EmberSeasoningBook.espelettePepper(),
                    ingredientID: "piment-despelette", aging: "Short salt rest")
    }

    static func buckwheatLambLoin() -> EmberRecipe {
        EmberRecipe(id: "buckwheat-lamb-loin", name: "Buckwheat Lamb Loin",
                    protein: .lamb, method: .pan, targetTemperature: 59, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.saltedCiderButter(), spiceProfile: EmberSeasoningBook.buckwheatPepper(),
                    ingredientID: "buckwheat-groats", aging: "Short salt rest")
    }

    static func coconutLambCurry() -> EmberRecipe {
        EmberRecipe(id: "coconut-lamb-curry", name: "Coconut Lamb Curry",
                    protein: .lamb, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.coconutTamarind(), spiceProfile: EmberSeasoningBook.curryLeafPepper(),
                    ingredientID: "malabar-black-pepper", aging: "Overnight salt")
    }

    static func spicedButterLambTibs() -> EmberRecipe {
        EmberRecipe(id: "spiced-butter-lamb-tibs", name: "Spiced Butter Lamb Tibs",
                    protein: .lamb, method: .griddle, targetTemperature: 63, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.spicedClarifiedButter(), spiceProfile: EmberSeasoningBook.berbereSpice(),
                    ingredientID: "ethiopian-korarima", aging: "Short salt rest")
    }

    static func irishLambNeck() -> EmberRecipe {
        EmberRecipe(id: "irish-lamb-neck", name: "Irish Lamb Neck",
                    protein: .lamb, method: .braise, targetTemperature: 94, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.irishStout(), spiceProfile: EmberSeasoningBook.heatherThyme(),
                    ingredientID: "barrel-aged-malt-vinegar", aging: "Overnight salt")
    }

    static func heatherLambSaddle() -> EmberRecipe {
        EmberRecipe(id: "heather-lamb-saddle", name: "Heather Lamb Saddle",
                    protein: .lamb, method: .roast, targetTemperature: 60, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.whiskyHoney(), spiceProfile: EmberSeasoningBook.heatherPepper(),
                    ingredientID: "heather-honey", aging: "Short salt rest")
    }

    static func lambCutletSchnitzel() -> EmberRecipe {
        EmberRecipe(id: "lamb-cutlet-schnitzel", name: "Lamb Cutlet Schnitzel",
                    protein: .lamb, method: .pan, targetTemperature: 64, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.lemonEggWash(), spiceProfile: EmberSeasoningBook.goldenBreadCrumb(),
                    ingredientID: "pumpkin-seed-crumb", aging: "Fresh cut")
    }

    static func carawayLambStew() -> EmberRecipe {
        EmberRecipe(id: "caraway-lamb-stew", name: "Caraway Lamb Stew",
                    protein: .lamb, method: .braise, targetTemperature: 93, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.paprikaSourCream(), spiceProfile: EmberSeasoningBook.carawayPaprika(),
                    ingredientID: "hungarian-rose-paprika", aging: "Overnight salt")
    }

    static func blueFenugreekLamb() -> EmberRecipe {
        EmberRecipe(id: "blue-fenugreek-lamb", name: "Blue Fenugreek Lamb",
                    protein: .lamb, method: .grill, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pomegranateOnion(), spiceProfile: EmberSeasoningBook.blueFenugreek(),
                    ingredientID: "blue-fenugreek-seed", aging: "Short salt rest")
    }

    static func andeanLambLoin() -> EmberRecipe {
        EmberRecipe(id: "andean-lamb-loin", name: "Andean Lamb Loin",
                    protein: .lamb, method: .grill, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.ajiPancaPaste(), spiceProfile: EmberSeasoningBook.andeanCumin(),
                    ingredientID: "aji-amarillo-paste", aging: "Short salt rest")
    }

    static func uruguayanLambFlank() -> EmberRecipe {
        EmberRecipe(id: "uruguayan-lamb-flank", name: "Uruguayan Lamb Flank",
                    protein: .lamb, method: .grill, targetTemperature: 62, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.garlicParsleyOil(), spiceProfile: EmberSeasoningBook.coastalFlakeSalt(),
                    ingredientID: "hand-raked-sea-salt", aging: "Short salt rest")
    }

    static func cachacaLambSkewers() -> EmberRecipe {
        EmberRecipe(id: "cachaca-lamb-skewers", name: "Cachaça Lamb Skewers",
                    protein: .lamb, method: .grill, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.limeCachaca(), spiceProfile: EmberSeasoningBook.churrascoGarlicSalt(),
                    ingredientID: "roasted-cassava-crumb", aging: "Short salt rest")
    }

    static func gingerLambLollipops() -> EmberRecipe {
        EmberRecipe(id: "ginger-lamb-lollipops", name: "Ginger Lamb Lollipops",
                    protein: .lamb, method: .grill, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pineappleShoyu(), spiceProfile: EmberSeasoningBook.gingerSeaSalt(),
                    ingredientID: "molasses-pineapple-syrup", aging: "Short salt rest")
    }

    static func mapleLambShoulder() -> EmberRecipe {
        EmberRecipe(id: "maple-lamb-shoulder", name: "Maple Lamb Shoulder",
                    protein: .lamb, method: .roast, targetTemperature: 91, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.mapleMustard(), spiceProfile: EmberSeasoningBook.celerySeedPepper(),
                    ingredientID: "maple-sugar-flakes", aging: "Overnight salt")
    }

    static func romescoLambChops() -> EmberRecipe {
        EmberRecipe(id: "romesco-lamb-chops", name: "Romesco Lamb Chops",
                    protein: .lamb, method: .grill, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.romescoOil(), spiceProfile: EmberSeasoningBook.marconaAlmondCrust(),
                    ingredientID: "marcona-almonds", aging: "Short salt rest")
    }

    static func smokyAndalusianLamb() -> EmberRecipe {
        EmberRecipe(id: "smoky-andalusian-lamb", name: "Smoky Andalusian Lamb",
                    protein: .lamb, method: .grill, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.sherryGarlic(), spiceProfile: EmberSeasoningBook.smokedSweetPaprika(),
                    ingredientID: "jerez-sherry-vinegar", aging: "Short salt rest")
    }

    static func welshSaltMarshLamb() -> EmberRecipe {
        EmberRecipe(id: "welsh-salt-marsh-lamb", name: "Welsh Salt-Marsh Lamb",
                    protein: .lamb, method: .roast, targetTemperature: 61, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.leekButtermilk(), spiceProfile: EmberSeasoningBook.mustardLeekSalt(),
                    ingredientID: "anglesey-sea-salt", aging: "Wet-aged")
    }

    static func nordicLambRump() -> EmberRecipe {
        EmberRecipe(id: "nordic-lamb-rump", name: "Nordic Lamb Rump",
                    protein: .lamb, method: .roast, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.lingonberryGlaze(), spiceProfile: EmberSeasoningBook.dillJuniper(),
                    ingredientID: "wild-lingonberry-preserve", aging: "Short salt rest")
    }

    static func dillLambShoulder() -> EmberRecipe {
        EmberRecipe(id: "dill-lamb-shoulder", name: "Dill Lamb Shoulder",
                    protein: .lamb, method: .roast, targetTemperature: 89, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.brownAleMustard(), spiceProfile: EmberSeasoningBook.dillSeedSalt(),
                    ingredientID: "smoked-dill-salt", aging: "Overnight salt")
    }

    static func capeMalayLambSosaties() -> EmberRecipe {
        EmberRecipe(id: "cape-malay-lamb-sosaties", name: "Cape Malay Lamb Sosaties",
                    protein: .lamb, method: .grill, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.apricotCurryGlaze(), spiceProfile: EmberSeasoningBook.capeMasala(),
                    ingredientID: "cape-apricot-preserve", aging: "Short salt rest")
    }

    static func horopitoLambRack() -> EmberRecipe {
        EmberRecipe(id: "horopito-lamb-rack", name: "Horopito Lamb Rack",
                    protein: .lamb, method: .roast, targetTemperature: 59, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.manukaMustard(), spiceProfile: EmberSeasoningBook.horopitoPepper(),
                    ingredientID: "horopito-leaf", aging: "Short salt rest")
    }

    static func shirazLambRump() -> EmberRecipe {
        EmberRecipe(id: "shiraz-lamb-rump", name: "Shiraz Lamb Rump",
                    protein: .lamb, method: .roast, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.shirazShallot(), spiceProfile: EmberSeasoningBook.lemonMyrtleSalt(),
                    ingredientID: "lemon-myrtle-leaf", aging: "Wet-aged")
    }

    static func cretanHoneyLambLeg() -> EmberRecipe {
        EmberRecipe(id: "cretan-honey-lamb-leg", name: "Cretan Honey Lamb Leg",
                    protein: .lamb, method: .roast, targetTemperature: 63, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.thymeHoneyLemon(), spiceProfile: EmberSeasoningBook.cretanMarjoram(),
                    ingredientID: "cretan-thyme-honey", aging: "Wet-aged")
    }

    static func whitePepperLambSlices() -> EmberRecipe {
        EmberRecipe(id: "white-pepper-lamb-slices", name: "White Pepper Lamb Slices",
                    protein: .lamb, method: .griddle, targetTemperature: 64, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.hainanGingerOil(), spiceProfile: EmberSeasoningBook.whitePepperSalt(),
                    ingredientID: "muntok-white-pepper", aging: "Fresh cut")
    }

    static func fiveSpiceLambRibs() -> EmberRecipe {
        EmberRecipe(id: "five-spice-lamb-ribs", name: "Five-Spice Lamb Ribs",
                    protein: .lamb, method: .roast, targetTemperature: 90, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.charSiuGlaze(), spiceProfile: EmberSeasoningBook.fiveSpicePowder(),
                    ingredientID: "red-fermented-bean-curd", aging: "Overnight salt")
    }

    static func roastedRiceLambChops() -> EmberRecipe {
        EmberRecipe(id: "roasted-rice-lamb-chops", name: "Roasted Rice Lamb Chops",
                    protein: .lamb, method: .grill, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.northernCurryPaste(), spiceProfile: EmberSeasoningBook.roastedRicePowder(),
                    ingredientID: "makrut-lime-rind", aging: "Short salt rest")
    }

    static func cayenneLambCutlets() -> EmberRecipe {
        EmberRecipe(id: "cayenne-lamb-cutlets", name: "Cayenne Lamb Cutlets",
                    protein: .lamb, method: .pan, targetTemperature: 63, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pickleButtermilk(), spiceProfile: EmberSeasoningBook.cayenneCrust(),
                    ingredientID: "aged-cayenne-flakes", aging: "Short salt rest")
    }

    static func yuzuLambLoin() -> EmberRecipe {
        EmberRecipe(id: "yuzu-lamb-loin", name: "Yuzu Lamb Loin",
                    protein: .lamb, method: .pan, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.saikyoMiso(), spiceProfile: EmberSeasoningBook.yuzuSesame(),
                    ingredientID: "yuzu-kosho", aging: "Short salt rest")
    }

    static func xianCuminLamb() -> EmberRecipe {
        EmberRecipe(id: "xian-cumin-lamb", name: "Xian Cumin Lamb",
                    protein: .lamb, method: .griddle, targetTemperature: 64, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.blackVinegarGarlic(), spiceProfile: EmberSeasoningBook.xianCuminChilli(),
                    ingredientID: "wild-cumin-seed", aging: "Fresh cut")
    }

    static func pilsnerLambShank() -> EmberRecipe {
        EmberRecipe(id: "pilsner-lamb-shank", name: "Pilsner Lamb Shank",
                    protein: .lamb, method: .braise, targetTemperature: 94, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pilsnerOnion(), spiceProfile: EmberSeasoningBook.bohemianMarjoram(),
                    ingredientID: "czech-caraway-seed", aging: "Overnight salt")
    }

    static func chermoulaLambShoulder() -> EmberRecipe {
        EmberRecipe(id: "chermoula-lamb-shoulder", name: "Chermoula Lamb Shoulder",
                    protein: .lamb, method: .roast, targetTemperature: 91, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.chermoula(), spiceProfile: EmberSeasoningBook.chermoulaCumin(),
                    ingredientID: "argan-culinary-oil", aging: "Overnight salt")
    }

    static func mustardLambCannon() -> EmberRecipe {
        EmberRecipe(id: "mustard-lamb-cannon", name: "Mustard Lamb Cannon",
                    protein: .lamb, method: .pan, targetTemperature: 59, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.grainMustardVerjus(), spiceProfile: EmberSeasoningBook.mustardSeedCrumb(),
                    ingredientID: "brown-mustard-seeds", aging: "Short salt rest")
    }

    static func limeCoconutLambRibs() -> EmberRecipe {
        EmberRecipe(id: "lime-coconut-lamb-ribs", name: "Lime Coconut Lamb Ribs",
                    protein: .lamb, method: .roast, targetTemperature: 90, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.limeCoconutCream(), spiceProfile: EmberSeasoningBook.toastedCoconutSalt(),
                    ingredientID: "tahitian-vanilla-salt", aging: "Overnight salt")
    }

    static func sardinianMyrtleLamb() -> EmberRecipe {
        EmberRecipe(id: "sardinian-myrtle-lamb", name: "Sardinian Myrtle Lamb",
                    protein: .lamb, method: .roast, targetTemperature: 64, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.myrtleOliveOil(), spiceProfile: EmberSeasoningBook.sardinianFennelSalt(),
                    ingredientID: "myrtle-berries", aging: "Wet-aged")
    }

    static func criollaLambShoulderSteaks() -> EmberRecipe {
        EmberRecipe(id: "criolla-lamb-shoulder-steaks", name: "Criolla Lamb Shoulder Steaks",
                    protein: .lamb, method: .grill, targetTemperature: 62, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.salsaCriolla(), spiceProfile: EmberSeasoningBook.ajiMolido(),
                    ingredientID: "calchaqui-paprika", aging: "Short salt rest")
    }

    static func ciderGlazedLambBreast() -> EmberRecipe {
        EmberRecipe(id: "cider-glazed-lamb-breast", name: "Cider-Glazed Lamb Breast",
                    protein: .lamb, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pearCiderGlaze(), spiceProfile: EmberSeasoningBook.sageAndCelerySalt(),
                    ingredientID: "perry-vinegar", aging: "Overnight salt")
    }
}
