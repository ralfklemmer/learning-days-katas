using module ../src/TextConverter.psd1

Describe "HtmlPagesConverterTest" {

    # The original Java test is a failing placeholder: the constructor reads
    # the file "foo", which does not exist, and the assertion expects "fixme".
    # It stays red on purpose (tag IntentionallyRed); run-tests.ps1 reports it separately.
    It "foo" -Tag "IntentionallyRed" {
        $converter = [HtmlPagesConverter]::new("foo")
        $converter.getFilename() | Should -Be "fixme"
    }

}
