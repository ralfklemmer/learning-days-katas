using module ../src/TurnTicketDispenser.psd1

Describe "TicketDispenserTest" {

    # The original Java test is a failing placeholder (expects -1, gets 0).
    # It stays red on purpose (tag IntentionallyRed); run-tests.ps1 reports it separately.
    It "foo" -Tag "IntentionallyRed" {
        $dispenser = [TicketDispenser]::new()
        $ticket = $dispenser.getTurnTicket()
        $ticket.getTurnNumber() | Should -Be -1
    }

}
