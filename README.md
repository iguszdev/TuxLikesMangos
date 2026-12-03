<div align="center">

# 🥭 TuxLikeMangos

**Dystrybucja Linuksa budowana od zera jednym skryptem.**
Jądro z kernel.org · musl · BusyBox · OpenRC · własny menedżer pakietów · pulpit w stylu lat 90.

![arch](https://img.shields.io/badge/arch-x86__64-orange)
![libc](https://img.shields.io/badge/libc-musl-yellow)
![init](https://img.shields.io/badge/init-OpenRC-blue)
![boot](https://img.shields.io/badge/boot-BIOS%20%2B%20UEFI-green)
![host](https://img.shields.io/badge/build%20host-Debian-red)

</div>

---

## O projekcie

**TuxLikeMangos** to niezależna dystrybucja Linuksa – **nie jest oparta na Debianie ani Archu**. Debian służy wyłącznie jako maszyna budująca. Cały system (jądro, libc, init, narzędzia, aplikacje, bootloader, motyw GRUB-a) powstaje z jednego pliku: `build-tuxlikemangos-mega.sh`.

Wynikiem jest hybrydowy obraz ISO (BIOS + UEFI), który możesz uruchomić w QEMU, nagrać na pendrive albo zainstalować na dysku.

## Najważniejsze cechy

| Obszar | Co dostajesz |
|---|---|
| **Jądro** | Linux z kernel.org z dużą paczką sterowników wbudowanych na stałe (NVMe/SATA/USB, Intel/Realtek/virtio, Wi-Fi Intel/Atheros/Realtek/Broadcom/MediaTek, framebuffer EFI/VESA) |
| **System plików** | ext4, vfat, exfat, ntfs3, btrfs, xfs, squashfs, overlayfs, iso9660, udf |
| **Userland** | musl libc, statyczny BusyBox, OpenRC |
| **Sieć** | DHCP (udhcpc), Dropbear (serwer/klient SSH + scp), ntpd, Wi-Fi przez `wpa_supplicant` i polecenie `wifi` |
| **Pakiety** | `mango` – własny, mały menedżer pakietów (`.mango`), repozytorium po HTTP |
| **Aplikacje** | Python 3, nano, htop, **MangoCode** (własny edytor/IDE Pythona, F5 = uruchom) |
| **GUI** | Xorg + twm + xterm/xclock/xeyes/xcalc (pakiety musl z Alpine Linux) – klimat lat 90. |
| **Instalator** | `tlm-install` – instalacja na dysk (BIOS + UEFI) z motywem GRUB |
| **Bootloader** | GRUB z motywem **Mango** (synthwave'owe słońce) generowanym automatycznie, bez zewnętrznych plików |
| **Narzędzia** | `fastfetch` 2.0 z logo, zapis na pendrive z zabezpieczeniami, QEMU, chroot, przebudowa pojedynczych składników |
| **Odporność** | Własny `tlm-init` + powłoka ratunkowa – awaria usług nie kończy się kernel panic |

## Wymagania

- Host: **Debian** (lub pochodna) na **x86_64**
- Uprawnienia `root` (`sudo`)
- Połączenie z internetem (pobieranie źródeł)
- Wolne miejsce: kilkanaście GB (głównie kompilacja jądra)
- Czas: pierwsza pełna budowa trwa dość długo – najdłuższy krok to jądro

Zależności (kompilatory, `xorriso`, `grub`, `meson`, `patchelf` itd.) skrypt instaluje sam w pierwszym kroku.

## Szybki start

```bash
git clone https://github.com/<twoj-login>/tuxlikemangos.git
cd tuxlikemangos
chmod +x build-tuxlikemangos-mega.sh

# zbuduj wszystko (wynik: tlm-build/out/tuxlikemangos.iso)
sudo ./build-tuxlikemangos-mega.sh

# uruchom w QEMU
./build-tuxlikemangos-mega.sh run          # BIOS
./build-tuxlikemangos-mega.sh run-uefi     # UEFI (OVMF)
```

**Domyślne dane logowania:** `root` / `mango` oraz `mango` / `mango`.
Logowanie roota przez SSH jest wyłączone – łącz się jako zwykły użytkownik:

```bash
ssh -p 2222 mango@localhost    # przy uruchomieniu przez QEMU
```

## Polecenia skryptu

```text
sudo ./build-tuxlikemangos-mega.sh                  zbuduj wszystko
sudo ./build-tuxlikemangos-mega.sh iso              złóż tylko rootfs + ISO
sudo ./build-tuxlikemangos-mega.sh rebuild <skł.>   przebuduj składnik
     (kernel | busybox | openrc | dropbear | libnl | wpa | ncurses | nano | htop | python | gui)

./build-tuxlikemangos-mega.sh run                   QEMU (BIOS)
./build-tuxlikemangos-mega.sh run-uefi              QEMU (UEFI)
./build-tuxlikemangos-mega.sh run-install           QEMU: ISO + pusty dysk 8 GB (test instalatora)
./build-tuxlikemangos-mega.sh run-disk              QEMU: start z zainstalowanego dysku (run-disk-uefi)

sudo ./build-tuxlikemangos-mega.sh usb /dev/sdX     nagraj na pendrive
sudo ./build-tuxlikemangos-mega.sh chroot           wejdź do rootfs
./build-tuxlikemangos-mega.sh status                co jest zbudowane
sudo ./build-tuxlikemangos-mega.sh clean            usuń rootfs/iso/out
sudo ./build-tuxlikemangos-mega.sh distclean        usuń cały katalog budowy

./build-tuxlikemangos-mega.sh mkpkg <katalog> <nazwa> <wersja>   zrób pakiet .mango
./build-tuxlikemangos-mega.sh serve                 repozytorium pakietów po HTTP (port 8000)
```

## Konfiguracja (zmienne środowiskowe)

```bash
sudo TLM_ROOT_PASS=sekret TLM_USER=jan TLM_BG=tlo.png ./build-tuxlikemangos-mega.sh
```

| Zmienna | Opis | Domyślnie |
|---|---|---|
| `TLM_ROOT_PASS` | hasło roota | `mango` |
| `TLM_USER` / `TLM_USER_PASS` | zwykły użytkownik i jego hasło | `mango` / `mango` |
| `TLM_KEYMAP` | układ klawiatury konsoli | `pl` |
| `TLM_TZ` | strefa czasowa (POSIX) | `CET-1CEST,M3.5.0,M10.5.0/3` |
| `TLM_BG` | własne tło GRUB-a (jpg/png) | generowane |
| `TLM_DROPBEAR` | `1`/`0` – budować SSH | `1` |
| `TLM_GUI` | `1`/`0` – Xorg + twm (+ kilkaset MB) | `1` |
| `TLM_APPS` | `1`/`0` – Python, nano, htop, Wi-Fi | `1` |
| `TLM_FIRMWARE` | `1`/`0` – kopiuj firmware Wi-Fi/LAN z hosta | `1` |
| `TLM_EXTRA_DIR` | katalog kopiowany 1:1 do rootfs | – |
| `TLM_REPO_URL` | adres repo pakietów widziany z systemu | `http://10.0.2.2:8000` |
| `KERNEL_VER`, `MUSL_VER`, `BUSYBOX_VER`, `OPENRC_VER`, `DROPBEAR_VER` | wersje składników | zob. skrypt |
| `WORK`, `JOBS` | katalog budowy, liczba wątków | `./tlm-build`, `nproc` |

## Jak to działa

Skrypt wykonuje kolejno 16 kroków (każdy z osobnym logiem w `tlm-build/logs/`):

1. zależności na hoście Debian
2. pobranie źródeł
3. musl libc
4. nagłówki jądra
5. jądro Linux
6. BusyBox (statyczny, bez PIE – bo jest initem)
7. OpenRC
8. Dropbear *(opcjonalny)*
9–13. libnl, wpa_supplicant, ncurses, nano, htop *(opcjonalne)*
14. Python 3 (ze źródeł, a w razie porażki – gotowy pakiet z Alpine/musl)
15. Xorg + twm *(opcjonalny)*
16. złożenie rootfs, test w chroot, initramfs i obraz ISO

Kroki opcjonalne nie przerywają budowy – jeśli coś się nie skompiluje, ISO i tak powstanie. Znaczniki w `.stamps/` pozwalają pominąć to, co jest już zbudowane.

System startuje jako **initramfs** (działa z RAM). Trwała instalacja na dysk odbywa się przez `tlm-install`.

## Wbudowane narzędzia

### `mango` – menedżer pakietów

```text
mango install <plik.mango|nazwa>   instaluj
mango remove  <nazwa>              usuń
mango list | info | files | owns   przeglądaj bazę
mango search  [fraza]              szukaj w repo
mango pack <katalog> <nazwa> <wersja> [opis] [zależności]
```

Pakiet to archiwum `nazwa-wersja.mango` (tar.gz z plikami i `.PKGINFO`). Na hoście możesz wystawić repozytorium:

```bash
./build-tuxlikemangos-mega.sh mkpkg ./moj-katalog moj-program 1.0
./build-tuxlikemangos-mega.sh serve
# w QEMU:  mango install moj-program
```

> ℹ️ Na żywym systemie (RAM) zainstalowane pakiety znikają po restarcie. Po instalacji na dysk są trwałe.

### `wifi`

```bash
su
wifi scan
wifi connect <SSID> [hasło]
wifi status
wifi off
```

### `mangocode`

Edytor/IDE Pythona napisany w czystym Pythonie (bez `curses`) – z podświetlaniem składni, cofaniem, wyszukiwaniem i uruchamianiem skryptu pod **F5**.

`Ctrl-S` zapis · `F5` uruchom · `Ctrl-F` szukaj · `Ctrl-G` idź do linii · `Ctrl-Z` cofnij · `Ctrl-K`/`Ctrl-U` wytnij/wklej linię · `Ctrl-T` komentarz · `Ctrl-Q` wyjście

### `startgui`

Uruchamia środowisko graficzne (jako root: `su`, potem `startgui`) – Xorg z `twm`, ikonami okien w rogu i klasycznym menu pod przyciskiem myszy.

### `tlm-install`

```bash
su
tlm-install /dev/sda
```

Partycjonuje dysk (MBR: ESP 256 MB + ext2), kopiuje system i jądro, instaluje GRUB-a dla **BIOS i UEFI**. Instalator odmawia pracy na nośniku, z którego wystartował system, i wymaga wpisania `TAK`.

Test w QEMU: `./build-tuxlikemangos-mega.sh run-install`, a potem `run-disk`.

### `fastfetch`

Własna implementacja w czystym `sh` – logo ASCII, paski użycia, opcje `--no-logo`, `--logo-only`, `--plain`. Logo możesz zmienić w `/usr/share/tuxlikemangos/logo.txt`.

## Usługi OpenRC

`lo`, `dhcp`, `syslogd`, `klogd`, `crond`, `ntpd`, `dropbear`, `seedrng`, `keymap` (polska klawiatura + font), `serial-getty`.
Stan usług: `rc-status`.

## Tryby startu w GRUB-ie

- **TuxLikeMangos** – normalny start
- **konsola szeregowa ttyS0** – do debugowania
- **init BusyBox** – diagnostyka (`tlm.init=busybox`)
- **tryb awaryjny** – tylko powłoka (`init=/sbin/rescue`)

## Zapis na pendrive

```bash
lsblk -o NAME,SIZE,MODEL,TRAN
sudo ./build-tuxlikemangos-mega.sh usb /dev/sdX
```

Skrypt odmawia zapisu na dysk systemowy hosta i na urządzenia, które nie wyglądają na USB (obejście: `TLM_FORCE=1`). Przed zapisem wymaga potwierdzenia `TAK`. **Wszystkie dane na urządzeniu zostaną usunięte.**

## Rozwiązywanie problemów

- **Brak Wi-Fi** – sprawdź `dmesg | grep -i -E 'firmware|wlan|iwl|rtw|ath'`. Włącz `non-free-firmware` w `/etc/apt/sources.list` na hoście i przebuduj.
- **Błąd kroku budowy** – pełny log leży w `tlm-build/logs/<krok>.log`.
- **Zmiana jednego składnika** – `sudo ./build-tuxlikemangos-mega.sh rebuild <składnik>`.
- **Brak UEFI w QEMU** – `sudo apt install ovmf`.
- **Stan budowy** – `./build-tuxlikemangos-mega.sh status`.

## Struktura katalogu budowy

```text
tlm-build/
├── src/       pobrane źródła
├── sysroot/   musl + nagłówki jądra (do kompilacji)
├── stage/     wyniki instalacji składników
├── rootfs/    złożony system
├── iso/       zawartość ISO
├── out/       vmlinuz, initramfs.gz, tuxlikemangos.iso (+ sha256)
├── logs/      logi poszczególnych kroków
└── repo/      pakiety .mango
```

## Licencja

Dodaj plik `LICENSE` (np. MIT dla skryptu). Pamiętaj, że budowane komponenty (Linux, musl, BusyBox, OpenRC, Dropbear, Xorg itd.) mają własne licencje.

## Podziękowania

[Linux](https://kernel.org) · [musl](https://musl.libc.org) · [BusyBox](https://busybox.net) · [OpenRC](https://github.com/OpenRC/openrc) · [Dropbear](https://matt.ucc.asn.au/dropbear/dropbear.html) · [Alpine Linux](https://alpinelinux.org) (pakiety GUI) · [GRUB](https://www.gnu.org/software/grub/)

---

<div align="center">Zrobione z 🥭 i odrobiną szaleństwa.</div>
