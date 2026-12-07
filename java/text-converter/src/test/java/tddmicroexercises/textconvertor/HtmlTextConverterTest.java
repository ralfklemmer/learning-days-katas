package tddmicroexercises.textconvertor;

import static org.assertj.core.api.Assertions.assertThat;

import org.junit.jupiter.api.Test;

public class HtmlTextConverterTest {

    @Test
    public void foo() {
        HtmlTextConverter converter = new HtmlTextConverter("foo");
        assertThat(converter.getFilename()).isEqualTo("fixme");
    }

}
