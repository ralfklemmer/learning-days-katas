# The reading of the pressure value from the sensor is simulated in this implementation.
# Because the focus of the exercise is on the other class.

class Sensor {
    static [double]$OFFSET = 16

    [double] popNextPressurePsiValue() {
        [double]$pressureTelemetryValue = 0
        $pressureTelemetryValue = [Sensor]::samplePressure( )

        return [Sensor]::OFFSET + $pressureTelemetryValue
    }

    hidden static [double] samplePressure() {
        # placeholder implementation that simulate a real sensor in a real tire
        $basicRandomNumbersGenerator = [System.Random]::new()
        [double]$pressureTelemetryValue = 6 * $basicRandomNumbersGenerator.NextDouble() * $basicRandomNumbersGenerator.NextDouble()
        return $pressureTelemetryValue
    }
}

class Alarm
{
    hidden static [double]$LOW_PRESSURE_THRESHOLD = 17
    hidden static [double]$HIGH_PRESSURE_THRESHOLD = 21

    hidden [Sensor]$sensor = [Sensor]::new()

    hidden [bool]$alarmOn = $false

    [void] check()
    {
        [double]$psiPressureValue = $this.sensor.popNextPressurePsiValue()

        if ($psiPressureValue -lt [Alarm]::LOW_PRESSURE_THRESHOLD -or [Alarm]::HIGH_PRESSURE_THRESHOLD -lt $psiPressureValue)
        {
            $this.alarmOn = $true
        }
    }

    [bool] isAlarmOn()
    {
        return $this.alarmOn
    }
}
