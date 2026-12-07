class TelemetryClient
{
    static [string] $DIAGNOSTIC_MESSAGE = 'AT#UD'

    hidden [bool] $onlineStatus
    hidden [string] $diagnosticMessageResult = ''

    hidden [System.Random] $connectionEventsSimulator = [System.Random]::new(42)

    [bool] getOnlineStatus()
    {
        return $this.onlineStatus
    }

    [void] connect([string] $telemetryServerConnectionString)
    {
        if ($null -eq $telemetryServerConnectionString -or '' -eq $telemetryServerConnectionString)
        {
            throw [System.ArgumentException]::new()
        }

        # simulate the operation on a real modem
        $success = $this.connectionEventsSimulator.Next(10) -le 8

        $this.onlineStatus = $success
    }

    [void] disconnect()
    {
        $this.onlineStatus = $false
    }

    [void] send([string] $message)
    {
        if ($null -eq $message -or '' -eq $message)
        {
            throw [System.ArgumentException]::new()
        }

        if ($message -ceq [TelemetryClient]::DIAGNOSTIC_MESSAGE)
        {
            # simulate a status report
            $this.diagnosticMessageResult =
                  "LAST TX rate................ 100 MBPS`r`n" +
                  "HIGHEST TX rate............. 100 MBPS`r`n" +
                  "LAST RX rate................ 100 MBPS`r`n" +
                  "HIGHEST RX rate............. 100 MBPS`r`n" +
                  "BIT RATE.................... 100000000`r`n" +
                  "WORD LEN.................... 16`r`n" +
                  "WORD/FRAME.................. 511`r`n" +
                  "BITS/FRAME.................. 8192`r`n" +
                  "MODULATION TYPE............. PCM/FM`r`n" +
                  "TX Digital Los.............. 0.75`r`n" +
                  "RX Digital Los.............. 0.10`r`n" +
                  "BEP Test.................... -5`r`n" +
                  "Local Rtrn Count............ 00`r`n" +
                  "Remote Rtrn Count........... 00"

            return
        }

        # here should go the real Send operation (not needed for this exercise)
    }

    [string] receive()
    {
        [string] $message = $null

        if ($null -eq $this.diagnosticMessageResult -or '' -eq $this.diagnosticMessageResult)
        {
            # simulate a received message (just for illustration - not needed for this exercise)
            $message = ''
            $messageLength = $this.connectionEventsSimulator.Next(50) + 60
            for ($i = $messageLength; $i -ge 0; --$i)
            {
                $message += [string]([int][char]$this.connectionEventsSimulator.Next(40) + 86)
            }
        }
        else
        {
            $message = $this.diagnosticMessageResult
            $this.diagnosticMessageResult = ''
        }

        return $message
    }
}

class TelemetryDiagnosticControls
{
    hidden [string] $DiagnosticChannelConnectionString = '*111#'

    hidden [TelemetryClient] $telemetryClient
    hidden [string] $diagnosticInfo = ''

        TelemetryDiagnosticControls()
        {
            $this.telemetryClient = [TelemetryClient]::new()
        }

        [string] getDiagnosticInfo() {
            return $this.diagnosticInfo
        }

        [void] setDiagnosticInfo([string] $diagnosticInfo) {
            $this.diagnosticInfo = $diagnosticInfo
        }

        [void] checkTransmission()
        {
            $this.diagnosticInfo = ''

            $this.telemetryClient.disconnect()

            $retryLeft = 3
            while ($this.telemetryClient.getOnlineStatus() -eq $false -and $retryLeft -gt 0)
            {
                $this.telemetryClient.connect($this.DiagnosticChannelConnectionString)
                $retryLeft -= 1
            }

            if ($this.telemetryClient.getOnlineStatus() -eq $false)
            {
                throw [System.Exception]::new('Unable to connect.')
            }

            $this.telemetryClient.send([TelemetryClient]::DIAGNOSTIC_MESSAGE)
            $this.diagnosticInfo = $this.telemetryClient.receive()
    }
}
