using module ../src/Leaderboard.psd1

BeforeAll {
    . $PSScriptRoot/TestData.ps1
}

Describe 'Race' {

    It 'isShouldCalculateDriverPoints' {
        # setup

        # act

        # verify
        [TestData]::race1.getPoints([TestData]::driver1) | Should -Be 25
        [TestData]::race1.getPoints([TestData]::driver2) | Should -Be 18
        [TestData]::race1.getPoints([TestData]::driver3) | Should -Be 15
    }

}
