package tddmicroexercises.leaderboard;

import static org.assertj.core.api.Assertions.assertThat;
import static tddmicroexercises.leaderboard.TestData.driver1;
import static tddmicroexercises.leaderboard.TestData.driver2;
import static tddmicroexercises.leaderboard.TestData.driver3;

import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.Test;

public class LeaderboardTest {

    @Test
    public void itShouldSumThePoints() {
        // setup

        // act
        Map<String, Integer> results = TestData.sampleLeaderboard1.driverResults();

        // verify
        assertThat(results).as("results " + results).containsKey("Lewis Hamilton");
        assertThat(results.get("Lewis Hamilton")).isEqualTo(18 + 18 + 25);
    }

    @Test
    public void isShouldFindTheWinner() {
        // setup

        // act
        List<String> result = TestData.sampleLeaderboard1.driverRankings();

        // verify
        assertThat(result.get(0)).isEqualTo("Lewis Hamilton");
    }

    @Test
    public void itShouldKeepAllDriversWhenSamePoints() {
        // setup
        // bug, drops drivers with same points
        Race winDriver1 = new Race("Australian Grand Prix", driver1, driver2, driver3);
        Race winDriver2 = new Race("Malaysian Grand Prix", driver2, driver1, driver3);
        Leaderboard exEquoLeaderBoard = new Leaderboard(winDriver1, winDriver2);

        // act
        List<String> rankings = exEquoLeaderBoard.driverRankings();

        // verify
        assertThat(rankings).containsExactly(driver1.getName(), driver2.getName(), driver3.getName());
        // note: the order of driver1 and driver2 is JDK/platform dependent
    }

}
