//
//  AdventureBrain.swift
//  MyAdventure
//
//  Created by Alex McCord on 2/8/26.
//

import Foundation

final class AdventureBrain {

    private(set) var currentNode: AdventureNode
    private let nodes: [String: AdventureNode]

    init() {

        // LAYER 1 — 3 choices
        let start = AdventureNode(
            id: "start",
            story: "🚨 WARNING: Your spaceship is losing power and drifting toward an asteroid field. What do you do first?",
            choices: [
                AdventureChoice(title: "Stabilize the ship", nextNodeID: "stabilize"),
                AdventureChoice(title: "Try an emergency landing", nextNodeID: "landing"),
                AdventureChoice(title: "Send a distress signal", nextNodeID: "distress")
            ],
            isEnding: false,
            didWin: false
        )

        // LAYER 2
        let stabilize = AdventureNode(
            id: "stabilize",
            story: "You reroute power to the thrusters. The ship steadies briefly, but something is still wrong.",
            choices: [
                AdventureChoice(title: "Go to the engine room", nextNodeID: "engineRoom"),
                AdventureChoice(title: "Check the navigation computer", nextNodeID: "navigation")
            ],
            isEnding: false,
            didWin: false
        )

        let landing = AdventureNode(
            id: "landing",
            story: "You spot a rocky moon with a flat-ish surface. Landing could save you… or destroy the ship.",
            choices: [
                AdventureChoice(title: "Aim for the flat surface", nextNodeID: "flatSurface"),
                AdventureChoice(title: "Land near the canyon (more cover)", nextNodeID: "canyon")
            ],
            isEnding: false,
            didWin: false
        )

        let distress = AdventureNode(
            id: "distress",
            story: "You broadcast a distress signal. A nearby ship responds, but you must hold together long enough.",
            choices: [
                AdventureChoice(title: "Wait and conserve power", nextNodeID: "conserve"),
                AdventureChoice(title: "Boost the signal (uses power)", nextNodeID: "boost")
            ],
            isEnding: false,
            didWin: false
        )

        // LAYER 3
        let engineRoom = AdventureNode(
            id: "engineRoom",
            story: "The engine is overheating. You can vent heat or shut down the engine to prevent an explosion.",
            choices: [
                AdventureChoice(title: "Vent heat", nextNodeID: "ventHeat"),
                AdventureChoice(title: "Shut down engine", nextNodeID: "shutdown")
            ],
            isEnding: false,
            didWin: false
        )

        let navigation = AdventureNode(
            id: "navigation",
            story: "Navigation is corrupted. You can manually pilot or run a risky auto-repair sequence.",
            choices: [
                AdventureChoice(title: "Manual pilot through asteroids", nextNodeID: "manualPilot"),
                AdventureChoice(title: "Run auto-repair", nextNodeID: "autoRepair")
            ],
            isEnding: false,
            didWin: false
        )

        let flatSurface = AdventureNode(
            id: "flatSurface",
            story: "Touchdown is rough but possible. You can deploy landing gear or belly-land to avoid gear failure.",
            choices: [
                AdventureChoice(title: "Deploy landing gear", nextNodeID: "winLanding"),
                AdventureChoice(title: "Belly-land", nextNodeID: "failCrash")
            ],
            isEnding: false,
            didWin: false
        )

        let canyon = AdventureNode(
            id: "canyon",
            story: "The canyon shields you from debris, but it’s narrow. You can attempt a careful descent or pull up.",
            choices: [
                AdventureChoice(title: "Careful descent", nextNodeID: "failCanyon"),
                AdventureChoice(title: "Pull up and try flat surface", nextNodeID: "flatSurface")
            ],
            isEnding: false,
            didWin: false
        )

        let conserve = AdventureNode(
            id: "conserve",
            story: "You shut off nonessential systems. Oxygen is fine, but you’re still drifting.",
            choices: [
                AdventureChoice(title: "Fire thrusters in short bursts", nextNodeID: "winRescue"),
                AdventureChoice(title: "Do nothing and hope", nextNodeID: "failDrift")
            ],
            isEnding: false,
            didWin: false
        )

        let boost = AdventureNode(
            id: "boost",
            story: "Boosting the signal works… but the power drain is severe. Systems begin to fail.",
            choices: [
                AdventureChoice(title: "Cut power to lights to save energy", nextNodeID: "winRescue"),
                AdventureChoice(title: "Keep boosting signal", nextNodeID: "failPowerOut")
            ],
            isEnding: false,
            didWin: false
        )

        // LAYER 4 / ENDINGS
        let ventHeat = AdventureNode(
            id: "ventHeat",
            story: "✅ Venting cools the engine. You regain control and avoid the asteroid field. You survive!",
            choices: [AdventureChoice(title: "Restart Adventure", nextNodeID: "start")],
            isEnding: true,
            didWin: true
        )

        let shutdown = AdventureNode(
            id: "shutdown",
            story: "❌ The engine shuts down safely, but you lose thrust and drift into the asteroid field.",
            choices: [AdventureChoice(title: "Restart Adventure", nextNodeID: "start")],
            isEnding: true,
            didWin: false
        )

        let manualPilot = AdventureNode(
            id: "manualPilot",
            story: "✅ You dodge the asteroids manually and stabilize the ship. That was close… but you made it!",
            choices: [AdventureChoice(title: "Restart Adventure", nextNodeID: "start")],
            isEnding: true,
            didWin: true
        )

        let autoRepair = AdventureNode(
            id: "autoRepair",
            story: "❌ Auto-repair corrupts more systems. Controls lock up at the worst moment.",
            choices: [AdventureChoice(title: "Restart Adventure", nextNodeID: "start")],
            isEnding: true,
            didWin: false
        )

        let winLanding = AdventureNode(
            id: "winLanding",
            story: "✅ You land safely on the moon and signal for pickup. Survival success!",
            choices: [AdventureChoice(title: "Restart Adventure", nextNodeID: "start")],
            isEnding: true,
            didWin: true
        )

        let failCrash = AdventureNode(
            id: "failCrash",
            story: "❌ The belly-landing tears the hull. The ship is no longer habitable.",
            choices: [AdventureChoice(title: "Restart Adventure", nextNodeID: "start")],
            isEnding: true,
            didWin: false
        )

        let failCanyon = AdventureNode(
            id: "failCanyon",
            story: "❌ The canyon walls are too tight. The ship clips the rock and crashes.",
            choices: [AdventureChoice(title: "Restart Adventure", nextNodeID: "start")],
            isEnding: true,
            didWin: false
        )

        let winRescue = AdventureNode(
            id: "winRescue",
            story: "✅ The rescue ship finds you and tows you out of danger. You’re saved!",
            choices: [AdventureChoice(title: "Restart Adventure", nextNodeID: "start")],
            isEnding: true,
            didWin: true
        )

        let failDrift = AdventureNode(
            id: "failDrift",
            story: "❌ You drift too long and oxygen runs low before help arrives.",
            choices: [AdventureChoice(title: "Restart Adventure", nextNodeID: "start")],
            isEnding: true,
            didWin: false
        )

        let failPowerOut = AdventureNode(
            id: "failPowerOut",
            story: "❌ Power fails completely. The distress signal dies before rescue can locate you.",
            choices: [AdventureChoice(title: "Restart Adventure", nextNodeID: "start")],
            isEnding: true,
            didWin: false
        )

        nodes = [
            start.id: start,
            stabilize.id: stabilize,
            landing.id: landing,
            distress.id: distress,
            engineRoom.id: engineRoom,
            navigation.id: navigation,
            flatSurface.id: flatSurface,
            canyon.id: canyon,
            conserve.id: conserve,
            boost.id: boost,
            ventHeat.id: ventHeat,
            shutdown.id: shutdown,
            manualPilot.id: manualPilot,
            autoRepair.id: autoRepair,
            winLanding.id: winLanding,
            failCrash.id: failCrash,
            failCanyon.id: failCanyon,
            winRescue.id: winRescue,
            failDrift.id: failDrift,
            failPowerOut.id: failPowerOut
        ]

        currentNode = start
    }

    func choose(index: Int) {
        guard index >= 0, index < currentNode.choices.count else { return }
        let nextID = currentNode.choices[index].nextNodeID
        currentNode = nodes[nextID] ?? currentNode
    }
}
