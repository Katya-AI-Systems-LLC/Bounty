rule DEFKIT_PHP_WEBSHELL_VARIANT {
  meta: author = "defensive-kit"
  strings: $a = "shell_exec(" ascii $b = "passthru(" ascii $c = "system(" ascii
  condition: any of ($a,$b,$c)
}

rule DEFKIT_POWERSHELL_OBFUS {
  meta: author = "defensive-kit"
  strings: $ps1 = "Invoke-Expression" ascii $ps2 = "IEX " ascii
  condition: any of them
}

rule DEFKIT_SUSP_HTTP_PAYLOAD {
  meta: author = "defensive-kit"
  strings: $s1 = "cmd=" ascii $s2 = "exec=" ascii
  condition: any of them
}

rule DEFKIT_CRYPTO_KEY_LEAK {
  meta: author = "defensive-kit"
  strings: $k1 = "-----BEGIN PRIVATE KEY-----" $k2 = "ssh-rsa " ascii
  condition: any of them
}

rule DEFKIT_LONG_BASE64 {
  meta: author = "defensive-kit"
  strings: $b64 = /[A-Za-z0-9+\/]{120,}={0,2}/
  condition: $b64
}
