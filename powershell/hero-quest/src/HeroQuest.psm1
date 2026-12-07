class QuestData {
    hidden [string] $playerName
    hidden [int] $playerHealth
    hidden [int] $playerStrength
    hidden [int] $playerMagic
    hidden [int] $playerCraftingSkill
    hidden [string] $itemName
    hidden [string] $itemKind
    hidden [int] $itemPower

    [string] getPlayerName() {
        return $this.playerName
    }

    [void] setPlayerName([string] $playerName) {
        $this.playerName = $playerName
    }

    [int] getPlayerHealth() {
        return $this.playerHealth
    }

    [void] setPlayerHealth([int] $playerHealth) {
        $this.playerHealth = $playerHealth
    }

    [int] getPlayerStrength() {
        return $this.playerStrength
    }

    [void] setPlayerStrength([int] $playerStrength) {
        $this.playerStrength = $playerStrength
    }

    [int] getPlayerMagic() {
        return $this.playerMagic
    }

    [void] setPlayerMagic([int] $playerMagic) {
        $this.playerMagic = $playerMagic
    }

    [int] getPlayerCraftingSkill() {
        return $this.playerCraftingSkill
    }

    [void] setPlayerCraftingSkill([int] $playerCraftingSkill) {
        $this.playerCraftingSkill = $playerCraftingSkill
    }

    [string] getItemName() {
        return $this.itemName
    }

    [void] setItemName([string] $itemName) {
        $this.itemName = $itemName
    }

    [string] getItemKind() {
        return $this.itemKind
    }

    [void] setItemKind([string] $itemKind) {
        $this.itemKind = $itemKind
    }

    [int] getItemPower() {
        return $this.itemPower
    }

    [void] setItemPower([int] $itemPower) {
        $this.itemPower = $itemPower
    }
}

class HeroQuest {

    static [string] playerToString([string] $playerName, [int] $playerHealth, [int] $playerStrength, [int] $playerMagic, [int] $playerCraftingSkill) {
        return ("{0}'s Attributes:`nHealth: {1}`nStrength: {2}`nMagic: {3}`nCrafting Skill: {4}`n" -f
                $playerName, $playerHealth, $playerStrength, $playerMagic, $playerCraftingSkill)
    }

    static [void] playerFallsDown([QuestData] $questData) {
        Write-Host 'Player drops off a cliff.'

        if ($questData.getPlayerStrength() -lt 5) {
            $questData.setPlayerHealth($questData.getPlayerHealth() - 10)
            Write-Host "Player's strength is too small. Health decreases by 10."
        }
    }

    static [string] itemToString([string] $itemName, [string] $itemKind, [int] $itemPower) {
        return ("Item: {0}`nKind: {1}`nPower: {2}`n" -f $itemName, $itemKind, $itemPower)
    }

    static [void] itemReduceByUsage([QuestData] $questData) {
        Write-Host ("Using the item with kind '{0}' and power {1}" -f $questData.getItemKind(), $questData.getItemPower())

        $questData.setItemPower([Math]::Truncate($questData.getItemPower() / 2))

        if ($questData.getItemPower() -eq 0) {
            $questData.setItemKind('Junk')
        }

    }

    static [void] itemApplyEffectToPlayer([QuestData] $data) {
        Write-Host ('Applying the effect of {0} ({1}):' -f $data.getItemName(), $data.getItemKind())

        if ($data.getItemKind() -ceq 'Health') {
            $data.setPlayerHealth($data.getPlayerHealth() + $data.getItemPower())
        } elseif ($data.getItemKind() -ceq 'Strength') {
            $data.setPlayerStrength($data.getPlayerStrength() + $data.getItemPower())
        } elseif ($data.getItemKind() -ceq 'Magic') {
            $data.setPlayerMagic($data.getPlayerMagic() + $data.getItemPower())
        } else {
            # ignore unknown item kind
        }
    }

    static [void] itemRepair([QuestData] $questData) {
        Write-Host 'Using the repair skill to fix the item:'

        $repairAmount = -5 + (($questData.getPlayerCraftingSkill() * 2) + 1)

        $questData.setItemPower($questData.getItemPower() + $repairAmount)

        Write-Host ('Repaired the item by {0} points. Item''s Durability: {1}' -f $repairAmount, $questData.getItemPower())
    }
}
