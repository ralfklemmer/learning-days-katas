using module ../src/TirePressureMonitoringSystem.psd1

Describe "AlarmTest" {

    It "foo" {
        $alarm = [Alarm]::new()
        $alarm.isAlarmOn() | Should -BeFalse
    }
}
