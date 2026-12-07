using module ../src/Tennis.psd1

BeforeDiscovery {
    $allScores = @(
        @{ player1Points = 0; player2Points = 0; expectedScore = "Love-All" }
        @{ player1Points = 1; player2Points = 1; expectedScore = "Fifteen-All" }
        @{ player1Points = 2; player2Points = 2; expectedScore = "Thirty-All" }
        @{ player1Points = 3; player2Points = 3; expectedScore = "Deuce" }
        @{ player1Points = 4; player2Points = 4; expectedScore = "Deuce" }

        @{ player1Points = 1; player2Points = 0; expectedScore = "Fifteen-Love" }
        @{ player1Points = 0; player2Points = 1; expectedScore = "Love-Fifteen" }
        @{ player1Points = 2; player2Points = 0; expectedScore = "Thirty-Love" }
        @{ player1Points = 0; player2Points = 2; expectedScore = "Love-Thirty" }
        @{ player1Points = 3; player2Points = 0; expectedScore = "Forty-Love" }
        @{ player1Points = 0; player2Points = 3; expectedScore = "Love-Forty" }
        @{ player1Points = 4; player2Points = 0; expectedScore = "Win for player1" }
        @{ player1Points = 0; player2Points = 4; expectedScore = "Win for player2" }

        @{ player1Points = 2; player2Points = 1; expectedScore = "Thirty-Fifteen" }
        @{ player1Points = 1; player2Points = 2; expectedScore = "Fifteen-Thirty" }
        @{ player1Points = 3; player2Points = 1; expectedScore = "Forty-Fifteen" }
        @{ player1Points = 1; player2Points = 3; expectedScore = "Fifteen-Forty" }
        @{ player1Points = 4; player2Points = 1; expectedScore = "Win for player1" }
        @{ player1Points = 1; player2Points = 4; expectedScore = "Win for player2" }

        @{ player1Points = 3; player2Points = 2; expectedScore = "Forty-Thirty" }
        @{ player1Points = 2; player2Points = 3; expectedScore = "Thirty-Forty" }
        @{ player1Points = 4; player2Points = 2; expectedScore = "Win for player1" }
        @{ player1Points = 2; player2Points = 4; expectedScore = "Win for player2" }

        @{ player1Points = 4; player2Points = 3; expectedScore = "Advantage player1" }
        @{ player1Points = 3; player2Points = 4; expectedScore = "Advantage player2" }
        @{ player1Points = 5; player2Points = 4; expectedScore = "Advantage player1" }
        @{ player1Points = 4; player2Points = 5; expectedScore = "Advantage player2" }
        @{ player1Points = 15; player2Points = 14; expectedScore = "Advantage player1" }
        @{ player1Points = 14; player2Points = 15; expectedScore = "Advantage player2" }

        @{ player1Points = 6; player2Points = 4; expectedScore = "Win for player1" }
        @{ player1Points = 4; player2Points = 6; expectedScore = "Win for player2" }
        @{ player1Points = 16; player2Points = 14; expectedScore = "Win for player1" }
        @{ player1Points = 14; player2Points = 16; expectedScore = "Win for player2" }
    )
}

BeforeAll {
    function checkAllScores([int]$player1Points, [int]$player2Points, [string]$expectedScore, [TennisGame]$game) {
        $highestScore = [Math]::Max($player1Points, $player2Points)
        for ($i = 0; $i -lt $highestScore; $i++) {
            if ($i -lt $player1Points) {
                $game.wonPoint("player1")
            }
            if ($i -lt $player2Points) {
                $game.wonPoint("player2")
            }
        }
        $game.getScore() | Should -BeExactly $expectedScore
    }
}

Describe "TennisTest" {

    It "checkAllScoresTennisGame1 <player1Points>:<player2Points> is <expectedScore>" -ForEach $allScores {
        $game = [TennisGame1]::new("player1", "player2")
        checkAllScores $player1Points $player2Points $expectedScore $game
    }

    It "checkAllScoresTennisGame2 <player1Points>:<player2Points> is <expectedScore>" -ForEach $allScores {
        $game = [TennisGame2]::new("player1", "player2")
        checkAllScores $player1Points $player2Points $expectedScore $game
    }

    It "checkAllScoresTennisGame3 <player1Points>:<player2Points> is <expectedScore>" -ForEach $allScores {
        $game = [TennisGame3]::new("player1", "player2")
        checkAllScores $player1Points $player2Points $expectedScore $game
    }
}
