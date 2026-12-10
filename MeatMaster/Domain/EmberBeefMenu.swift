import Foundation

enum EmberBeefMenu {
    static func castIronRibeye() -> EmberRecipe {
        EmberRecipe(id: "cast-iron-ribeye", name: "Cast-Iron Ribeye",
                    serviceNote: "A butter-basted ribeye with a peppered crust and a rosy center.",
                    protein: .beef, method: .pan, targetTemperature: 56, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.garlicButter(), spiceProfile: EmberSeasoningBook.crackedPepper(),
                    ingredientID: "kampot-black-pepper", aging: "Dry-aged")
    }

    static func herbedStripSteak() -> EmberRecipe {
        EmberRecipe(id: "herbed-strip-steak", name: "Herbed Strip Steak",
                    protein: .beef, method: .grill, targetTemperature: 57, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.provencalOliveOil(), spiceProfile: EmberSeasoningBook.provencalHerbs(),
                    ingredientID: "wild-winter-savory", aging: "Wet-aged")
    }

    static func florentineTBone() -> EmberRecipe {
        EmberRecipe(id: "florentine-t-bone", name: "Florentine T-Bone",
                    protein: .beef, method: .grill, targetTemperature: 55, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.tuscanRosemaryOil(), spiceProfile: EmberSeasoningBook.fennelPollenRub(),
                    ingredientID: "wild-fennel-pollen", aging: "Dry-aged")
    }

    static func chimichurriSkirtSteak() -> EmberRecipe {
        EmberRecipe(id: "chimichurri-skirt-steak", name: "Chimichurri Skirt Steak",
                    protein: .beef, method: .grill, targetTemperature: 57, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.parsleyChimichurri(), spiceProfile: EmberSeasoningBook.asadoSalt(),
                    ingredientID: "patagonian-flake-salt", aging: "Fresh cut")
    }

    static func misoHangerSteak() -> EmberRecipe {
        EmberRecipe(id: "miso-hanger-steak", name: "Miso Hanger Steak",
                    protein: .beef, method: .broil, targetTemperature: 57, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.whiteMisoGlaze(), spiceProfile: EmberSeasoningBook.toastedSansho(),
                    ingredientID: "fresh-sansho-berries", aging: "Wet-aged")
    }

    static func pearBulgogiBeef() -> EmberRecipe {
        EmberRecipe(id: "pear-bulgogi-beef", name: "Pear Bulgogi Beef",
                    protein: .beef, method: .griddle, targetTemperature: 66, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.pearBulgogi(), spiceProfile: EmberSeasoningBook.sesameScallionSalt(),
                    ingredientID: "perilla-seed-powder", aging: "Fresh cut")
    }

    static func adoboFlankSteak() -> EmberRecipe {
        EmberRecipe(id: "adobo-flank-steak", name: "Adobo Flank Steak",
                    protein: .beef, method: .grill, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.guajilloAdobo(), spiceProfile: EmberSeasoningBook.toastedCumin(),
                    ingredientID: "smoked-pasilla-chile", aging: "Overnight salt")
    }

    static func spicedBeefTagine() -> EmberRecipe {
        EmberRecipe(id: "spiced-beef-tagine", name: "Spiced Beef Tagine",
                    protein: .beef, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.preservedLemon(), spiceProfile: EmberSeasoningBook.rasElHanout(),
                    ingredientID: "moroccan-preserved-lemon", aging: "Overnight salt")
    }

    static func sevenSpiceBeefSkewers() -> EmberRecipe {
        EmberRecipe(id: "seven-spice-beef-skewers", name: "Seven-Spice Beef Skewers",
                    protein: .beef, method: .grill, targetTemperature: 63, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.lemonToum(), spiceProfile: EmberSeasoningBook.lebaneseSevenSpice(),
                    ingredientID: "lebanese-allspice", aging: "Overnight salt")
    }

    static func oreganoBeefSouvlaki() -> EmberRecipe {
        EmberRecipe(id: "oregano-beef-souvlaki", name: "Oregano Beef Souvlaki",
                    protein: .beef, method: .grill, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.greekYogurt(), spiceProfile: EmberSeasoningBook.aegeanOregano(),
                    ingredientID: "mountain-oregano", aging: "Overnight salt")
    }

    static func tandooriBeefTips() -> EmberRecipe {
        EmberRecipe(id: "tandoori-beef-tips", name: "Tandoori Beef Tips",
                    protein: .beef, method: .broil, targetTemperature: 63, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.tandooriYogurt(), spiceProfile: EmberSeasoningBook.kashmiriMasala(),
                    ingredientID: "kashmiri-chilli", aging: "Overnight salt")
    }

    static func malaBeefStrips() -> EmberRecipe {
        EmberRecipe(id: "mala-beef-strips", name: "Mala Beef Strips",
                    protein: .beef, method: .griddle, targetTemperature: 65, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.chinkiangSoy(), spiceProfile: EmberSeasoningBook.malaPepper(),
                    ingredientID: "green-sichuan-pepper", aging: "Fresh cut")
    }

    static func mojoFlatIron() -> EmberRecipe {
        EmberRecipe(id: "mojo-flat-iron", name: "Mojo Flat Iron",
                    protein: .beef, method: .grill, targetTemperature: 58, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.sourOrangeMojo(), spiceProfile: EmberSeasoningBook.cubanOregano(),
                    ingredientID: "seville-orange-juice", aging: "Overnight salt")
    }

    static func steakAuPoivreVert() -> EmberRecipe {
        EmberRecipe(id: "steak-au-poivre-vert", name: "Steak au Poivre Vert",
                    protein: .beef, method: .pan, targetTemperature: 57, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.dijonCream(), spiceProfile: EmberSeasoningBook.tarragonPepper(),
                    ingredientID: "green-peppercorns", aging: "Wet-aged")
    }

    static func memphisBeefPlateRibs() -> EmberRecipe {
        EmberRecipe(id: "memphis-beef-plate-ribs", name: "Memphis Beef Plate Ribs",
                    protein: .beef, method: .smoke, targetTemperature: 94, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.ciderMop(), spiceProfile: EmberSeasoningBook.memphisDryRub(),
                    ingredientID: "hickory-smoked-paprika", aging: "Overnight salt")
    }

    static func caramelBeefSirloin() -> EmberRecipe {
        EmberRecipe(id: "caramel-beef-sirloin", name: "Caramel Beef Sirloin",
                    protein: .beef, method: .griddle, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.fishSauceCaramel(), spiceProfile: EmberSeasoningBook.corianderRootRub(),
                    ingredientID: "palm-sugar-syrup", aging: "Fresh cut")
    }

    static func ciderBraisedBeefCheeks() -> EmberRecipe {
        EmberRecipe(id: "cider-braised-beef-cheeks", name: "Cider-Braised Beef Cheeks",
                    protein: .beef, method: .braise, targetTemperature: 94, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.appleCiderCream(), spiceProfile: EmberSeasoningBook.orchardThyme(),
                    ingredientID: "pommeau-reduction", aging: "Overnight salt")
    }

    static func piriPiriSirloin() -> EmberRecipe {
        EmberRecipe(id: "piri-piri-sirloin", name: "Piri Piri Sirloin",
                    protein: .beef, method: .grill, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.piriPiriOil(), spiceProfile: EmberSeasoningBook.bayLeafDust(),
                    ingredientID: "african-birds-eye-chilli", aging: "Overnight salt")
    }

    static func salmoriglioBeefTagliata() -> EmberRecipe {
        EmberRecipe(id: "salmoriglio-beef-tagliata", name: "Salmoriglio Beef Tagliata",
                    protein: .beef, method: .grill, targetTemperature: 57, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.salmoriglio(), spiceProfile: EmberSeasoningBook.sicilianOrangeSalt(),
                    ingredientID: "blood-orange-zest", aging: "Wet-aged")
    }

    static func beefBourguignon() -> EmberRecipe {
        EmberRecipe(id: "beef-bourguignon", name: "Beef Bourguignon",
                    protein: .beef, method: .braise, targetTemperature: 93, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.redWineReduction(), spiceProfile: EmberSeasoningBook.bouquetGarniRub(),
                    ingredientID: "burgundy-verjus", aging: "Overnight salt")
    }

    static func blackenedNewYorkStrip() -> EmberRecipe {
        EmberRecipe(id: "blackened-new-york-strip", name: "Blackened New York Strip",
                    protein: .beef, method: .pan, targetTemperature: 57, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.creoleMustard(), spiceProfile: EmberSeasoningBook.blackeningSpice(),
                    ingredientID: "file-powder", aging: "Wet-aged")
    }

    static func redCookedBeefShin() -> EmberRecipe {
        EmberRecipe(id: "red-cooked-beef-shin", name: "Red-Cooked Beef Shin",
                    protein: .beef, method: .braise, targetTemperature: 93, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.redCookingSoy(), spiceProfile: EmberSeasoningBook.starAniseDust(),
                    ingredientID: "aged-shaoxing-wine", aging: "Overnight salt")
    }

    static func bologneseBeefRagu() -> EmberRecipe {
        EmberRecipe(id: "bolognese-beef-ragu", name: "Bolognese Beef Ragù",
                    protein: .beef, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.whiteWineSoffritto(), spiceProfile: EmberSeasoningBook.nutmegSage(),
                    ingredientID: "whole-mace-blades", aging: "Overnight salt")
    }

    static func pepperBarkBrisket() -> EmberRecipe {
        EmberRecipe(id: "pepper-bark-brisket", name: "Pepper-Bark Brisket",
                    protein: .beef, method: .smoke, targetTemperature: 94, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.beefStockMop(), spiceProfile: EmberSeasoningBook.saltAndPepperBark(),
                    ingredientID: "mesquite-smoked-salt", aging: "Overnight salt")
    }

    static func lemongrassBeefCubes() -> EmberRecipe {
        EmberRecipe(id: "lemongrass-beef-cubes", name: "Lemongrass Beef Cubes",
                    protein: .beef, method: .griddle, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.lemongrassFishSauce(), spiceProfile: EmberSeasoningBook.turmericShallot(),
                    ingredientID: "phu-quoc-pepper", aging: "Fresh cut")
    }

    static func jerkBeefFlapSteak() -> EmberRecipe {
        EmberRecipe(id: "jerk-beef-flap-steak", name: "Jerk Beef Flap Steak",
                    protein: .beef, method: .grill, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.scallionJerkPaste(), spiceProfile: EmberSeasoningBook.pimentoJerkSpice(),
                    ingredientID: "pimento-wood-salt", aging: "Overnight salt")
    }

    static func istanbulBeefShish() -> EmberRecipe {
        EmberRecipe(id: "istanbul-beef-shish", name: "Istanbul Beef Shish",
                    protein: .beef, method: .grill, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.onionYogurt(), spiceProfile: EmberSeasoningBook.urfaChilli(),
                    ingredientID: "urfa-biber", aging: "Overnight salt")
    }

    static func lagerBeefShortRibs() -> EmberRecipe {
        EmberRecipe(id: "lager-beef-short-ribs", name: "Lager Beef Short Ribs",
                    protein: .beef, method: .braise, targetTemperature: 94, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.darkLager(), spiceProfile: EmberSeasoningBook.carawaySalt(),
                    ingredientID: "bavarian-malt-extract", aging: "Overnight salt")
    }

    static func saffronBeefBarg() -> EmberRecipe {
        EmberRecipe(id: "saffron-beef-barg", name: "Saffron Beef Barg",
                    protein: .beef, method: .grill, targetTemperature: 58, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.saffronLemon(), spiceProfile: EmberSeasoningBook.sumacDust(),
                    ingredientID: "saffron-threads", aging: "Overnight salt")
    }

    static func greenChileFlatIron() -> EmberRecipe {
        EmberRecipe(id: "green-chile-flat-iron", name: "Green Chile Flat Iron",
                    protein: .beef, method: .grill, targetTemperature: 58, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.greenChileButtermilk(), spiceProfile: EmberSeasoningBook.blueCornSpice(),
                    ingredientID: "hatch-green-chile", aging: "Overnight salt")
    }

    static func teriyakiBeefTips() -> EmberRecipe {
        EmberRecipe(id: "teriyaki-beef-tips", name: "Teriyaki Beef Tips",
                    protein: .beef, method: .broil, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.teriyakiTare(), spiceProfile: EmberSeasoningBook.shichimiBlend(),
                    ingredientID: "sudachi-peel", aging: "Fresh cut")
    }

    static func mapleBeefTriTip() -> EmberRecipe {
        EmberRecipe(id: "maple-beef-tri-tip", name: "Maple Beef Tri-Tip",
                    protein: .beef, method: .smoke, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.mapleJuniper(), spiceProfile: EmberSeasoningBook.maplePepper(),
                    ingredientID: "birch-syrup", aging: "Overnight salt")
    }

    static func baroloBeefChuck() -> EmberRecipe {
        EmberRecipe(id: "barolo-beef-chuck", name: "Barolo Beef Chuck",
                    protein: .beef, method: .braise, targetTemperature: 93, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.baroloWine(), spiceProfile: EmberSeasoningBook.rosemaryJuniper(),
                    ingredientID: "piedmont-hazelnuts", aging: "Overnight salt")
    }

    static func achioteBeefBavette() -> EmberRecipe {
        EmberRecipe(id: "achiote-beef-bavette", name: "Achiote Beef Bavette",
                    protein: .beef, method: .grill, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.orangeAchiote(), spiceProfile: EmberSeasoningBook.mexicanEpazote(),
                    ingredientID: "annatto-seed-oil", aging: "Overnight salt")
    }

    static func javaneseBeefSatay() -> EmberRecipe {
        EmberRecipe(id: "javanese-beef-satay", name: "Javanese Beef Satay",
                    protein: .beef, method: .grill, targetTemperature: 62, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.kecapManisGlaze(), spiceProfile: EmberSeasoningBook.corianderPeanutRub(),
                    ingredientID: "candlenut-paste", aging: "Fresh cut")
    }

    static func filipinoBeefAdobo() -> EmberRecipe {
        EmberRecipe(id: "filipino-beef-adobo", name: "Filipino Beef Adobo",
                    protein: .beef, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.caneVinegarSoy(), spiceProfile: EmberSeasoningBook.garlicBaySalt(),
                    ingredientID: "coconut-vinegar", aging: "Overnight salt")
    }

    static func basqueBeefTxuleta() -> EmberRecipe {
        EmberRecipe(id: "basque-beef-txuleta", name: "Basque Beef Txuleta",
                    protein: .beef, method: .grill, targetTemperature: 55, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.txakoliGarlic(), spiceProfile: EmberSeasoningBook.espelettePepper(),
                    ingredientID: "piment-despelette", aging: "Dry-aged")
    }

    static func bretonHangerSteak() -> EmberRecipe {
        EmberRecipe(id: "breton-hanger-steak", name: "Breton Hanger Steak",
                    protein: .beef, method: .pan, targetTemperature: 58, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.saltedCiderButter(), spiceProfile: EmberSeasoningBook.buckwheatPepper(),
                    ingredientID: "buckwheat-groats", aging: "Wet-aged")
    }

    static func keralaPepperBeef() -> EmberRecipe {
        EmberRecipe(id: "kerala-pepper-beef", name: "Kerala Pepper Beef",
                    protein: .beef, method: .braise, targetTemperature: 91, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.coconutTamarind(), spiceProfile: EmberSeasoningBook.curryLeafPepper(),
                    ingredientID: "malabar-black-pepper", aging: "Overnight salt")
    }

    static func berbereBeefTibs() -> EmberRecipe {
        EmberRecipe(id: "berbere-beef-tibs", name: "Berbere Beef Tibs",
                    protein: .beef, method: .griddle, targetTemperature: 64, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.spicedClarifiedButter(), spiceProfile: EmberSeasoningBook.berbereSpice(),
                    ingredientID: "ethiopian-korarima", aging: "Fresh cut")
    }

    static func stoutBeefShin() -> EmberRecipe {
        EmberRecipe(id: "stout-beef-shin", name: "Stout Beef Shin",
                    protein: .beef, method: .braise, targetTemperature: 93, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.irishStout(), spiceProfile: EmberSeasoningBook.heatherThyme(),
                    ingredientID: "barrel-aged-malt-vinegar", aging: "Overnight salt")
    }

    static func highlandFlatIron() -> EmberRecipe {
        EmberRecipe(id: "highland-flat-iron", name: "Highland Flat Iron",
                    protein: .beef, method: .pan, targetTemperature: 58, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.whiskyHoney(), spiceProfile: EmberSeasoningBook.heatherPepper(),
                    ingredientID: "heather-honey", aging: "Wet-aged")
    }

    static func vienneseBeefSchnitzel() -> EmberRecipe {
        EmberRecipe(id: "viennese-beef-schnitzel", name: "Viennese Beef Schnitzel",
                    protein: .beef, method: .pan, targetTemperature: 69, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.lemonEggWash(), spiceProfile: EmberSeasoningBook.goldenBreadCrumb(),
                    ingredientID: "pumpkin-seed-crumb", aging: "Fresh cut")
    }

    static func hungarianBeefGoulash() -> EmberRecipe {
        EmberRecipe(id: "hungarian-beef-goulash", name: "Hungarian Beef Goulash",
                    protein: .beef, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.paprikaSourCream(), spiceProfile: EmberSeasoningBook.carawayPaprika(),
                    ingredientID: "hungarian-rose-paprika", aging: "Overnight salt")
    }

    static func georgianBeefMtsvadi() -> EmberRecipe {
        EmberRecipe(id: "georgian-beef-mtsvadi", name: "Georgian Beef Mtsvadi",
                    protein: .beef, method: .grill, targetTemperature: 61, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pomegranateOnion(), spiceProfile: EmberSeasoningBook.blueFenugreek(),
                    ingredientID: "blue-fenugreek-seed", aging: "Overnight salt")
    }

    static func beefHeartAnticuchos() -> EmberRecipe {
        EmberRecipe(id: "beef-heart-anticuchos", name: "Beef Heart Anticuchos",
                    protein: .beef, method: .grill, targetTemperature: 67, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.ajiPancaPaste(), spiceProfile: EmberSeasoningBook.andeanCumin(),
                    ingredientID: "aji-amarillo-paste", aging: "Overnight salt")
    }

    static func uruguayanPicanha() -> EmberRecipe {
        EmberRecipe(id: "uruguayan-picanha", name: "Uruguayan Picanha",
                    protein: .beef, method: .grill, targetTemperature: 58, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.garlicParsleyOil(), spiceProfile: EmberSeasoningBook.coastalFlakeSalt(),
                    ingredientID: "hand-raked-sea-salt", aging: "Wet-aged")
    }

    static func churrascoRumpCap() -> EmberRecipe {
        EmberRecipe(id: "churrasco-rump-cap", name: "Churrasco Rump Cap",
                    protein: .beef, method: .grill, targetTemperature: 57, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.limeCachaca(), spiceProfile: EmberSeasoningBook.churrascoGarlicSalt(),
                    ingredientID: "roasted-cassava-crumb", aging: "Wet-aged")
    }

    static func pineappleBeefKabobs() -> EmberRecipe {
        EmberRecipe(id: "pineapple-beef-kabobs", name: "Pineapple Beef Kabobs",
                    protein: .beef, method: .grill, targetTemperature: 61, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.pineappleShoyu(), spiceProfile: EmberSeasoningBook.gingerSeaSalt(),
                    ingredientID: "molasses-pineapple-syrup", aging: "Fresh cut")
    }

    static func mapleMustardBeefRoast() -> EmberRecipe {
        EmberRecipe(id: "maple-mustard-beef-roast", name: "Maple Mustard Beef Roast",
                    protein: .beef, method: .roast, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.mapleMustard(), spiceProfile: EmberSeasoningBook.celerySeedPepper(),
                    ingredientID: "maple-sugar-flakes", aging: "Wet-aged")
    }

    static func romescoBeefFlank() -> EmberRecipe {
        EmberRecipe(id: "romesco-beef-flank", name: "Romesco Beef Flank",
                    protein: .beef, method: .grill, targetTemperature: 59, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.romescoOil(), spiceProfile: EmberSeasoningBook.marconaAlmondCrust(),
                    ingredientID: "marcona-almonds", aging: "Overnight salt")
    }

    static func sherryBeefSolomillo() -> EmberRecipe {
        EmberRecipe(id: "sherry-beef-solomillo", name: "Sherry Beef Solomillo",
                    protein: .beef, method: .pan, targetTemperature: 57, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.sherryGarlic(), spiceProfile: EmberSeasoningBook.smokedSweetPaprika(),
                    ingredientID: "jerez-sherry-vinegar", aging: "Wet-aged")
    }

    static func welshBraisedBeef() -> EmberRecipe {
        EmberRecipe(id: "welsh-braised-beef", name: "Welsh Braised Beef",
                    protein: .beef, method: .braise, targetTemperature: 93, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.leekButtermilk(), spiceProfile: EmberSeasoningBook.mustardLeekSalt(),
                    ingredientID: "anglesey-sea-salt", aging: "Overnight salt")
    }

    static func lingonberryBeefRoulade() -> EmberRecipe {
        EmberRecipe(id: "lingonberry-beef-roulade", name: "Lingonberry Beef Roulade",
                    protein: .beef, method: .braise, targetTemperature: 88, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.lingonberryGlaze(), spiceProfile: EmberSeasoningBook.dillJuniper(),
                    ingredientID: "wild-lingonberry-preserve", aging: "Overnight salt")
    }

    static func danishPotRoast() -> EmberRecipe {
        EmberRecipe(id: "danish-pot-roast", name: "Danish Pot Roast",
                    protein: .beef, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.brownAleMustard(), spiceProfile: EmberSeasoningBook.dillSeedSalt(),
                    ingredientID: "smoked-dill-salt", aging: "Overnight salt")
    }

    static func capeBeefSosaties() -> EmberRecipe {
        EmberRecipe(id: "cape-beef-sosaties", name: "Cape Beef Sosaties",
                    protein: .beef, method: .grill, targetTemperature: 62, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.apricotCurryGlaze(), spiceProfile: EmberSeasoningBook.capeMasala(),
                    ingredientID: "cape-apricot-preserve", aging: "Overnight salt")
    }

    static func manukaBeefSirloin() -> EmberRecipe {
        EmberRecipe(id: "manuka-beef-sirloin", name: "Manuka Beef Sirloin",
                    protein: .beef, method: .grill, targetTemperature: 58, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.manukaMustard(), spiceProfile: EmberSeasoningBook.horopitoPepper(),
                    ingredientID: "horopito-leaf", aging: "Wet-aged")
    }

    static func shirazBeefOysterBlade() -> EmberRecipe {
        EmberRecipe(id: "shiraz-beef-oyster-blade", name: "Shiraz Beef Oyster Blade",
                    protein: .beef, method: .braise, targetTemperature: 93, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.shirazShallot(), spiceProfile: EmberSeasoningBook.lemonMyrtleSalt(),
                    ingredientID: "lemon-myrtle-leaf", aging: "Overnight salt")
    }

    static func cretanBeefStew() -> EmberRecipe {
        EmberRecipe(id: "cretan-beef-stew", name: "Cretan Beef Stew",
                    protein: .beef, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.thymeHoneyLemon(), spiceProfile: EmberSeasoningBook.cretanMarjoram(),
                    ingredientID: "cretan-thyme-honey", aging: "Overnight salt")
    }

    static func gingerScallionBeef() -> EmberRecipe {
        EmberRecipe(id: "ginger-scallion-beef", name: "Ginger Scallion Beef",
                    protein: .beef, method: .griddle, targetTemperature: 63, difficulty: 1,
                    marinadeProfile: EmberMarinadeBook.hainanGingerOil(), spiceProfile: EmberSeasoningBook.whitePepperSalt(),
                    ingredientID: "muntok-white-pepper", aging: "Fresh cut")
    }

    static func charSiuBeefRibs() -> EmberRecipe {
        EmberRecipe(id: "char-siu-beef-ribs", name: "Char Siu Beef Ribs",
                    protein: .beef, method: .roast, targetTemperature: 92, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.charSiuGlaze(), spiceProfile: EmberSeasoningBook.fiveSpicePowder(),
                    ingredientID: "red-fermented-bean-curd", aging: "Overnight salt")
    }

    static func northernThaiBeefStrips() -> EmberRecipe {
        EmberRecipe(id: "northern-thai-beef-strips", name: "Northern Thai Beef Strips",
                    protein: .beef, method: .griddle, targetTemperature: 62, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.northernCurryPaste(), spiceProfile: EmberSeasoningBook.roastedRicePowder(),
                    ingredientID: "makrut-lime-rind", aging: "Fresh cut")
    }

    static func nashvilleHotBeefCutlet() -> EmberRecipe {
        EmberRecipe(id: "nashville-hot-beef-cutlet", name: "Nashville Hot Beef Cutlet",
                    protein: .beef, method: .pan, targetTemperature: 69, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pickleButtermilk(), spiceProfile: EmberSeasoningBook.cayenneCrust(),
                    ingredientID: "aged-cayenne-flakes", aging: "Fresh cut")
    }

    static func saikyoBeefTenderloin() -> EmberRecipe {
        EmberRecipe(id: "saikyo-beef-tenderloin", name: "Saikyo Beef Tenderloin",
                    protein: .beef, method: .broil, targetTemperature: 56, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.saikyoMiso(), spiceProfile: EmberSeasoningBook.yuzuSesame(),
                    ingredientID: "yuzu-kosho", aging: "Wet-aged")
    }

    static func cuminBeefRibbons() -> EmberRecipe {
        EmberRecipe(id: "cumin-beef-ribbons", name: "Cumin Beef Ribbons",
                    protein: .beef, method: .griddle, targetTemperature: 64, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.blackVinegarGarlic(), spiceProfile: EmberSeasoningBook.xianCuminChilli(),
                    ingredientID: "wild-cumin-seed", aging: "Fresh cut")
    }

    static func bohemianBeefRoast() -> EmberRecipe {
        EmberRecipe(id: "bohemian-beef-roast", name: "Bohemian Beef Roast",
                    protein: .beef, method: .braise, targetTemperature: 92, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.pilsnerOnion(), spiceProfile: EmberSeasoningBook.bohemianMarjoram(),
                    ingredientID: "czech-caraway-seed", aging: "Overnight salt")
    }

    static func chermoulaBeefKebabs() -> EmberRecipe {
        EmberRecipe(id: "chermoula-beef-kebabs", name: "Chermoula Beef Kebabs",
                    protein: .beef, method: .grill, targetTemperature: 62, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.chermoula(), spiceProfile: EmberSeasoningBook.chermoulaCumin(),
                    ingredientID: "argan-culinary-oil", aging: "Overnight salt")
    }

    static func mustardCrustedBeefFillet() -> EmberRecipe {
        EmberRecipe(id: "mustard-crusted-beef-fillet", name: "Mustard-Crusted Beef Fillet",
                    protein: .beef, method: .roast, targetTemperature: 57, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.grainMustardVerjus(), spiceProfile: EmberSeasoningBook.mustardSeedCrumb(),
                    ingredientID: "brown-mustard-seeds", aging: "Wet-aged")
    }

    static func coconutLimeBeefSkewers() -> EmberRecipe {
        EmberRecipe(id: "coconut-lime-beef-skewers", name: "Coconut-Lime Beef Skewers",
                    protein: .beef, method: .grill, targetTemperature: 62, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.limeCoconutCream(), spiceProfile: EmberSeasoningBook.toastedCoconutSalt(),
                    ingredientID: "tahitian-vanilla-salt", aging: "Overnight salt")
    }

    static func myrtleBeefRump() -> EmberRecipe {
        EmberRecipe(id: "myrtle-beef-rump", name: "Myrtle Beef Rump",
                    protein: .beef, method: .roast, targetTemperature: 60, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.myrtleOliveOil(), spiceProfile: EmberSeasoningBook.sardinianFennelSalt(),
                    ingredientID: "myrtle-berries", aging: "Wet-aged")
    }

    static func criollaStripLoin() -> EmberRecipe {
        EmberRecipe(id: "criolla-strip-loin", name: "Criolla Strip Loin",
                    protein: .beef, method: .grill, targetTemperature: 58, difficulty: 2,
                    marinadeProfile: EmberMarinadeBook.salsaCriolla(), spiceProfile: EmberSeasoningBook.ajiMolido(),
                    ingredientID: "calchaqui-paprika", aging: "Dry-aged")
    }

    static func pearCiderBeefCheek() -> EmberRecipe {
        EmberRecipe(id: "pear-cider-beef-cheek", name: "Pear Cider Beef Cheek",
                    protein: .beef, method: .braise, targetTemperature: 94, difficulty: 3,
                    marinadeProfile: EmberMarinadeBook.pearCiderGlaze(), spiceProfile: EmberSeasoningBook.sageAndCelerySalt(),
                    ingredientID: "perry-vinegar", aging: "Overnight salt")
    }
}
