# PowerShell has no interfaces. TennisGame plays the role of the Java
# interface: every game derives from it and overrides both methods.
class TennisGame {
    [void] wonPoint([string]$playerName) {
        throw [System.NotImplementedException]::new('wonPoint')
    }

    [string] getScore() {
        throw [System.NotImplementedException]::new('getScore')
    }
}

class TennisGame1 : TennisGame {

    hidden [int]$m_score1 = 0
    hidden [int]$m_score2 = 0
    hidden [string]$player1Name
    hidden [string]$player2Name

    TennisGame1([string]$player1Name, [string]$player2Name) {
        $this.player1Name = $player1Name
        $this.player2Name = $player2Name
    }

    [void] wonPoint([string]$playerName) {
        if ($playerName -eq "player1")
            { $this.m_score1 += 1 }
        else
            { $this.m_score2 += 1 }
    }

    [string] getScore() {
        [string]$score = ""
        [int]$tempScore=0
        if ($this.m_score1 -eq $this.m_score2)
        {
            switch ($this.m_score1)
            {
                0 {
                        $score = "Love-All"
                    break
                }
                1 {
                        $score = "Fifteen-All"
                    break
                }
                2 {
                        $score = "Thirty-All"
                    break
                }
                default {
                        $score = "Deuce"
                    break
                }

            }
        }
        elseif ($this.m_score1 -ge 4 -or $this.m_score2 -ge 4)
        {
            [int]$minusResult = $this.m_score1-$this.m_score2
            if ($minusResult -eq 1) { $score ="Advantage player1" }
            elseif ($minusResult -eq -1) { $score ="Advantage player2" }
            elseif ($minusResult -ge 2) { $score = "Win for player1" }
            else { $score ="Win for player2" }
        }
        else
        {
            for ([int]$i=1; $i -lt 3; $i++)
            {
                if ($i -eq 1) { $tempScore = $this.m_score1 }
                else { $score+="-"; $tempScore = $this.m_score2 }
                switch($tempScore)
                {
                    0 {
                        $score+="Love"
                        break
                    }
                    1 {
                        $score+="Fifteen"
                        break
                    }
                    2 {
                        $score+="Thirty"
                        break
                    }
                    3 {
                        $score+="Forty"
                        break
                    }
                }
            }
        }
        return $score
    }
}

class TennisGame2 : TennisGame
{
    [int]$P1point = 0
    [int]$P2point = 0

    [string]$P1res = ""
    [string]$P2res = ""
    hidden [string]$player1Name
    hidden [string]$player2Name

    TennisGame2([string]$player1Name, [string]$player2Name) {
        $this.player1Name = $player1Name
        $this.player2Name = $player2Name
    }

    [string] getScore(){
        [string]$score = ""
        if ($this.P1point -eq $this.P2point -and $this.P1point -lt 4)
        {
            if ($this.P1point -eq 0)
                { $score = "Love" }
            if ($this.P1point -eq 1)
                { $score = "Fifteen" }
            if ($this.P1point -eq 2)
                { $score = "Thirty" }
            $score += "-All"
        }
        if ($this.P1point -eq $this.P2point -and $this.P1point -ge 3)
            { $score = "Deuce" }

        if ($this.P1point -gt 0 -and $this.P2point -eq 0)
        {
            if ($this.P1point -eq 1)
                { $this.P1res = "Fifteen" }
            if ($this.P1point -eq 2)
                { $this.P1res = "Thirty" }
            if ($this.P1point -eq 3)
                { $this.P1res = "Forty" }

            $this.P2res = "Love"
            $score = $this.P1res + "-" + $this.P2res
        }
        if ($this.P2point -gt 0 -and $this.P1point -eq 0)
        {
            if ($this.P2point -eq 1)
                { $this.P2res = "Fifteen" }
            if ($this.P2point -eq 2)
                { $this.P2res = "Thirty" }
            if ($this.P2point -eq 3)
                { $this.P2res = "Forty" }

            $this.P1res = "Love"
            $score = $this.P1res + "-" + $this.P2res
        }

        if ($this.P1point -gt $this.P2point -and $this.P1point -lt 4)
        {
            if ($this.P1point -eq 2)
                { $this.P1res="Thirty" }
            if ($this.P1point -eq 3)
                { $this.P1res="Forty" }
            if ($this.P2point -eq 1)
                { $this.P2res="Fifteen" }
            if ($this.P2point -eq 2)
                { $this.P2res="Thirty" }
            $score = $this.P1res + "-" + $this.P2res
        }
        if ($this.P2point -gt $this.P1point -and $this.P2point -lt 4)
        {
            if ($this.P2point -eq 2)
                { $this.P2res="Thirty" }
            if ($this.P2point -eq 3)
                { $this.P2res="Forty" }
            if ($this.P1point -eq 1)
                { $this.P1res="Fifteen" }
            if ($this.P1point -eq 2)
                { $this.P1res="Thirty" }
            $score = $this.P1res + "-" + $this.P2res
        }

        if ($this.P1point -gt $this.P2point -and $this.P2point -ge 3)
        {
            $score = "Advantage player1"
        }

        if ($this.P2point -gt $this.P1point -and $this.P1point -ge 3)
        {
            $score = "Advantage player2"
        }

        if ($this.P1point -ge 4 -and $this.P2point -ge 0 -and ($this.P1point-$this.P2point) -ge 2)
        {
            $score = "Win for player1"
        }
        if ($this.P2point -ge 4 -and $this.P1point -ge 0 -and ($this.P2point-$this.P1point) -ge 2)
        {
            $score = "Win for player2"
        }
        return $score
    }

    [void] SetP1Score([int]$number){

        for ([int]$i = 0; $i -lt $number; $i++)
        {
            $this.P1Score()
        }

    }

    [void] SetP2Score([int]$number){

        for ([int]$i = 0; $i -lt $number; $i++)
        {
            $this.P2Score()
        }

    }

    [void] P1Score(){
        $this.P1point++
    }

    [void] P2Score(){
        $this.P2point++
    }

    [void] wonPoint([string]$player) {
        if ($player -eq "player1")
            { $this.P1Score() }
        else
            { $this.P2Score() }
    }
}

class TennisGame3 : TennisGame {

    hidden [int]$p2
    hidden [int]$p1
    hidden [string]$p1N
    hidden [string]$p2N

    TennisGame3([string]$p1N, [string]$p2N) {
        $this.p1N = $p1N
        $this.p2N = $p2N
    }

    [string] getScore() {
        [string]$s = $null
        if ($this.p1 -lt 4 -and $this.p2 -lt 4 -and -not ($this.p1 + $this.p2 -eq 6)) {
            [string[]]$p = @("Love", "Fifteen", "Thirty", "Forty")
            $s = $p[$this.p1]
            if ($this.p1 -eq $this.p2) { return $s + "-All" } else { return $s + "-" + $p[$this.p2] }
        } else {
            if ($this.p1 -eq $this.p2)
                { return "Deuce" }
            if ($this.p1 -gt $this.p2) { $s = $this.p1N } else { $s = $this.p2N }
            if (($this.p1-$this.p2)*($this.p1-$this.p2) -eq 1) { return "Advantage " + $s } else { return "Win for " + $s }
        }
    }

    [void] wonPoint([string]$playerName) {
        if ($playerName -eq "player1")
            { $this.p1 += 1 }
        else
            { $this.p2 += 1 }

    }

}
