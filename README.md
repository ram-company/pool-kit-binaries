# PoolKit binaries

Prebuilt PoolKit libraries for building [`pool`](https://github.com/ram-company/pool-cli), the command-line tool that indexes and searches a Mac's photo library on the Mac itself.

`pool`'s Swift package resolves this package by itself; nothing here is installed by hand. Each release holds one static XCFramework for macOS on Apple silicon, built with the toolchain named in `toolchain.txt`.

## Terms

The binaries are free to use inside `pool`. Any other use needs a PoolKit licence: read [LICENSE.md](LICENSE.md), and write to licensing@pool.day.

Third-party code, models and data keep their own licences, listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) and [THIRD_PARTY_NOTICES-spi.md](THIRD_PARTY_NOTICES-spi.md).
