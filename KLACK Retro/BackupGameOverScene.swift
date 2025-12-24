
//
//  GameOverScreen.swift
//  KLACK Retro
//
//  Created by Ralf Neffgen on 26.07.24.
//

import Foundation
import SpriteKit
import GameplayKit
import GameKit

class BackupGameOverScene: SKScene {
    
    var lblGameOver: SKLabelNode!
    var lblScore: SKLabelNode!
    let schrift = "Futura"
    let startButton = SKSpriteNode(texture: SKTexture(image: #imageLiteral(resourceName: "startButton")))
    var lblLevel: SKLabelNode!
    var lblCounter: SKLabelNode!
    let toStartScreenLabel = SKLabelNode()
    
    
    override func sceneDidLoad() {
        gameOver()
        backgroundColor = UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 1.0)
        toStartScreenLabel.text = "zurück"
        toStartScreenLabel.fontSize = 100
        toStartScreenLabel.fontColor = .white
        toStartScreenLabel.position = CGPoint(x: 645, y: 900)
        toStartScreenLabel.fontName = "Futura"
        addChild(toStartScreenLabel)
        overrideHighestScore(gameScore: score)
    }
    
    func gameOver(){
        lblGameOver = SKLabelNode(fontNamed: schrift)
        lblGameOver.text = "Game Over"
        lblGameOver.position = CGPoint(x: 645, y: 2400)
        lblGameOver.fontSize = 200
        lblGameOver.fontColor = UIColor.white
        lblGameOver.name = "gameOver"
        addChild(lblGameOver)
        
        lblScore = SKLabelNode(fontNamed: schrift)
        lblScore.text = "Score: \(score)"
        lblScore.position = CGPoint(x: 645, y: 2100)
        lblScore.fontSize = 150
        lblScore.fontColor = UIColor.white
        lblScore.name = "score"
        addChild(lblScore)
        
        lblLevel = SKLabelNode(fontNamed: schrift)
        lblLevel.text = "Level: \(level)"
        lblLevel.position = CGPoint(x: 645, y: 1800)
        lblLevel.fontSize = 200
        lblLevel.fontColor = UIColor.white
        lblLevel.name = "level"
        addChild(lblLevel)
        
        lblCounter = SKLabelNode(fontNamed: schrift)
        lblCounter.text = "Richtige: \(counter)"
        lblCounter.position = CGPoint(x: 645, y: 1500)
        lblCounter.zPosition = 5
        lblCounter.fontSize = 150
        lblCounter.fontColor = UIColor.white
        lblCounter.name = "counter"
        addChild(lblCounter)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        if touches.count != 1 { return }
        let touch = touches.first!
        let fingerPostition = touch.location(in: self)
        
        if (toStartScreenLabel.contains(fingerPostition)) {
            toTheStartScreen()
        }
    }
    
    func toTheStartScreen(){
        //let scene2 = StartScreen(size:CGSize(width: 1290, height: 2796))
        let scene2 = StartScreen(size: CGSize(width: 1290, height: 2796))
        let skView2 = self.view!
        skView2.ignoresSiblingOrder = true
        scene2.scaleMode = .fill
        skView2.showsPhysics = true
        skView2.presentScene(scene2)
    }
    
    func overrideHighestScore(gameScore: Int) {
        let highscoreKey = "highscore"
        if gameScore > UserDefaults.standard.integer(forKey: highscoreKey)
        {
            UserDefaults.standard.set(gameScore, forKey: highscoreKey)
            saveHighscore(gameScore: gameScore)
        }
    }
    
    func saveHighscore(gameScore: Int) {
        if GKLocalPlayer.local.isAuthenticated {
            LEADERBOARD_ID = "\(LEADERBOARD_ID)"
            print("GameScore: \(gameScore)")
            print("Local Player: \(GKLocalPlayer.local.displayName)")
            GKLeaderboard.submitScore(gameScore, context: 0, player: GKLocalPlayer.local, leaderboardIDs: [LEADERBOARD_ID]){error in print(error ?? "AllesOK")}

        }
    }
}
