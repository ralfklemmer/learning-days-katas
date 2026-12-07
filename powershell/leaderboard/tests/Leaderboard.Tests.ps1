using module ../src/Leaderboard.psd1

BeforeAll {
    . $PSScriptRoot/TestData.ps1
}

Describe 'Leaderboard' {

    It 'itShouldSumThePoints' {
        # setup

        # act
        $results = [TestData]::sampleLeaderboard1.driverResults()

        # verify
        $results.ContainsKey('Lewis Hamilton') | Should -BeTrue -Because "results $($results.Keys -join ', ')"
        $results['Lewis Hamilton'] | Should -Be (18 + 18 + 25)
    }

    It 'isShouldFindTheWinner' {
        # setup

        # act
        $result = [TestData]::sampleLeaderboard1.driverRankings()

        # verify
        $result[0] | Should -Be 'Lewis Hamilton'
    }

    It 'itShouldKeepAllDriversWhenSamePoints' {
        # setup
        # bug, drops drivers with same points
        $winDriver1 = [Race]::new('Australian Grand Prix', @([TestData]::driver1, [TestData]::driver2, [TestData]::driver3))
        $winDriver2 = [Race]::new('Malaysian Grand Prix', @([TestData]::driver2, [TestData]::driver1, [TestData]::driver3))
        $exEquoLeaderBoard = [Leaderboard]::new(@($winDriver1, $winDriver2))

        # act
        $rankings = $exEquoLeaderBoard.driverRankings()

        # verify
        $rankings | Should -Be @([TestData]::driver1.getName(), [TestData]::driver2.getName(), [TestData]::driver3.getName())
        # note: the order of driver1 and driver2 is platform dependent
    }

}
