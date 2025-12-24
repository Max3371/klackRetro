//
//  StartMenuScene.swift
//  KLACK Retro
//

import SpriteKit
import GameKit

// Globaler Schalter für Layout
public var useCustomLayout = false

// MARK: - Reusable Button
final class MenuButton: SKNode {
    private let bg: SKShapeNode
    private let label: SKLabelNode
    private let action: () -> Void

    init(text: String, width: CGFloat, action: @escaping () -> Void) {
        self.action = action
        let h: CGFloat = 88
        bg = SKShapeNode(rectOf: CGSize(width: width, height: h), cornerRadius: 20)
        bg.fillColor = .darkGray
        bg.strokeColor = .white
        bg.lineWidth = 4
        bg.alpha = 0.95

        label = SKLabelNode(fontNamed: "Futura")
        label.text = text
        label.fontSize = 44
        label.verticalAlignmentMode = .center
        label.fontColor = .white

        super.init()
        isUserInteractionEnabled = true
        addChild(bg); addChild(label)

        // dezente Retro-Glow-Animation
        let pulseUp = SKAction.fadeAlpha(to: 1.0, duration: 0.9)
        let pulseDn = SKAction.fadeAlpha(to: 0.85, duration: 0.9)
        run(.repeatForever(.sequence([pulseUp, pulseDn])))
    }

    required init?(coder: NSCoder) { fatalError() }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        bg.run(.group([
            .scale(to: 0.98, duration: 0.06),
            .fadeAlpha(to: 0.8, duration: 0.06)
        ]))
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        bg.run(.group([
            .scale(to: 1.0, duration: 0.10),
            .fadeAlpha(to: 0.95, duration: 0.10)
        ]))
        action()
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        touchesEnded(touches, with: event)
    }
}

// MARK: - Start Menu
final class StartMenuScene: SKScene, GKGameCenterControllerDelegate {

    private let buttonWidth: CGFloat = 740
    private let click = SKAction.playSoundFileNamed("SlideLevel.wav", waitForCompletion: false)

    override func didMove(to view: SKView) {
        backgroundColor = .black
        buildUI()
    }

    private func buildUI() {
        removeAllChildren()

        // Titel
        let title = SKLabelNode(fontNamed: "Futura")
        title.text = "KLACK Retro"
        title.fontSize = 120
        title.fontColor = .white
        title.position = CGPoint(x: size.width/2, y: size.height - 260)
        addChild(title)

        // Untertitel
        let sub = SKLabelNode(fontNamed: "Futura")
        sub.text = "Reaktion • 1–8"
        sub.fontSize = 48
        sub.fontColor = .lightGray
        sub.position = CGPoint(x: size.width/2, y: title.position.y - 120)
        addChild(sub)

        // Buttons
        var y = sub.position.y - 220
        let gap: CGFloat = 130

        let originalBtn = MenuButton(text: "Original-Modus", width: buttonWidth) { [weak self] in
            self?.run(self!.click)
            useCustomLayout = false
            self?.startGame()
        }
        originalBtn.position = CGPoint(x: size.width/2, y: y)
        addChild(originalBtn)
        y -= gap

        let myBtn = MenuButton(text: "Mein Modus", width: buttonWidth) { [weak self] in
            self?.run(self!.click)
            useCustomLayout = true
            self?.startGame()
        }
        myBtn.position = CGPoint(x: size.width/2, y: y)
        addChild(myBtn)
        y -= gap

        let arrangeBtn = MenuButton(text: "Anordnung ändern", width: buttonWidth) { [weak self] in
            self?.run(self!.click)
            self?.openArrange()
        }
        arrangeBtn.position = CGPoint(x: size.width/2, y: y)
        addChild(arrangeBtn)
        y -= gap

        let globalBtn = MenuButton(text: "Globale Bestenliste", width: buttonWidth) { [weak self] in
            self?.run(self!.click)
            self?.showLeaderboard()
        }
        globalBtn.position = CGPoint(x: size.width/2, y: y)
        addChild(globalBtn)

        // Highscore unten
        let best = UserDefaults.standard.integer(forKey: "bestScore")
        let hs = SKLabelNode(fontNamed: "Futura")
        hs.text = "Highscore: \(best)"
        hs.fontSize = 44
        hs.fontColor = .white
        hs.position = CGPoint(x: size.width/2, y: 80)
        addChild(hs)
    }

    private func startGame() {
        let scene = GameScreen(size: size)
        scene.scaleMode = .aspectFill
        view?.presentScene(scene, transition: .doorsOpenVertical(withDuration: 0.35))
    }

    private func openArrange() {
        // Falls du schon eine Editor-Scene hast: hier präsentieren.
        // Platzhalter: zurück ins Spiel mit useCustomLayout = true
        let editor = ArrangeScene(size: size) // Implementiere separat
        editor.scaleMode = .aspectFill
        view?.presentScene(editor, transition: .push(with: .left, duration: 0.35))
    }

    private func showLeaderboard() {
        guard let vc = view?.window?.rootViewController else { return }
        let gc = GKGameCenterViewController()
        gc.gameCenterDelegate = self
        gc.viewState = .leaderboards
        vc.present(gc, animated: true, completion: nil)
    }

    func gameCenterViewControllerDidFinish(_ gameCenterViewController: GKGameCenterViewController) {
        gameCenterViewController.dismiss(animated: true, completion: nil)
    }
}

// Dummy, falls noch kein Editor existiert
final class ArrangeScene: SKScene {
    override func didMove(to view: SKView) {
        backgroundColor = .black
        let lbl = SKLabelNode(fontNamed: "Futura")
        lbl.text = "Anordnung ändern – Platzhalter"
        lbl.fontSize = 60
        lbl.position = CGPoint(x: size.width/2, y: size.height/2)
        addChild(lbl)
    }
}
