import Foundation

enum EmberToolIndex {
    static func equipment() -> [EmberEquipment] {
        [
            castIronSkillet(), coalBasket(), roastingRack(), dutchOven(),
            smokerBaffle(), salamanderRack(), poachingInsert(), steelPlancha(),
            bastingSpoon(), grillTongs(), convectionFan(), braisingCartouche(),
            waterPan(), broilerShield(), perforatedLadle(), griddlePress(),
            surfaceThermometer(), grateProbe(), twinOvenProbe(), simmerSensor(),
            smokeDamper(), broilerThermocouple(), circulatingBath(), zoneThermostat()
        ]
    }

    static func castIronSkillet() -> EmberEquipment {
        EmberEquipment(id: "cast-iron-skillet", name: "Cast-Iron Skillet",
                       subtitle: "Heavy iron holds a steady searing temperature as the cut lands.",
                       symbol: "frying.pan", method: .pan, baseCost: 40)
    }

    static func coalBasket() -> EmberEquipment {
        EmberEquipment(id: "coal-basket", name: "Coal Basket",
                       subtitle: "A divided fuel bed keeps a hot searing zone beside a gentler finishing zone.",
                       symbol: "flame", method: .grill, baseCost: 45)
    }

    static func roastingRack() -> EmberEquipment {
        EmberEquipment(id: "roasting-rack", name: "Roasting Rack",
                       subtitle: "An elevated rack lets warm air circulate evenly around the cut.",
                       symbol: "square.grid.3x3", method: .roast, baseCost: 40)
    }

    static func dutchOven() -> EmberEquipment {
        EmberEquipment(id: "dutch-oven", name: "Dutch Oven",
                       subtitle: "A tight-fitting lid holds moisture during a long braise.",
                       symbol: "takeoutbag.and.cup.and.straw", method: .braise, baseCost: 45)
    }

    static func smokerBaffle() -> EmberEquipment {
        EmberEquipment(id: "smoker-baffle", name: "Smoker Baffle",
                       subtitle: "A steel baffle spreads heat before it reaches the smoking grate.",
                       symbol: "smoke", method: .smoke, baseCost: 50)
    }

    static func salamanderRack() -> EmberEquipment {
        EmberEquipment(id: "salamander-rack", name: "Salamander Rack",
                       subtitle: "A height-adjustable rack keeps the cut an even distance from the flame.",
                       symbol: "line.3.horizontal", method: .broil, baseCost: 40)
    }

    static func poachingInsert() -> EmberEquipment {
        EmberEquipment(id: "poaching-insert", name: "Poaching Insert",
                       subtitle: "A perforated insert keeps delicate cuts clear of the hottest metal.",
                       symbol: "drop", method: .poach, baseCost: 40)
    }

    static func steelPlancha() -> EmberEquipment {
        EmberEquipment(id: "steel-plancha", name: "Steel Plancha",
                       subtitle: "A thick steel plate spreads the burner heat across the entire surface.",
                       symbol: "square.split.bottomrightquarter", method: .griddle, baseCost: 45)
    }

    static func bastingSpoon() -> EmberEquipment {
        EmberEquipment(id: "basting-spoon", name: "Basting Spoon",
                       subtitle: "A deep bowl returns a steady stream of hot butter over the top of the cut.",
                       symbol: "fork.knife", method: .pan, baseCost: 55)
    }

    static func grillTongs() -> EmberEquipment {
        EmberEquipment(id: "grill-tongs", name: "Grill Tongs",
                       subtitle: "Long, sprung jaws turn small cuts without squeezing the center.",
                       symbol: "wrench.adjustable", method: .grill, baseCost: 60)
    }

    static func convectionFan() -> EmberEquipment {
        EmberEquipment(id: "convection-fan", name: "Convection Fan",
                       subtitle: "A variable fan evens out hotter corners of the oven.",
                       symbol: "fan", method: .roast, baseCost: 65)
    }

    static func braisingCartouche() -> EmberEquipment {
        EmberEquipment(id: "braising-cartouche", name: "Braising Cartouche",
                       subtitle: "A fitted cover protects exposed meat above the braising liquid.",
                       symbol: "circle.dashed", method: .braise, baseCost: 55)
    }

    static func waterPan() -> EmberEquipment {
        EmberEquipment(id: "water-pan", name: "Water Pan",
                       subtitle: "A broad water pan buffers heat spikes inside the smoker.",
                       symbol: "humidity", method: .smoke, baseCost: 60)
    }

    static func broilerShield() -> EmberEquipment {
        EmberEquipment(id: "broiler-shield", name: "Broiler Shield",
                       subtitle: "An adjustable shield protects thin ends under strong top heat.",
                       symbol: "shield.lefthalf.filled", method: .broil, baseCost: 55)
    }

    static func perforatedLadle() -> EmberEquipment {
        EmberEquipment(id: "perforated-ladle", name: "Perforated Ladle",
                       subtitle: "A wide ladle lifts tender cuts cleanly from their cooking liquor.",
                       symbol: "drop.circle", method: .poach, baseCost: 50)
    }

    static func griddlePress() -> EmberEquipment {
        EmberEquipment(id: "griddle-press", name: "Griddle Press",
                       subtitle: "A flat weighted press improves contact across an uneven cut.",
                       symbol: "rectangle.compress.vertical", method: .griddle, baseCost: 60)
    }

    static func surfaceThermometer() -> EmberEquipment {
        EmberEquipment(id: "surface-thermometer", name: "Surface Thermometer",
                       subtitle: "An infrared reading helps the cook judge a hot skillet at a glance.",
                       symbol: "thermometer.medium", method: .pan, baseCost: 80)
    }

    static func grateProbe() -> EmberEquipment {
        EmberEquipment(id: "grate-probe", name: "Grate Probe",
                       subtitle: "A grate-level probe tracks the heat exactly where the meat sits.",
                       symbol: "thermometer.variable", method: .grill, baseCost: 80)
    }

    static func twinOvenProbe() -> EmberEquipment {
        EmberEquipment(id: "twin-oven-probe", name: "Twin Oven Probe",
                       subtitle: "Twin sensors compare the oven air and the center of the roast.",
                       symbol: "thermometer", method: .roast, baseCost: 85)
    }

    static func simmerSensor() -> EmberEquipment {
        EmberEquipment(id: "simmer-sensor", name: "Simmer Sensor",
                       subtitle: "A liquid sensor catches heat changes beneath the lid.",
                       symbol: "waveform.path.ecg", method: .braise, baseCost: 75)
    }

    static func smokeDamper() -> EmberEquipment {
        EmberEquipment(id: "smoke-damper", name: "Smoke Damper",
                       subtitle: "A fine-adjustment damper controls airflow around slow-smoking cuts.",
                       symbol: "dial.medium", method: .smoke, baseCost: 85)
    }

    static func broilerThermocouple() -> EmberEquipment {
        EmberEquipment(id: "broiler-thermocouple", name: "Broiler Thermocouple",
                       subtitle: "A quick-reading sensor follows sudden changes under the broiler.",
                       symbol: "gauge.with.dots.needle.67percent", method: .broil, baseCost: 80)
    }

    static func circulatingBath() -> EmberEquipment {
        EmberEquipment(id: "circulating-bath", name: "Circulating Bath",
                       subtitle: "Constant circulation keeps poaching liquid at a steady temperature.",
                       symbol: "water.waves", method: .poach, baseCost: 85)
    }

    static func zoneThermostat() -> EmberEquipment {
        EmberEquipment(id: "zone-thermostat", name: "Zone Thermostat",
                       subtitle: "Independent surface zones allow quick changes from searing to finishing.",
                       symbol: "slider.horizontal.3", method: .griddle, baseCost: 80)
    }
}
