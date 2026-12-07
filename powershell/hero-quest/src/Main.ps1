using module ./HeroQuest.psd1

$questData = [QuestData]::new()
$questData.setPlayerName('Conan')
$questData.setPlayerHealth(100)
$questData.setPlayerStrength(20)
$questData.setPlayerMagic(10)
$questData.setPlayerCraftingSkill(10)
$questData.setItemName('Amulet of Strength')
$questData.setItemKind('Strength')
$questData.setItemPower(10)

$result = [HeroQuest]::playerToString($questData.getPlayerName(),
        $questData.getPlayerHealth(), $questData.getPlayerStrength(), $questData.getPlayerMagic(), $questData.getPlayerCraftingSkill())
Write-Host -NoNewline ("Player at begin`n{0}`n" -f $result)

$result = [HeroQuest]::itemToString($questData.getItemName(), $questData.getItemKind(), $questData.getItemPower())
Write-Host -NoNewline ("Player found an item`n{0}`n" -f $result)

[HeroQuest]::itemApplyEffectToPlayer($questData)
[HeroQuest]::itemReduceByUsage($questData)

$result = [HeroQuest]::playerToString($questData.getPlayerName(),
        $questData.getPlayerHealth(), $questData.getPlayerStrength(), $questData.getPlayerMagic(), $questData.getPlayerCraftingSkill())
Write-Host -NoNewline ("Player now`n{0}`n" -f $result)

$result = [HeroQuest]::itemToString($questData.getItemName(), $questData.getItemKind(), $questData.getItemPower())
Write-Host -NoNewline ("Item now`n{0}`n" -f $result)

Write-Host -NoNewline "Player tries to repair item...`n"
[HeroQuest]::itemRepair($questData)
$result = [HeroQuest]::itemToString($questData.getItemName(), $questData.getItemKind(), $questData.getItemPower())
Write-Host -NoNewline ("Item now`n{0}`n" -f $result)
