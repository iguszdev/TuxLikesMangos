cmd_networking/libiproute/ll_types.o := /home/ignus/Downloads/tlm-build/sysroot/bin/musl-gcc -Wp,-MD,networking/libiproute/.ll_types.o.d  -std=gnu99 -Iinclude -Ilibbb  -include include/autoconf.h -D_GNU_SOURCE -DNDEBUG -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -DBB_VER='"1.36.1"' -malign-data=abi -Wall -Wshadow -Wwrite-strings -Wundef -Wstrict-prototypes -Wunused -Wunused-parameter -Wunused-function -Wunused-value -Wmissing-prototypes -Wmissing-declarations -Wno-format-security -Wdeclaration-after-statement -Wold-style-definition -finline-limit=0 -fno-builtin-strlen -fomit-frame-pointer -ffunction-sections -fdata-sections -fno-guess-branch-probability -funsigned-char -static-libgcc -falign-functions=1 -falign-jumps=1 -falign-labels=1 -falign-loops=1 -fno-unwind-tables -fno-asynchronous-unwind-tables -fno-builtin-printf -Oz -fno-pie    -DKBUILD_BASENAME='"ll_types"'  -DKBUILD_MODNAME='"ll_types"' -c -o networking/libiproute/ll_types.o networking/libiproute/ll_types.c

deps_networking/libiproute/ll_types.o := \
  networking/libiproute/ll_types.c \
    $(wildcard include/config/feature/ip/rare/protocols.h) \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/socket.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/features.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/alltypes.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/socket.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/arpa/inet.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/netinet/in.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/inttypes.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/stdint.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/stdint.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/if_arp.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/netdevice.h \
    $(wildcard include/config/port/unknown.h) \
    $(wildcard include/config/port/10base2.h) \
    $(wildcard include/config/port/10baset.h) \
    $(wildcard include/config/port/aui.h) \
    $(wildcard include/config/port/100baset.h) \
    $(wildcard include/config/port/100basetx.h) \
    $(wildcard include/config/port/100basefx.h) \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/if.h \
    $(wildcard include/config/get/iface.h) \
    $(wildcard include/config/get/proto.h) \
    $(wildcard include/config/iface/v35.h) \
    $(wildcard include/config/iface/v24.h) \
    $(wildcard include/config/iface/x21.h) \
    $(wildcard include/config/iface/t1.h) \
    $(wildcard include/config/iface/e1.h) \
    $(wildcard include/config/iface/sync/serial.h) \
    $(wildcard include/config/iface/x21d.h) \
    $(wildcard include/config/proto/hdlc.h) \
    $(wildcard include/config/proto/ppp.h) \
    $(wildcard include/config/proto/cisco.h) \
    $(wildcard include/config/proto/fr.h) \
    $(wildcard include/config/proto/fr/add/pvc.h) \
    $(wildcard include/config/proto/fr/del/pvc.h) \
    $(wildcard include/config/proto/x25.h) \
    $(wildcard include/config/proto/hdlc/eth.h) \
    $(wildcard include/config/proto/fr/add/eth/pvc.h) \
    $(wildcard include/config/proto/fr/del/eth/pvc.h) \
    $(wildcard include/config/proto/fr/pvc.h) \
    $(wildcard include/config/proto/fr/eth/pvc.h) \
    $(wildcard include/config/proto/raw.h) \
    $(wildcard include/config/oper/unknown.h) \
    $(wildcard include/config/oper/notpresent.h) \
    $(wildcard include/config/oper/down.h) \
    $(wildcard include/config/oper/lowerlayerdown.h) \
    $(wildcard include/config/oper/testing.h) \
    $(wildcard include/config/oper/dormant.h) \
    $(wildcard include/config/oper/up.h) \
    $(wildcard include/config/link/mode/default.h) \
    $(wildcard include/config/link/mode/dormant.h) \
    $(wildcard include/config/link/mode/testing.h) \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/libc-compat.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/types.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/asm/types.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/asm-generic/types.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/asm-generic/int-ll64.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/asm/bitsperlong.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/asm-generic/bitsperlong.h \
    $(wildcard include/config/64bit.h) \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/posix_types.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/stddef.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/asm/posix_types.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/asm/posix_types_64.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/asm-generic/posix_types.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/socket.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/hdlc/ioctl.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/if_ether.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/if_packet.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/asm/byteorder.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/byteorder/little_endian.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/swab.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/asm/swab.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/if_link.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/netlink.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/linux/const.h \
  include/libbb.h \
    $(wildcard include/config/feature/shadowpasswds.h) \
    $(wildcard include/config/use/bb/shadow.h) \
    $(wildcard include/config/selinux.h) \
    $(wildcard include/config/feature/utmp.h) \
    $(wildcard include/config/locale/support.h) \
    $(wildcard include/config/use/bb/pwd/grp.h) \
    $(wildcard include/config/lfs.h) \
    $(wildcard include/config/feature/buffers/go/on/stack.h) \
    $(wildcard include/config/feature/buffers/go/in/bss.h) \
    $(wildcard include/config/extra/cflags.h) \
    $(wildcard include/config/variable/arch/pagesize.h) \
    $(wildcard include/config/feature/verbose.h) \
    $(wildcard include/config/feature/etc/services.h) \
    $(wildcard include/config/feature/ipv6.h) \
    $(wildcard include/config/feature/seamless/xz.h) \
    $(wildcard include/config/feature/seamless/lzma.h) \
    $(wildcard include/config/feature/seamless/bz2.h) \
    $(wildcard include/config/feature/seamless/gz.h) \
    $(wildcard include/config/feature/seamless/z.h) \
    $(wildcard include/config/float/duration.h) \
    $(wildcard include/config/feature/check/names.h) \
    $(wildcard include/config/feature/prefer/applets.h) \
    $(wildcard include/config/long/opts.h) \
    $(wildcard include/config/feature/pidfile.h) \
    $(wildcard include/config/feature/syslog.h) \
    $(wildcard include/config/feature/syslog/info.h) \
    $(wildcard include/config/warn/simple/msg.h) \
    $(wildcard include/config/feature/individual.h) \
    $(wildcard include/config/shell/ash.h) \
    $(wildcard include/config/shell/hush.h) \
    $(wildcard include/config/echo.h) \
    $(wildcard include/config/sleep.h) \
    $(wildcard include/config/printf.h) \
    $(wildcard include/config/test.h) \
    $(wildcard include/config/test1.h) \
    $(wildcard include/config/test2.h) \
    $(wildcard include/config/kill.h) \
    $(wildcard include/config/killall.h) \
    $(wildcard include/config/killall5.h) \
    $(wildcard include/config/chown.h) \
    $(wildcard include/config/ls.h) \
    $(wildcard include/config/xxx.h) \
    $(wildcard include/config/route.h) \
    $(wildcard include/config/feature/hwib.h) \
    $(wildcard include/config/desktop.h) \
    $(wildcard include/config/feature/crond/d.h) \
    $(wildcard include/config/feature/setpriv/capabilities.h) \
    $(wildcard include/config/run/init.h) \
    $(wildcard include/config/feature/securetty.h) \
    $(wildcard include/config/pam.h) \
    $(wildcard include/config/use/bb/crypt.h) \
    $(wildcard include/config/feature/adduser/to/group.h) \
    $(wildcard include/config/feature/del/user/from/group.h) \
    $(wildcard include/config/ioctl/hex2str/error.h) \
    $(wildcard include/config/feature/editing.h) \
    $(wildcard include/config/feature/editing/history.h) \
    $(wildcard include/config/feature/tab/completion.h) \
    $(wildcard include/config/feature/username/completion.h) \
    $(wildcard include/config/feature/editing/fancy/prompt.h) \
    $(wildcard include/config/feature/editing/savehistory.h) \
    $(wildcard include/config/feature/editing/vi.h) \
    $(wildcard include/config/feature/editing/save/on/exit.h) \
    $(wildcard include/config/pmap.h) \
    $(wildcard include/config/feature/show/threads.h) \
    $(wildcard include/config/feature/ps/additional/columns.h) \
    $(wildcard include/config/feature/topmem.h) \
    $(wildcard include/config/feature/top/smp/process.h) \
    $(wildcard include/config/pgrep.h) \
    $(wildcard include/config/pkill.h) \
    $(wildcard include/config/pidof.h) \
    $(wildcard include/config/sestatus.h) \
    $(wildcard include/config/unicode/support.h) \
    $(wildcard include/config/feature/mtab/support.h) \
    $(wildcard include/config/feature/clean/up.h) \
    $(wildcard include/config/feature/devfs.h) \
  include/platform.h \
    $(wildcard include/config/werror.h) \
    $(wildcard include/config/big/endian.h) \
    $(wildcard include/config/little/endian.h) \
    $(wildcard include/config/nommu.h) \
  /home/ignus/Downloads/tlm-build/sysroot/include/limits.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/limits.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/byteswap.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/endian.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/stdbool.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/unistd.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/posix.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/ctype.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/dirent.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/dirent.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/errno.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/errno.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/fcntl.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/fcntl.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/netdb.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/setjmp.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/setjmp.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/signal.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/signal.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/paths.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/stdio.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/stdlib.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/alloca.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/stdarg.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/stddef.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/string.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/strings.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/libgen.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/poll.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/poll.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/ioctl.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/ioctl.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/ioctl_fix.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/mman.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/mman.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/resource.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/time.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/select.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/resource.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/stat.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/stat.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/types.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/sysmacros.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/wait.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/termios.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/termios.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/time.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/param.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/pwd.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/grp.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/mntent.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/statfs.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/sys/statvfs.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/bits/statfs.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/utmp.h \
  /home/ignus/Downloads/tlm-build/sysroot/include/utmpx.h \
  include/pwd_.h \
  include/grp_.h \
  include/shadow_.h \
  include/xatonum.h \
  networking/libiproute/rt_names.h \

networking/libiproute/ll_types.o: $(deps_networking/libiproute/ll_types.o)

$(deps_networking/libiproute/ll_types.o):
