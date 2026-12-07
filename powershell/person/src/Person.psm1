class Person {
    static [int] $USER_ROLE_ADMIN = 0
    static [int] $USER_ROLE_ENGINEER = 1
    static [int] $USER_ROLE_MANAGER = 2
    static [int] $USER_ROLE_SALES = 3

    hidden [int] $role
    hidden [string] $swedishPersonalNumber
    hidden [string] $phoneNumber

    Person([int] $role, [string] $swedishPersonalNumber, [string] $phoneNumber) {
        $this.setRole($role)
        $this.setSwedishPersonalNumber($swedishPersonalNumber)
        $this.phoneNumber = $phoneNumber
    }

    [int] getRole() {
        return $this.role
    }

    [void] setRole([int] $role) {
        if ($role -lt 0 -or $role -gt 3) {
            throw [System.ArgumentException]::new('illegal role' + $role)
        }
        $this.role = $role
    }

    [string] getSwedishPersonalNumber() {
        return $this.swedishPersonalNumber
    }

    [void] setSwedishPersonalNumber([string] $swedishPersonalNumber) {
        $number = $swedishPersonalNumber.Replace('-', '')
        if ($number.Length -ne 12) {
            throw [System.ArgumentException]::new('invalid personal number ' + $number)
        }
        $this.swedishPersonalNumber = $number
    }

    [string] getPhoneNumber() {
        return $this.phoneNumber
    }

    [void] setPhoneNumber([string] $phoneNumber) {
        $this.phoneNumber = $phoneNumber
    }

    [int] birthYear() {
        $year = $this.swedishPersonalNumber.Substring(0, 4)
        return [int]::Parse($year)
    }

    [string] countryCode() {
        $code = ''
        if ($this.phoneNumber.StartsWith('00')) {
            $code = $this.phoneNumber.Substring(2, 2)
        }
        elseif ($this.phoneNumber.StartsWith('+')) {
            $code = $this.phoneNumber.Substring(1, 2)
        }
        if ($code -ne '') {
            return '+' + $code
        }
        return ''
    }

    [bool] canDeleteUsers() {
        return $this.role -eq [Person]::USER_ROLE_MANAGER -or $this.role -eq [Person]::USER_ROLE_ADMIN
    }
}
