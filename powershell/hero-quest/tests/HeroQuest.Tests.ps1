using module ../src/HeroQuest.psd1

Describe 'HeroQuest' {

    BeforeEach {
        $questData = [QuestData]::new()
        $questData.setPlayerName('Conan')
        $questData.setPlayerHealth(100)
        $questData.setPlayerStrength(20)
        $questData.setPlayerMagic(10)
        $questData.setPlayerCraftingSkill(10)
        $questData.setItemName('Amulet of Strength')
        $questData.setItemKind('Strength')
        $questData.setItemPower(10)
    }

    It 'playerToString' {
        $result = [HeroQuest]::playerToString($questData.getPlayerName(),
                $questData.getPlayerHealth(), $questData.getPlayerStrength(), $questData.getPlayerMagic(), $questData.getPlayerCraftingSkill())

        $expected = "Conan's Attributes:`nHealth: 100`nStrength: 20`nMagic: " +
                "10`nCrafting " +
                "Skill: 10`n"

        $result | Should -BeExactly $expected
    }

    It 'playerFallsDown' {
        $questData.setPlayerStrength(3)
        [HeroQuest]::playerFallsDown($questData)
        $questData.getPlayerHealth() | Should -Be 90
    }

    It 'playerFallsDownNoDamage' {
        [HeroQuest]::playerFallsDown($questData)
        $questData.getPlayerHealth() | Should -Be 100
    }

    It 'itemToString' {
        $result = [HeroQuest]::itemToString($questData.getItemName(), $questData.getItemKind(), $questData.getItemPower())
        $expected = "Item: Amulet of Strength`nKind: Strength`nPower: 10`n"
        $result | Should -BeExactly $expected
    }

    It 'itemReduceByUsage' {
        [HeroQuest]::itemReduceByUsage($questData)
        $questData.getItemPower() | Should -Be 5
    }

    It 'itemReduceByUsageToJunk' {
        $questData.setItemPower(1)
        [HeroQuest]::itemReduceByUsage($questData)
        $questData.getItemPower() | Should -Be 0
        $questData.getItemKind() | Should -BeExactly 'Junk'
    }

    It 'itemApplyEffectToPlayer' {
        [HeroQuest]::itemApplyEffectToPlayer($questData)
        $questData.getPlayerStrength() | Should -Be 30
    }

    It 'itemApplyEffectToPlayerJunk' {
        $questData.setItemKind('Junk')
        [HeroQuest]::itemApplyEffectToPlayer($questData)
        $questData.getPlayerStrength() | Should -Be 20
    }

    It 'itemRepair' {
        [HeroQuest]::itemRepair($questData)
        $questData.getItemPower() | Should -Be 26
    }
}
