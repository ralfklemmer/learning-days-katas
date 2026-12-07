using module ../src/Leaderboard.psd1

class TestData {

    static [Driver] $driver1
    static [Driver] $driver2
    static [Driver] $driver3
    static [SelfDrivingCar] $driver4

    static [Race] $race1
    static [Race] $race2
    static [Race] $race3
    static [Race] $race4
    static [Race] $race5
    static [Race] $race6

    static [Leaderboard] $sampleLeaderboard1
    static [Leaderboard] $sampleLeaderboard2

    static TestData() {
        [TestData]::driver1 = [Driver]::new('Nico Rosberg', 'DE')
        [TestData]::driver2 = [Driver]::new('Lewis Hamilton', 'UK')
        [TestData]::driver3 = [Driver]::new('Sebastian Vettel', 'DE')
        [TestData]::driver4 = [SelfDrivingCar]::new('1.2', 'Acme')

        [TestData]::race1 = [Race]::new('Australian Grand Prix', @([TestData]::driver1, [TestData]::driver2, [TestData]::driver3))
        [TestData]::race2 = [Race]::new('Malaysian Grand Prix', @([TestData]::driver3, [TestData]::driver2, [TestData]::driver1))
        [TestData]::race3 = [Race]::new('Chinese Grand Prix', @([TestData]::driver2, [TestData]::driver1, [TestData]::driver3))
        [TestData]::race4 = [Race]::new('Fictional Grand Prix 1', @([TestData]::driver1, [TestData]::driver2, [TestData]::driver4))
        [TestData]::race5 = [Race]::new('Fictional Grand Prix 2', @([TestData]::driver4, [TestData]::driver2, [TestData]::driver1))
        [TestData]::driver4.setAlgorithmVersion('1.3')
        [TestData]::race6 = [Race]::new('Fictional Grand Prix 3', @([TestData]::driver2, [TestData]::driver1, [TestData]::driver4))

        [TestData]::sampleLeaderboard1 = [Leaderboard]::new(@([TestData]::race1, [TestData]::race2, [TestData]::race3))
        [TestData]::sampleLeaderboard2 = [Leaderboard]::new(@([TestData]::race4, [TestData]::race5, [TestData]::race6))
    }
}
