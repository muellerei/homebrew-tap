# muellerei/tap

Homebrew formulae for tools from [github.com/muellerei](https://github.com/muellerei).

```bash
brew install muellerei/tap/wifinap
wifinap install

brew install muellerei/tap/tokentempo
tokentempo setup            # the core and the Mac app
```

| Formula | What it does |
|---|---|
| [wifinap](https://github.com/muellerei/wifinap) | Switches Wi-Fi, Bluetooth and sound off when the MacBook lid closes, and puts back what was on when it opens |
| [tokentempo](https://github.com/muellerei/tokentempo) | Shows whether the Claude weekly limit lasts until the reset, in the menu bar and the statusline of Claude Code; agents read the same numbers by command or MCP server |

wifinap builds from source with the Command Line Tools; Xcode is not needed. tokentempo is Python and needs no build; it uses the Python of Homebrew or the system. The formula also brings the Mac app ready built (universal, signed ad hoc by the release workflow of tokentempo), so there is no Rust and no compiler. `tokentempo setup` copies it to `~/Applications/TokenTempo.app`; run `tokentempo setup` again after `brew upgrade tokentempo` to update it. A file that Homebrew downloads carries no quarantine mark, so macOS does not check the app: whoever trusts the formula trusts the app. The formula pins the SHA-256 of the zip, and the release attaches a provenance attestation to it (`gh attestation verify`).

Every formula change goes through a pull request. CI builds and tests the formula on macOS 15 and macOS 26 (Apple silicon) before it is merged.
