using module ../src/Person.psd1

Describe 'Person' {

    BeforeAll {
        $swedishPersonalNumber = '19511111-7668'
        $role = [Person]::USER_ROLE_MANAGER
        $phoneNumber = '00467123456'
    }

    It 'birthYear' {
        $person = [Person]::new($role, $swedishPersonalNumber, $phoneNumber)
        $person.birthYear() | Should -Be 1951
    }

    It 'countryCode' {
        $person = [Person]::new($role, $swedishPersonalNumber, $phoneNumber)

        $person.countryCode() | Should -BeExactly '+46'
    }

    It 'managersCanDeleteUsers' {
        $person = [Person]::new($role, $swedishPersonalNumber, $phoneNumber)
        $person.canDeleteUsers() | Should -Be $true
    }

    It 'adminCanDeleteUsers' {
        $person = [Person]::new([Person]::USER_ROLE_ADMIN, $swedishPersonalNumber, $phoneNumber)
        $person.canDeleteUsers() | Should -Be $true
    }

    It 'salesCantDeleteUsers' {
        $person = [Person]::new([Person]::USER_ROLE_SALES, $swedishPersonalNumber, $phoneNumber)
        $person.canDeleteUsers() | Should -Be $false
    }

    It 'engineersCantDeleteUsers' {
        $person = [Person]::new([Person]::USER_ROLE_ENGINEER, $swedishPersonalNumber, $phoneNumber)
        $person.canDeleteUsers() | Should -Be $false
    }

    It 'standardizePhoneNumber' {
        $person = [Person]::new($role, $swedishPersonalNumber, '+46123456')
        $person.countryCode() | Should -BeExactly '+46'
    }

    It 'standardizeLocalPhoneNumber' {
        $person = [Person]::new($role, $swedishPersonalNumber, '0123456')
        $person.countryCode() | Should -BeExactly ''
    }

}
