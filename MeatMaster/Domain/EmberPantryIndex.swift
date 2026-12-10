import Foundation

enum EmberPantryIndex {
    static func ingredients() -> [EmberIngredient] {
        [
            kampotBlackPepper(), wildWinterSavory(), wildFennelPollen(), patagonianFlakeSalt(),
            freshSanshoBerries(), perillaSeedPowder(), smokedPasillaChile(), moroccanPreservedLemon(),
            lebaneseAllspice(), mountainOregano(), kashmiriChilli(), greenSichuanPepper(),
            sevilleOrangeJuice(), greenPeppercorns(), hickorySmokedPaprika(), palmSugarSyrup(),
            pommeauReduction(), africanBirdsEyeChilli(), bloodOrangeZest(), burgundyVerjus(),
            filePowder(), agedShaoxingWine(), wholeMaceBlades(), mesquiteSmokedSalt(),
            phuQuocPepper(), pimentoWoodSalt(), urfaBiber(), bavarianMaltExtract(),
            saffronThreads(), hatchGreenChile(), sudachiPeel(), birchSyrup(),
            piedmontHazelnuts(), annattoSeedOil(), candlenutPaste(), coconutVinegar(),
            pimentDespelette(), buckwheatGroats(), malabarBlackPepper(), ethiopianKorarima(),
            barrelAgedMaltVinegar(), heatherHoney(), pumpkinSeedCrumb(), hungarianRosePaprika(),
            blueFenugreekSeed(), ajiAmarilloPaste(), handRakedSeaSalt(), roastedCassavaCrumb(),
            molassesPineappleSyrup(), mapleSugarFlakes(), marconaAlmonds(), jerezSherryVinegar(),
            angleseySeaSalt(), wildLingonberryPreserve(), smokedDillSalt(), capeApricotPreserve(),
            horopitoLeaf(), lemonMyrtleLeaf(), cretanThymeHoney(), muntokWhitePepper(),
            redFermentedBeanCurd(), makrutLimeRind(), agedCayenneFlakes(), yuzuKosho(),
            wildCuminSeed(), czechCarawaySeed(), arganCulinaryOil(), brownMustardSeeds(),
            tahitianVanillaSalt(), myrtleBerries(), calchaquiPaprika(), perryVinegar()
        ]
    }

    static func kampotBlackPepper() -> EmberIngredient {
        EmberIngredient(id: "kampot-black-pepper", name: "Kampot black pepper",
                        subtitle: "A floral peppercorn with a long, warm finish.",
                        symbol: "leaf", price: 30, use: .spice)
    }

    static func wildWinterSavory() -> EmberIngredient {
        EmberIngredient(id: "wild-winter-savory", name: "Wild winter savory",
                        subtitle: "A peppery mountain herb with a piney finish.",
                        symbol: "leaf", price: 45, use: .spice)
    }

    static func wildFennelPollen() -> EmberIngredient {
        EmberIngredient(id: "wild-fennel-pollen", name: "Wild fennel pollen",
                        subtitle: "A fine aromatic dust with notes of anise.",
                        symbol: "leaf", price: 60, use: .spice)
    }

    static func patagonianFlakeSalt() -> EmberIngredient {
        EmberIngredient(id: "patagonian-flake-salt", name: "Patagonian flake salt",
                        subtitle: "Broad salt crystals with a delicate crunch.",
                        symbol: "leaf", price: 75, use: .spice)
    }

    static func freshSanshoBerries() -> EmberIngredient {
        EmberIngredient(id: "fresh-sansho-berries", name: "Fresh sansho berries",
                        subtitle: "Green Japanese pepper berries with a lemon aroma.",
                        symbol: "leaf", price: 90, use: .spice)
    }

    static func perillaSeedPowder() -> EmberIngredient {
        EmberIngredient(id: "perilla-seed-powder", name: "Perilla seed powder",
                        subtitle: "A nutty seed powder with an earthy aroma.",
                        symbol: "leaf", price: 40, use: .spice)
    }

    static func smokedPasillaChile() -> EmberIngredient {
        EmberIngredient(id: "smoked-pasilla-chile", name: "Smoked pasilla chile",
                        subtitle: "A slowly smoked chile with raisin notes.",
                        symbol: "drop", price: 55, use: .marinade)
    }

    static func moroccanPreservedLemon() -> EmberIngredient {
        EmberIngredient(id: "moroccan-preserved-lemon", name: "Moroccan preserved lemon",
                        subtitle: "Salt-cured rind with a concentrated citrus perfume.",
                        symbol: "drop", price: 70, use: .marinade)
    }

    static func lebaneseAllspice() -> EmberIngredient {
        EmberIngredient(id: "lebanese-allspice", name: "Lebanese allspice",
                        subtitle: "Fragrant berries with clove and cinnamon notes.",
                        symbol: "leaf", price: 85, use: .spice)
    }

    static func mountainOregano() -> EmberIngredient {
        EmberIngredient(id: "mountain-oregano", name: "Mountain oregano",
                        subtitle: "Small aromatic leaves gathered for their resinous scent.",
                        symbol: "leaf", price: 35, use: .spice)
    }

    static func kashmiriChilli() -> EmberIngredient {
        EmberIngredient(id: "kashmiri-chilli", name: "Kashmiri chilli",
                        subtitle: "A red pepper prized for vivid color and mellow heat.",
                        symbol: "leaf", price: 50, use: .spice)
    }

    static func greenSichuanPepper() -> EmberIngredient {
        EmberIngredient(id: "green-sichuan-pepper", name: "Green Sichuan pepper",
                        subtitle: "Citrusy green husks with a bright tingling finish.",
                        symbol: "leaf", price: 65, use: .spice)
    }

    static func sevilleOrangeJuice() -> EmberIngredient {
        EmberIngredient(id: "seville-orange-juice", name: "Seville orange juice",
                        subtitle: "A fragrant orange juice with a sharp bitter note.",
                        symbol: "drop", price: 80, use: .marinade)
    }

    static func greenPeppercorns() -> EmberIngredient {
        EmberIngredient(id: "green-peppercorns", name: "Green peppercorns",
                        subtitle: "Tender brined peppercorns with a fresh herbal bite.",
                        symbol: "leaf", price: 30, use: .spice)
    }

    static func hickorySmokedPaprika() -> EmberIngredient {
        EmberIngredient(id: "hickory-smoked-paprika", name: "Hickory smoked paprika",
                        subtitle: "Sweet paprika slowly smoked over hickory.",
                        symbol: "leaf", price: 45, use: .spice)
    }

    static func palmSugarSyrup() -> EmberIngredient {
        EmberIngredient(id: "palm-sugar-syrup", name: "Palm sugar syrup",
                        subtitle: "A smooth golden syrup with a soft caramel flavor.",
                        symbol: "drop", price: 60, use: .marinade)
    }

    static func pommeauReduction() -> EmberIngredient {
        EmberIngredient(id: "pommeau-reduction", name: "Pommeau reduction",
                        subtitle: "A concentrated apple reduction with toasted notes.",
                        symbol: "drop", price: 75, use: .marinade)
    }

    static func africanBirdsEyeChilli() -> EmberIngredient {
        EmberIngredient(id: "african-birds-eye-chilli", name: "African bird's eye chilli",
                        subtitle: "A small bright chilli with a quick, intense heat.",
                        symbol: "drop", price: 90, use: .marinade)
    }

    static func bloodOrangeZest() -> EmberIngredient {
        EmberIngredient(id: "blood-orange-zest", name: "Blood orange zest",
                        subtitle: "Aromatic red-orange peel with a bittersweet note.",
                        symbol: "leaf", price: 40, use: .spice)
    }

    static func burgundyVerjus() -> EmberIngredient {
        EmberIngredient(id: "burgundy-verjus", name: "Burgundy verjus",
                        subtitle: "Unripe grape juice with a delicate sour finish.",
                        symbol: "drop", price: 55, use: .marinade)
    }

    static func filePowder() -> EmberIngredient {
        EmberIngredient(id: "file-powder", name: "Filé powder",
                        subtitle: "Ground sassafras leaves with a green, earthy aroma.",
                        symbol: "leaf", price: 70, use: .spice)
    }

    static func agedShaoxingWine() -> EmberIngredient {
        EmberIngredient(id: "aged-shaoxing-wine", name: "Aged Shaoxing wine",
                        subtitle: "Rice wine with a round, nutty aroma.",
                        symbol: "drop", price: 85, use: .marinade)
    }

    static func wholeMaceBlades() -> EmberIngredient {
        EmberIngredient(id: "whole-mace-blades", name: "Whole mace blades",
                        subtitle: "A floral spice wrapped around the nutmeg seed.",
                        symbol: "leaf", price: 35, use: .spice)
    }

    static func mesquiteSmokedSalt() -> EmberIngredient {
        EmberIngredient(id: "mesquite-smoked-salt", name: "Mesquite smoked salt",
                        subtitle: "A coarse smoked salt with a deep woodsy scent.",
                        symbol: "leaf", price: 50, use: .spice)
    }

    static func phuQuocPepper() -> EmberIngredient {
        EmberIngredient(id: "phu-quoc-pepper", name: "Phú Quốc pepper",
                        subtitle: "A Vietnamese pepper with a bright camphor aroma.",
                        symbol: "leaf", price: 65, use: .spice)
    }

    static func pimentoWoodSalt() -> EmberIngredient {
        EmberIngredient(id: "pimento-wood-salt", name: "Pimento wood salt",
                        subtitle: "A smoked salt with the sweet aroma of pimento wood.",
                        symbol: "leaf", price: 80, use: .spice)
    }

    static func urfaBiber() -> EmberIngredient {
        EmberIngredient(id: "urfa-biber", name: "Urfa biber",
                        subtitle: "Dark Turkish chilli flakes with a raisin-like aroma.",
                        symbol: "leaf", price: 30, use: .spice)
    }

    static func bavarianMaltExtract() -> EmberIngredient {
        EmberIngredient(id: "bavarian-malt-extract", name: "Bavarian malt extract",
                        subtitle: "Roasted barley extract with a dark caramel note.",
                        symbol: "drop", price: 45, use: .marinade)
    }

    static func saffronThreads() -> EmberIngredient {
        EmberIngredient(id: "saffron-threads", name: "Saffron threads",
                        subtitle: "A few vivid threads with a honeyed, floral scent.",
                        symbol: "drop", price: 60, use: .marinade)
    }

    static func hatchGreenChile() -> EmberIngredient {
        EmberIngredient(id: "hatch-green-chile", name: "Hatch green chile",
                        subtitle: "Fire-roasted green chile with a grassy sweetness.",
                        symbol: "drop", price: 75, use: .marinade)
    }

    static func sudachiPeel() -> EmberIngredient {
        EmberIngredient(id: "sudachi-peel", name: "Sudachi peel",
                        subtitle: "Tart Japanese citrus peel with a fresh green scent.",
                        symbol: "leaf", price: 90, use: .spice)
    }

    static func birchSyrup() -> EmberIngredient {
        EmberIngredient(id: "birch-syrup", name: "Birch syrup",
                        subtitle: "A dark sap syrup with a mineral caramel note.",
                        symbol: "drop", price: 40, use: .marinade)
    }

    static func piedmontHazelnuts() -> EmberIngredient {
        EmberIngredient(id: "piedmont-hazelnuts", name: "Piedmont hazelnuts",
                        subtitle: "Finely ground toasted nuts give the surface a rich crunch.",
                        symbol: "leaf", price: 55, use: .spice)
    }

    static func annattoSeedOil() -> EmberIngredient {
        EmberIngredient(id: "annatto-seed-oil", name: "Annatto seed oil",
                        subtitle: "A deep orange oil with a subtle peppery aroma.",
                        symbol: "drop", price: 70, use: .marinade)
    }

    static func candlenutPaste() -> EmberIngredient {
        EmberIngredient(id: "candlenut-paste", name: "Candlenut paste",
                        subtitle: "A rich, toasted nut paste with a soft buttery aroma.",
                        symbol: "drop", price: 85, use: .marinade)
    }

    static func coconutVinegar() -> EmberIngredient {
        EmberIngredient(id: "coconut-vinegar", name: "Coconut vinegar",
                        subtitle: "A delicate vinegar with a softly sweet finish.",
                        symbol: "drop", price: 35, use: .marinade)
    }

    static func pimentDespelette() -> EmberIngredient {
        EmberIngredient(id: "piment-despelette", name: "Piment d'Espelette",
                        subtitle: "A gently fruity pepper from the Basque foothills.",
                        symbol: "leaf", price: 50, use: .spice)
    }

    static func buckwheatGroats() -> EmberIngredient {
        EmberIngredient(id: "buckwheat-groats", name: "Buckwheat groats",
                        subtitle: "Tiny toasted grains with a malty aroma and crunch.",
                        symbol: "leaf", price: 65, use: .spice)
    }

    static func malabarBlackPepper() -> EmberIngredient {
        EmberIngredient(id: "malabar-black-pepper", name: "Malabar black pepper",
                        subtitle: "Bold dark pepper from India's southwestern coast.",
                        symbol: "leaf", price: 80, use: .spice)
    }

    static func ethiopianKorarima() -> EmberIngredient {
        EmberIngredient(id: "ethiopian-korarima", name: "Ethiopian korarima",
                        subtitle: "Fragrant cardamom-like pods with a smoky note.",
                        symbol: "leaf", price: 30, use: .spice)
    }

    static func barrelAgedMaltVinegar() -> EmberIngredient {
        EmberIngredient(id: "barrel-aged-malt-vinegar", name: "Barrel-aged malt vinegar",
                        subtitle: "A rounded, toasty vinegar matured in oak.",
                        symbol: "drop", price: 45, use: .marinade)
    }

    static func heatherHoney() -> EmberIngredient {
        EmberIngredient(id: "heather-honey", name: "Heather honey",
                        subtitle: "A dark Scottish honey with an earthy floral aroma.",
                        symbol: "drop", price: 60, use: .marinade)
    }

    static func pumpkinSeedCrumb() -> EmberIngredient {
        EmberIngredient(id: "pumpkin-seed-crumb", name: "Pumpkin seed crumb",
                        subtitle: "Toasted green pumpkin seeds ground into a crunchy coating.",
                        symbol: "leaf", price: 75, use: .spice)
    }

    static func hungarianRosePaprika() -> EmberIngredient {
        EmberIngredient(id: "hungarian-rose-paprika", name: "Hungarian rose paprika",
                        subtitle: "A fragrant rosy pepper powder with a gentle bite.",
                        symbol: "leaf", price: 90, use: .spice)
    }

    static func blueFenugreekSeed() -> EmberIngredient {
        EmberIngredient(id: "blue-fenugreek-seed", name: "Blue fenugreek seed",
                        subtitle: "An aromatic seed with a delicate walnut note.",
                        symbol: "leaf", price: 40, use: .spice)
    }

    static func ajiAmarilloPaste() -> EmberIngredient {
        EmberIngredient(id: "aji-amarillo-paste", name: "Ají amarillo paste",
                        subtitle: "A bright yellow pepper paste with tropical fruit notes.",
                        symbol: "drop", price: 55, use: .marinade)
    }

    static func handRakedSeaSalt() -> EmberIngredient {
        EmberIngredient(id: "hand-raked-sea-salt", name: "Hand-raked sea salt",
                        subtitle: "Unrefined salt flakes with a clean mineral finish.",
                        symbol: "leaf", price: 70, use: .spice)
    }

    static func roastedCassavaCrumb() -> EmberIngredient {
        EmberIngredient(id: "roasted-cassava-crumb", name: "Roasted cassava crumb",
                        subtitle: "Golden toasted manioc with a delicate crunch.",
                        symbol: "leaf", price: 85, use: .spice)
    }

    static func molassesPineappleSyrup() -> EmberIngredient {
        EmberIngredient(id: "molasses-pineapple-syrup", name: "Molasses pineapple syrup",
                        subtitle: "Concentrated pineapple with a dark molasses finish.",
                        symbol: "drop", price: 35, use: .marinade)
    }

    static func mapleSugarFlakes() -> EmberIngredient {
        EmberIngredient(id: "maple-sugar-flakes", name: "Maple sugar flakes",
                        subtitle: "Delicate flakes of concentrated maple sap.",
                        symbol: "leaf", price: 50, use: .spice)
    }

    static func marconaAlmonds() -> EmberIngredient {
        EmberIngredient(id: "marcona-almonds", name: "Marcona almonds",
                        subtitle: "Round Spanish almonds with a rich buttery flavor.",
                        symbol: "leaf", price: 65, use: .spice)
    }

    static func jerezSherryVinegar() -> EmberIngredient {
        EmberIngredient(id: "jerez-sherry-vinegar", name: "Jerez sherry vinegar",
                        subtitle: "Oak-aged vinegar with a deep, nutty finish.",
                        symbol: "drop", price: 80, use: .marinade)
    }

    static func angleseySeaSalt() -> EmberIngredient {
        EmberIngredient(id: "anglesey-sea-salt", name: "Anglesey sea salt",
                        subtitle: "Crisp coastal salt flakes with a clean finish.",
                        symbol: "leaf", price: 30, use: .spice)
    }

    static func wildLingonberryPreserve() -> EmberIngredient {
        EmberIngredient(id: "wild-lingonberry-preserve", name: "Wild lingonberry preserve",
                        subtitle: "Tart northern berries cooked into a sharp preserve.",
                        symbol: "drop", price: 45, use: .marinade)
    }

    static func smokedDillSalt() -> EmberIngredient {
        EmberIngredient(id: "smoked-dill-salt", name: "Smoked dill salt",
                        subtitle: "Dill-perfumed salt with a light alder smoke note.",
                        symbol: "leaf", price: 60, use: .spice)
    }

    static func capeApricotPreserve() -> EmberIngredient {
        EmberIngredient(id: "cape-apricot-preserve", name: "Cape apricot preserve",
                        subtitle: "Sun-ripened apricots reduced into a fragrant preserve.",
                        symbol: "drop", price: 75, use: .marinade)
    }

    static func horopitoLeaf() -> EmberIngredient {
        EmberIngredient(id: "horopito-leaf", name: "Horopito leaf",
                        subtitle: "A fragrant pepper leaf native to New Zealand.",
                        symbol: "leaf", price: 90, use: .spice)
    }

    static func lemonMyrtleLeaf() -> EmberIngredient {
        EmberIngredient(id: "lemon-myrtle-leaf", name: "Lemon myrtle leaf",
                        subtitle: "A fragrant Australian leaf with a vivid lemon aroma.",
                        symbol: "leaf", price: 40, use: .spice)
    }

    static func cretanThymeHoney() -> EmberIngredient {
        EmberIngredient(id: "cretan-thyme-honey", name: "Cretan thyme honey",
                        subtitle: "Amber thyme honey with a resinous floral note.",
                        symbol: "drop", price: 55, use: .marinade)
    }

    static func muntokWhitePepper() -> EmberIngredient {
        EmberIngredient(id: "muntok-white-pepper", name: "Muntok white pepper",
                        subtitle: "Smooth white peppercorns with a gentle, earthy aroma.",
                        symbol: "leaf", price: 70, use: .spice)
    }

    static func redFermentedBeanCurd() -> EmberIngredient {
        EmberIngredient(id: "red-fermented-bean-curd", name: "Red fermented bean curd",
                        subtitle: "Salty, deeply savory bean curd with a rose-red hue.",
                        symbol: "drop", price: 85, use: .marinade)
    }

    static func makrutLimeRind() -> EmberIngredient {
        EmberIngredient(id: "makrut-lime-rind", name: "Makrut lime rind",
                        subtitle: "A deeply fragrant lime peel with a floral citrus note.",
                        symbol: "drop", price: 35, use: .marinade)
    }

    static func agedCayenneFlakes() -> EmberIngredient {
        EmberIngredient(id: "aged-cayenne-flakes", name: "Aged cayenne flakes",
                        subtitle: "Slow-dried red pepper flakes with a deep heat.",
                        symbol: "leaf", price: 50, use: .spice)
    }

    static func yuzuKosho() -> EmberIngredient {
        EmberIngredient(id: "yuzu-kosho", name: "Yuzu kosho",
                        subtitle: "A concentrated citrus-chilli seasoning from Japan.",
                        symbol: "leaf", price: 65, use: .spice)
    }

    static func wildCuminSeed() -> EmberIngredient {
        EmberIngredient(id: "wild-cumin-seed", name: "Wild cumin seed",
                        subtitle: "Small fragrant cumin seeds with an intense earthy aroma.",
                        symbol: "leaf", price: 80, use: .spice)
    }

    static func czechCarawaySeed() -> EmberIngredient {
        EmberIngredient(id: "czech-caraway-seed", name: "Czech caraway seed",
                        subtitle: "An intensely fragrant spice with citrus and anise notes.",
                        symbol: "leaf", price: 30, use: .spice)
    }

    static func arganCulinaryOil() -> EmberIngredient {
        EmberIngredient(id: "argan-culinary-oil", name: "Argan culinary oil",
                        subtitle: "Golden roasted kernel oil with a pronounced nutty aroma.",
                        symbol: "drop", price: 45, use: .marinade)
    }

    static func brownMustardSeeds() -> EmberIngredient {
        EmberIngredient(id: "brown-mustard-seeds", name: "Brown mustard seeds",
                        subtitle: "Nutty and pungent small seeds with a satisfying crunch.",
                        symbol: "leaf", price: 60, use: .spice)
    }

    static func tahitianVanillaSalt() -> EmberIngredient {
        EmberIngredient(id: "tahitian-vanilla-salt", name: "Tahitian vanilla salt",
                        subtitle: "Salt infused with the soft floral scent of vanilla.",
                        symbol: "leaf", price: 75, use: .spice)
    }

    static func myrtleBerries() -> EmberIngredient {
        EmberIngredient(id: "myrtle-berries", name: "Myrtle berries",
                        subtitle: "Dark Mediterranean berries with an aromatic pine note.",
                        symbol: "drop", price: 90, use: .marinade)
    }

    static func calchaquiPaprika() -> EmberIngredient {
        EmberIngredient(id: "calchaqui-paprika", name: "Calchaquí paprika",
                        subtitle: "Sun-dried red pepper powder with a deep, sweet aroma.",
                        symbol: "leaf", price: 40, use: .spice)
    }

    static func perryVinegar() -> EmberIngredient {
        EmberIngredient(id: "perry-vinegar", name: "Perry vinegar",
                        subtitle: "Aromatic pear cider vinegar with a softly sweet finish.",
                        symbol: "drop", price: 55, use: .marinade)
    }
}
