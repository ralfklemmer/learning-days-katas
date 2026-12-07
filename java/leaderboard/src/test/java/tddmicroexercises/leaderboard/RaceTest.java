package tddmicroexercises.leaderboard;

import static org.assertj.core.api.Assertions.assertThat;

import org.junit.jupiter.api.Test;

public class RaceTest {

    @Test
    public void isShouldCalculateDriverPoints() {
        // setup

        // act

        // verify
        assertThat(TestData.race1.getPoints(TestData.driver1)).isEqualTo(25);
        assertThat(TestData.race1.getPoints(TestData.driver2)).isEqualTo(18);
        assertThat(TestData.race1.getPoints(TestData.driver3)).isEqualTo(15);
    }

}
