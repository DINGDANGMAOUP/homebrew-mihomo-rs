# mihomo-rs 2.2.1 · Legacy Homebrew tap

**mihomo-rs is now [MiHound](https://github.com/DINGDANGMAOUP/mihound).** This tap keeps the original `mihomo-rs` command at **2.2.1** for existing scripts and rollback. `brew upgrade mihomo-rs` will not install MiHound.

**新版请安装 [MiHound CLI](https://github.com/DINGDANGMAOUP/homebrew-mihound)。** 旧配方保留在 2.2.1。新旧命令可以并存，接管正在运行的内核前请先阅读[迁移公告](https://github.com/DINGDANGMAOUP/mihound/issues/205)。

## Install MiHound alongside mihomo-rs

```sh
brew install dingdangmaoup/mihound/mihound
mihound --version
mihound config path --json
mihound service status
```

Back up your profiles before changing anything. MiHound reuses `~/.config/mihomo-rs` when `~/.config/mihound` is absent. If both exist, select your intended directory with `MIHOMO_HOME`.

If you see `Legacy`, follow the [migration guide](https://github.com/DINGDANGMAOUP/mihound/issues/205) before replacing the running service. Keep one supervisor active. Remove the old command only after all scripts and startup jobs have switched.

## Restore the old command

If a script still calls `mihomo-rs`, install the [frozen formula](Formula/mihomo-rs.rb) and check the installed version through Homebrew.

```sh
brew install dingdangmaoup/mihomo-rs/mihomo-rs
brew list --versions mihomo-rs
```

[Original 2.2.1 guide](https://github.com/DINGDANGMAOUP/mihound/blob/v2.2.1/README.md) · [2.2.1 downloads](https://github.com/DINGDANGMAOUP/mihound/releases/tag/v2.2.1) · [Legacy Rust crate](https://crates.io/crates/mihomo-rs/2.2.1)
