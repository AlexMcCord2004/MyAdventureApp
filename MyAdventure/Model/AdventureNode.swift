import Foundation

struct AdventureChoice {
    let title: String
    let nextNodeID: String
}

struct AdventureNode {
    let id: String
    let story: String
    let choices: [AdventureChoice]
    let isEnding: Bool
    let didWin: Bool
}

