package codingdojo;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

public class HeroQuestTest {

    private QuestData questData;

    @BeforeEach
    void SetUp() {
        questData = new QuestData();
        questData.setPlayerName("Conan");
        questData.setPlayerHealth(100);
        questData.setPlayerStrength(20);
        questData.setPlayerMagic(10);
        questData.setPlayerCraftingSkill(10);
        questData.setItemName("Amulet of Strength");
        questData.setItemKind("Strength");
        questData.setItemPower(10);
    }

    @Test
    void playerToString() {
        var result = HeroQuest.playerToString(questData.getPlayerName(),
                questData.getPlayerHealth(), questData.getPlayerStrength(), questData.getPlayerMagic(), questData.getPlayerCraftingSkill());

        var expected = "Conan's Attributes:\nHealth: 100\nStrength: 20\nMagic: " +
                "10\nCrafting " +
                "Skill: 10\n";

        assertThat(result).isEqualTo(expected);
    }

    @Test
    void playerFallsDown() {
        questData.setPlayerStrength(3);
        HeroQuest.playerFallsDown(questData);
        assertThat(questData.getPlayerHealth()).isEqualTo(90);
    }

    @Test
    void playerFallsDownNoDamage() {
        HeroQuest.playerFallsDown(questData);
        assertThat(questData.getPlayerHealth()).isEqualTo(100);
    }

    @Test
    void itemToString() {
        var result = HeroQuest.itemToString(questData.getItemName(), questData.getItemKind(), questData.getItemPower());
        var expected = "Item: Amulet of Strength\nKind: Strength\nPower: 10\n";
        assertThat(result).isEqualTo(expected);
    }

    @Test
    void itemReduceByUsage() {
        HeroQuest.itemReduceByUsage(questData);
        assertThat(questData.getItemPower()).isEqualTo(5);
    }

    @Test
    void itemReduceByUsageToJunk() {
        questData.setItemPower(1);
        HeroQuest.itemReduceByUsage(questData);
        assertThat(questData.getItemPower()).isEqualTo(0);
        assertThat(questData.getItemKind()).isEqualTo("Junk");
    }

    @Test
    void itemApplyEffectToPlayer() {
        HeroQuest.itemApplyEffectToPlayer(questData);
        assertThat(questData.getPlayerStrength()).isEqualTo(30);
    }

    @Test
    void itemApplyEffectToPlayerJunk() {
        questData.setItemKind("Junk");
        HeroQuest.itemApplyEffectToPlayer(questData);
        assertThat(questData.getPlayerStrength()).isEqualTo(20);
    }

    @Test
    void itemRepair() {
        HeroQuest.itemRepair(questData);
        assertThat(questData.getItemPower()).isEqualTo(26);
    }
}
