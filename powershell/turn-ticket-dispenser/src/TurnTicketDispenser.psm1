class TurnTicket
{
    hidden [int]$turnNumber

    TurnTicket([int]$turnNumber)
    {
        $this.turnNumber = $turnNumber
    }

    [int] getTurnNumber()
    {
        return $this.turnNumber
    }

}

class TurnNumberSequence
{
    hidden static [int]$_turnNumber = 0

    # Java: return _turnNumber++; (returns the value before the increment)
    static [int] getNextTurnNumber()
    {
        return [TurnNumberSequence]::_turnNumber++
    }
}

class TicketDispenser
{
    [TurnTicket] getTurnTicket()
    {
        [int]$newTurnNumber = [TurnNumberSequence]::getNextTurnNumber()
        [TurnTicket]$newTurnTicket = [TurnTicket]::new($newTurnNumber)

        return $newTurnTicket
    }
}
