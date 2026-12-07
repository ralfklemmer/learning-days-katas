class StringEscapeUtils {

    static [string] escapeHtml([string]$input) {
        [string]$output = $input
        $output = $output.Replace("&", "&amp;")
        $output = $output.Replace("<", "&lt;")
        $output = $output.Replace(">", "&gt;")
        $output = $output.Replace('"', "&quot;")
        $output = $output.Replace("'", "&#39;")
        return $output
    }

}

class HtmlTextConverter
{
    hidden [string]$fullFilenameWithPath

    HtmlTextConverter([string]$fullFilenameWithPath)
    {
        $this.fullFilenameWithPath = $fullFilenameWithPath
    }

    [string] convertToHtml() {

        $reader = [System.IO.StreamReader]::new($this.fullFilenameWithPath)
        try {
            $line = $reader.ReadLine()
            [string]$html = ""
            while ($null -ne $line)
            {
                $html += [StringEscapeUtils]::escapeHtml($line)
                $html += "<br />"
                $line = $reader.ReadLine()
            }
            return $html
        }
        finally {
            $reader.Close()
        }

    }

    [string] getFilename() {
        return $this.fullFilenameWithPath
    }
}

class HtmlPagesConverter {

    hidden [string]$filename
    hidden [System.Collections.Generic.List[int]]$breaks = [System.Collections.Generic.List[int]]::new()

    HtmlPagesConverter([string]$filename) {
        $this.filename = $filename

        $this.breaks.Add(0)
        $reader = [System.IO.StreamReader]::new($this.filename)
        [int]$cumulativeCharCount = 0
        $line = $reader.ReadLine()
        while ($null -ne $line)
        {
            $cumulativeCharCount += $line.Length + 1 # add one for the newline
            if ($line.Contains("PAGE_BREAK")) {
                [int]$page_break_position = $cumulativeCharCount
                $this.breaks.Add($page_break_position)
            }
            $line = $reader.ReadLine()
        }
        $reader.Close()
    }

    [string] getHtmlPage([int]$page) {
        $reader = [System.IO.StreamReader]::new($this.filename)
        # Java: reader.skip(breaks.get(page));
        [int]$charsToSkip = $this.breaks[$page]
        [void]$reader.ReadBlock([char[]]::new($charsToSkip), 0, $charsToSkip)
        $htmlPage = [System.Text.StringBuilder]::new()
        $line = $reader.ReadLine()
        while ($null -ne $line)
        {
            if ($line.Contains("PAGE_BREAK")) {
                break
            }
            [void]$htmlPage.Append([StringEscapeUtils]::escapeHtml($line))
            [void]$htmlPage.Append("<br />")

            $line = $reader.ReadLine()
        }
        $reader.Close()
        return $htmlPage.ToString()
    }

    [string] getFilename() {
        return $this.filename
    }

}
