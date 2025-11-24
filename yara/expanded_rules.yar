rule DEFKIT_Packed_Binary_Example {
    meta:
        author = "defensive-kit"
        description = "Detects common packer stub strings (training)"
    strings:
        $s1 = "UPX!" ascii
        $s2 = "packed by" ascii
    condition:
        $s1 or $s2
}

rule DEFKIT_Webshell_String {
    meta:
        author = "defensive-kit"
        description = "Simple webshell-like pattern detection"
    strings:
        $a = "eval(" ascii
        $b = "base64_decode(" ascii
    condition:
        any of ($a, $b)
}

rule DEFKIT_Suspicious_Config {
    meta:
        author = "defensive-kit"
        description = "Detect suspicious hardcoded tokens / keys (example)"
    strings:
        $k1 = "API_KEY=" ascii
        $k2 = "SECRET=" ascii
    condition:
        any of them
}

rule DEFKIT_Obfus_String {
    meta:
        author = "defensive-kit"
        description = "Detects randomly-looking base64 or long hex strings"
    strings:
        $b64 = /[A-Za-z0-9+\/]{40,}={0,2}/
        $hex = /[A-Fa-f0-9]{64,}/
    condition:
        $b64 or $hex
}
