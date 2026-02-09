import UIKit

final class ViewController: UIViewController {

    @IBOutlet weak var storyLabel: UILabel!
    @IBOutlet weak var statusLabel: UILabel!

    @IBOutlet weak var choiceButton1: UIButton!
    @IBOutlet weak var choiceButton2: UIButton!
    @IBOutlet weak var choiceButton3: UIButton!

    private let brain = AdventureBrain()

    override func viewDidLoad() {
        super.viewDidLoad()
        storyLabel.numberOfLines = 0
        statusLabel.numberOfLines = 0
        updateUI()
    }

    private func updateUI() {
        let node = brain.currentNode
        storyLabel.text = node.story
        statusLabel.text = node.isEnding ? (node.didWin ? "🎉 Success" : "💥 Unsuccessful") : "Make a choice…"

        let buttons = [choiceButton1!, choiceButton2!, choiceButton3!]
        for i in 0..<buttons.count {
            if i < node.choices.count {
                buttons[i].isHidden = false
                buttons[i].setTitle(node.choices[i].title, for: .normal)
            } else {
                buttons[i].isHidden = true
            }
        }
    }

    @IBAction func choice1Tapped(_ sender: UIButton) {
        brain.choose(index: 0)
        updateUI()
    }

    @IBAction func choice2Tapped(_ sender: UIButton) {
        brain.choose(index: 1)
        updateUI()
    }

    @IBAction func choice3Tapped(_ sender: UIButton) {
        brain.choose(index: 2)
        updateUI()
    }
}
