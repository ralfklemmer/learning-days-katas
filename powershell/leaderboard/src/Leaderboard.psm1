class Driver {

    hidden [string] $name
    hidden [string] $country

    Driver([string] $name, [string] $country) {
        $this.name = $name
        $this.country = $country
    }

    [string] getName() {
        return $this.name
    }

    [string] getCountry() {
        return $this.country
    }

    [int] GetHashCode() {
        return ([long] $this.name.GetHashCode() * 31 + $this.country.GetHashCode()) % [int]::MaxValue
    }

    [bool] Equals([object] $obj) {
        if ([object]::ReferenceEquals($this, $obj)) {
            return $true
        }
        if ($null -eq $obj -or -not ($obj -is [Driver])) {
            return $false
        }
        $other = [Driver] $obj
        return $this.name.Equals($other.name) -and $this.country.Equals($other.country)
    }
}

class SelfDrivingCar : Driver {

    hidden [string] $algorithmVersion

    SelfDrivingCar([string] $algorithmVersion, [string] $company) : base($algorithmVersion, $company) {
        $this.algorithmVersion = $algorithmVersion
    }

    [string] getAlgorithmVersion() {
        return $this.algorithmVersion
    }

    [void] setAlgorithmVersion([string] $algorithmVersion) {
        $this.algorithmVersion = $algorithmVersion
    }

}

class Race {

    hidden static [int[]] $POINTS = @(25, 18, 15)

    hidden [string] $name
    hidden [Driver[]] $results
    hidden [hashtable] $driverNames

    Race([string] $name, [Driver[]] $drivers) {
        $this.name = $name
        $this.results = $drivers
        $this.driverNames = @{}
        foreach ($driver in $this.results) {
            $driverName = $driver.getName()
            if ($driver -is [SelfDrivingCar]) {
                $driverName = 'Self Driving Car - ' + $driver.getCountry() + ' (' + ([SelfDrivingCar] $driver).getAlgorithmVersion() + ')'
            }
            $this.driverNames[$driver] = $driverName
        }
    }

    [int] position([Driver] $driver) {
        return [array]::IndexOf($this.results, $driver)
    }

    [int] getPoints([Driver] $driver) {
        return [Race]::POINTS[$this.position($driver)]
    }

    [Driver[]] getResults() {
        return $this.results
    }

    [string] getDriverName([Driver] $driver) {
        return $this.driverNames[$driver]
    }

    [string] ToString() {
        return $this.name
    }
}

class Leaderboard {

    hidden [Race[]] $races

    Leaderboard([Race[]] $races) {
        $this.races = $races
    }

    [System.Collections.Generic.Dictionary[string, int]] driverResults() {
        $results = [System.Collections.Generic.Dictionary[string, int]]::new()
        foreach ($race in $this.races) {
            foreach ($driver in $race.getResults()) {
                $driverName = $race.getDriverName($driver)
                $points = $race.getPoints($driver)
                if ($results.ContainsKey($driverName)) {
                    $results[$driverName] = $results[$driverName] + $points
                } else {
                    $results[$driverName] = 0 + $points
                }
            }
        }
        return $results
    }

    [System.Collections.Generic.List[string]] driverRankings() {
        $results = $this.driverResults()
        $resultsList = [System.Collections.Generic.List[string]]::new($results.Keys)
        $resultsList.Sort([DriverByPointsDescendingComparator]::new($results))
        return $resultsList
    }

}

class DriverByPointsDescendingComparator : System.Collections.Generic.IComparer[string] {

    hidden [System.Collections.Generic.Dictionary[string, int]] $results

    DriverByPointsDescendingComparator([System.Collections.Generic.Dictionary[string, int]] $results) {
        $this.results = $results
    }

    [int] Compare([string] $driverName1, [string] $driverName2) {
        return -$this.results[$driverName1].CompareTo($this.results[$driverName2])
    }
}
