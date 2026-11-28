<div align="center">

# 🥭 TuxLikeMangos

**Linux od zera. Lekki jak mango.**

Minimalistyczna dystrybucja zbudowana na **musl**, **BusyBoksie** i **OpenRC**,
z własnym menedżerem pakietów i jednym skryptem, który składa cały system w obraz ISO.

![arch](https://img.shields.io/badge/arch-x86__64-orange)
![libc](https://img.shields.io/badge/libc-musl-yellow)
![init](https://img.shields.io/badge/init-OpenRC-blueviolet)
![boot](https://img.shields.io/badge/boot-BIOS%20%2B%20UEFI-green)

</div>

---

## Czym jest TuxLikeMangos

To dystrybucja budowana **od zera**: nie jest oparta na Debianie ani na Archu.
Debian jest tylko maszyną budującą. Jądro, biblioteka C, narzędzia i init są kompilowane
ze źródeł, a całość opisuje jeden skrypt: `build-tuxlikemangos-mega.sh`.

## Co w środku

| Warstwa | Zawartość |
|---|---|
| Jądro | Linux z kernel.org, sterowniki wbudowane na stałe (bez modułów): NVMe, SATA, USB, karty Intel / Realtek / virtio, konsola framebuffer (EFI/VESA) |
| Systemy plików | ext4, vfat, exFAT, NTFS3, btrfs, xfs, squashfs, overlayfs, iso9660, UDF |
| Biblioteka C | musl |
| Narzędzia | BusyBox (statyczny), powłoka `ash` |
| Init i usługi | BusyBox init + OpenRC: DHCP, syslogd, klogd, crond, ntpd, seedrng, polska klawiatura i font konsoli, getty na porcie szeregowym |
| SSH | Dropbear (serwer, klient, `scp`); logowanie roota przez SSH jest wyłączone |
| Pakiety | własny menedżer **mango** (`.mango`) |
| Narzędzia systemowe | własny `fastfetch` z logo i paskami |
| Rozruch | GRUB, hybrydowy obraz ISO BIOS + UEFI, własny motyw „Mango” |

## Wymagania

- Maszyna z **Debianem x86_64** (budowanie na innych dystrybucjach nie jest wspierane)
- Dostęp do internetu (skrypt pobiera źródła)
- Kilkanaście GB wolnego miejsca i trochę cierpliwości: najdłużej trwa kompilacja jądra
- Uprawnienia `sudo`

Zależności (`build-essential`, `meson`, `grub-*`, `xorriso`, `patchelf` itd.) skrypt instaluje sam.

## Szybki start

```bash
git clone <adres-tego-repo> && cd <katalog>
sudo ./build-tuxlikemangos-mega.sh
```

Gotowy obraz znajdziesz w `tlm-build/out/tuxlikemangos.iso` (obok jest plik `.sha256`).

Test w QEMU:

```bash
./build-tuxlikemangos-mega.sh run          # BIOS
./build-tuxlikemangos-mega.sh run-uefi     # UEFI (OVMF)
```

Z hosta zalogujesz się po SSH: `ssh -p 2222 mango@localhost`.

Nagranie na pendrive:

```bash
lsblk -o NAME,SIZE,MODEL,TRAN
sudo ./build-tuxlikemangos-mega.sh usb /dev/sdX
```

Skrypt pokaże dysk i poprosi o wpisanie `TAK`. Odmówi zapisu na dysk, z którego działa system,
i na urządzenie, które nie wygląda na USB. **Wszystkie dane na wskazanym dysku zostaną usunięte.**

## Polecenia skryptu

| Polecenie | Działanie |
|---|---|
| `sudo ./build-tuxlikemangos-mega.sh` | zbuduj wszystko |
| `sudo ... iso` | złóż ponownie rootfs i ISO (bez przebudowy składników) |
| `sudo ... rebuild <składnik>` | przebuduj `kernel`, `busybox`, `openrc` lub `dropbear` |
| `... run` / `run-uefi` | uruchom ISO w QEMU |
| `sudo ... usb /dev/sdX` | nagraj ISO na pendrive |
| `sudo ... chroot` | wejdź do zbudowanego rootfs |
| `... status` | co jest zbudowane |
| `... mkpkg <katalog> <nazwa> <wersja>` | zrób pakiet `.mango` w repozytorium hostowym |
| `... serve` | udostępnij repozytorium pakietów po HTTP (port 8000) |
| `sudo ... clean` / `distclean` | wyczyść rootfs i ISO / cały katalog budowy |

## Konfiguracja

Zmienne środowiskowe ustawiasz przed poleceniem, np.:

```bash
sudo TLM_USER=jan TLM_USER_PASS=sekret TLM_BG=tlo.png ./build-tuxlikemangos-mega.sh
```

| Zmienna | Domyślnie | Opis |
|---|---|---|
| `TLM_ROOT_PASS` | `mango` | hasło roota |
| `TLM_USER` / `TLM_USER_PASS` | `mango` / `mango` | zwykły użytkownik i jego hasło |
| `TLM_KEYMAP` | `pl` | układ klawiatury konsoli |
| `TLM_TZ` | `CET-1CEST,M3.5.0,M10.5.0/3` | strefa czasowa (POSIX) |
| `TLM_BG` | – | własne tło GRUB-a (png/jpg) zamiast wygenerowanego |
| `TLM_DROPBEAR` | `1` | `0` pomija budowę SSH |
| `TLM_REPO_URL` | `http://10.0.2.2:8000` | adres repozytorium pakietów w systemie |
| `KERNEL_VER`, `MUSL_VER`, `BUSYBOX_VER`, `OPENRC_VER`, `DROPBEAR_VER` | zob. skrypt | wersje składników |
| `WORK`, `JOBS` | `./tlm-build`, `nproc` | katalog budowy i liczba wątków |

> **Zmień domyślne hasła** przed udostępnieniem ISO komukolwiek.

## mango: menedżer pakietów

Pakiet `.mango` to archiwum `tar.gz` z plikami i metadanymi. Zależności instalują się same.

```text
mango install <plik.mango|nazwa>   instaluj
mango remove  <nazwa>              usuń
mango list                         zainstalowane pakiety
mango info    <nazwa>              informacje o pakiecie
mango files   <nazwa>              pliki pakietu
mango owns    <ścieżka>            do jakiego pakietu należy plik
mango search  [fraza]              szukaj w lokalnym repo
mango pack <katalog> <nazwa> <wersja> [opis] [zależności]
```

Repozytorium na hoście:

```bash
./build-tuxlikemangos-mega.sh mkpkg ./moj-katalog nazwa 1.0 "opis"
./build-tuxlikemangos-mega.sh serve
# w systemie (QEMU widzi hosta pod 10.0.2.2):
sudo mango install nazwa
```

Paczki z `tlm-build/repo/` lub z katalogu `repo/` obok skryptu trafiają też na ISO.

## Struktura budowy

```text
tlm-build/
├── src/       pobrane archiwa źródeł
├── sysroot/   musl + nagłówki jądra (tylko do kompilacji)
├── stage/     zainstalowane składniki (busybox, openrc, dropbear)
├── rootfs/    złożony system
├── iso/       zawartość obrazu
├── out/       vmlinuz, initramfs.gz, tuxlikemangos.iso
├── repo/      pakiety .mango
└── logs/      log każdego kroku
```

Każdy krok ma swój log w `tlm-build/logs/`. Gdy coś się nie zbuduje, skrypt pokazuje ostatnie linie
i ścieżkę do pełnego logu. Ukończone składniki są pomijane przy kolejnym uruchomieniu.

## Ograniczenia

- System działa w trybie **live, z pamięci RAM**: po restarcie zainstalowane pakiety znikają,
  o ile nie są wbudowane w ISO.
- Brak instalatora na dysk.
- Jądro ma sterowniki wbudowane, ale bez firmware'u karty Wi-Fi nie ruszą.
- Obraz jest tylko dla architektury x86_64.

## Plany

- [ ] Instalator na dysk (system i pakiety przetrwają restart)
- [ ] Wi-Fi (wpa_supplicant, firmware)
- [ ] Gotowe repozytorium pakietów dla `mango`
- [ ] Więcej aplikacji w obrazie (edytory, narzędzia, Python)

## Współtworzenie

Zgłoszenia błędów i pomysły są mile widziane. Przy zgłaszaniu błędu budowy dołącz
końcówkę logu (`tail -n 60 tlm-build/logs/<krok>.log`) oraz wersję Debiana.

---

<div align="center">
<sub>Zbudowane od zera. Debian tylko pomaga w kompilacji. 🥭</sub>
</div>
