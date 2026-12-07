using module ../src/TextConverter.psd1

Describe "HtmlTextConverterTest" {

    # The original Java test is a failing placeholder (expects "fixme", gets "foo").
    # It stays red on purpose (tag IntentionallyRed); run-tests.ps1 reports it separately.
    It "foo" -Tag "IntentionallyRed" {
        $converter = [HtmlTextConverter]::new("foo")
        $converter.getFilename() | Should -Be "fixme"
    }

}
