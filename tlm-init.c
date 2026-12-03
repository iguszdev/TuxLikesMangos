/* tlm-init: PID 1 dla TuxLikeMangos. Nigdy sie nie konczy.
 * - uruchamia OpenRC (sysinit/boot/default) jako jednorazowe zadanie
 * - utrzymuje getty na tty1..tty3 (respawn z ograniczeniem tempa)
 * - zbiera zombie, obsluguje sygnaly: TERM/INT=reboot, USR1=halt, USR2=poweroff
 * - gdy nic nie da sie uruchomic: powloka ratunkowa na konsoli
 * TLM_SELFTEST=1: bez OpenRC/getty/reboot - tylko test, ze PID 1 zyje (do testu przy budowie) */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#define NTTY 3
static const char *ttys[NTTY] = { "tty1", "tty2", "tty3" };
static pid_t gpid[NTTY];
static time_t gtime[NTTY];
static pid_t boot_pid, rescue_pid;
static int selftest;
static volatile sig_atomic_t want_stop; /* 0 | 1=reboot | 2=halt | 3=poweroff */

static void say(const char *m) {
	int fd = open("/dev/console", O_WRONLY | O_NOCTTY);
	if (fd < 0) fd = 2;
	dprintf(fd, "tlm-init: %s\n", m);
	if (fd > 2) close(fd);
}

static void on_sig(int s) {
	if (s == SIGTERM || s == SIGINT) want_stop = 1;
	else if (s == SIGUSR1) want_stop = 2;
	else if (s == SIGUSR2) want_stop = 3;
}

static void reset_signals(void) {
	sigset_t all; sigemptyset(&all); sigprocmask(SIG_SETMASK, &all, NULL);
	signal(SIGCHLD, SIG_DFL); signal(SIGTERM, SIG_DFL); signal(SIGINT, SIG_DFL);
	signal(SIGUSR1, SIG_DFL); signal(SIGUSR2, SIG_DFL); signal(SIGHUP, SIG_DFL);
}

static pid_t spawn(const char *const argv[], int newsession) {
	pid_t p = fork();
	if (p == 0) {
		reset_signals();
		if (newsession) setsid();
		execv(argv[0], (char *const *)argv);
		_exit(127);
	}
	return p;
}

static void mount_basics(void) {
	mkdir("/run", 0755); mkdir("/tmp", 01777); mkdir("/dev/pts", 0755); mkdir("/dev/shm", 01777);
	mount("tmpfs", "/run", "tmpfs", MS_NOSUID | MS_NODEV, "mode=0755"); /* EBUSY gdy juz jest - ok */
	mount("devpts", "/dev/pts", "devpts", 0, "gid=5,mode=620");
	mount("tmpfs", "/dev/shm", "tmpfs", MS_NOSUID | MS_NODEV, "mode=1777");
	mount("tmpfs", "/tmp", "tmpfs", MS_NOSUID | MS_NODEV, NULL);
	chmod("/tmp", 01777);
	mkdir("/run/openrc", 0755); mkdir("/run/lock", 0755); mkdir("/var/log", 0755);
}

static void start_rescue(void) {
	if (rescue_pid > 0) return;
	static const char *const a[] = { "/sbin/rescue", NULL };
	static const char *const b[] = { "/bin/busybox", "sh", NULL };
	rescue_pid = spawn(a, 1);
	if (rescue_pid < 0) rescue_pid = spawn(b, 1);
}

static void start_getty(int i) {
	char *a[] = { "/sbin/getty", "38400", (char *)ttys[i], NULL };
	gtime[i] = time(NULL);
	gpid[i] = spawn((const char *const *)a, 1);
}

static void shutdown_system(int how) {
	say(how == 1 ? "restart systemu..." : how == 2 ? "zatrzymanie systemu..." : "wylaczanie systemu...");
	signal(SIGTERM, SIG_IGN); signal(SIGINT, SIG_IGN); signal(SIGUSR1, SIG_IGN); signal(SIGUSR2, SIG_IGN);
	if (selftest) _exit(0);
	{ static const char *const a[] = { "/sbin/openrc", "shutdown", NULL };
	  pid_t p = spawn(a, 0); int st, n;
	  for (n = 0; p > 0 && n < 150; n++) { if (waitpid(p, &st, WNOHANG) != 0) break; usleep(100000); } }
	kill(-1, SIGTERM); sleep(2);
	kill(-1, SIGKILL); sleep(1);
	while (waitpid(-1, NULL, WNOHANG) > 0) {}
	sync();
	{ static const char *const a[] = { "/bin/busybox", "umount", "-a", "-r", NULL };
	  pid_t p = spawn(a, 0); int st, n;
	  for (n = 0; p > 0 && n < 50; n++) { if (waitpid(p, &st, WNOHANG) != 0) break; usleep(100000); } }
	sync();
	if (getpid() == 1) reboot(how == 1 ? RB_AUTOBOOT : how == 2 ? RB_HALT_SYSTEM : RB_POWER_OFF);
	for (;;) pause();
}

int main(void) {
	struct sigaction sa; sigset_t blk, none;
	int i, gettys_ok = 0;
	time_t t0;

	selftest = getenv("TLM_SELFTEST") != NULL;
	if (!selftest && getpid() != 1) { fprintf(stderr, "tlm-init musi byc PID 1\n"); return 1; }

	/* konsola jako stdin/stdout/stderr (kernel zwykle juz to zrobil) */
	{ int fd = open("/dev/console", O_RDWR | O_NOCTTY);
	  if (fd >= 0) { dup2(fd, 0); dup2(fd, 1); dup2(fd, 2); if (fd > 2) close(fd); } }

	setenv("PATH", "/sbin:/bin:/usr/sbin:/usr/bin", 1);
	setenv("HOME", "/root", 1);
	setenv("TERM", "linux", 1);
	unsetenv("TLM_BOOT");
	umask(022);
	if (!selftest) { if (chdir("/")) {} mount_basics(); }
	say(selftest ? "start (test)" : "start (OpenRC + getty)");

	memset(&sa, 0, sizeof sa); sa.sa_handler = on_sig; sigemptyset(&sa.sa_mask);
	sigaction(SIGTERM, &sa, NULL); sigaction(SIGINT, &sa, NULL);
	sigaction(SIGUSR1, &sa, NULL); sigaction(SIGUSR2, &sa, NULL);
	signal(SIGHUP, SIG_IGN); signal(SIGQUIT, SIG_IGN); signal(SIGPIPE, SIG_IGN);
	/* SIGCHLD blokowany i odbierany przez sigsuspend - bez wyscigow */
	sigemptyset(&blk); sigaddset(&blk, SIGCHLD); sigprocmask(SIG_BLOCK, &blk, NULL);
	sa.sa_handler = on_sig; sigaction(SIGCHLD, &sa, NULL);

	if (selftest) {
		static const char *const a[] = { "/bin/sh", "-c", "exit 0", NULL };
		spawn(a, 0);
	} else {
		static const char *const a[] = { "/bin/busybox", "sh", "-c",
			"/sbin/openrc sysinit; /sbin/openrc boot; /sbin/openrc default", NULL };
		boot_pid = spawn(a, 0);
		for (i = 0; i < NTTY; i++) start_getty(i);
	}
	t0 = time(NULL);

	sigemptyset(&none);
	for (;;) {
		pid_t p; int st;
		while ((p = waitpid(-1, &st, WNOHANG)) > 0) {
			if (p == boot_pid) boot_pid = 0;
			if (p == rescue_pid) rescue_pid = 0;
			for (i = 0; i < NTTY; i++) if (p == gpid[i]) {
				gpid[i] = 0;
				if (WIFEXITED(st) && WEXITSTATUS(st) == 127 && time(NULL) - gtime[i] < 2) { /* brak getty */ }
				else gettys_ok = 1;
			}
		}
		if (want_stop) shutdown_system(want_stop);
		if (selftest) {
			if (time(NULL) - t0 >= 2) { say("test OK"); _exit(0); }
		} else {
			/* respawn getty z limitem tempa (max raz na sekunde na terminal) */
			for (i = 0; i < NTTY; i++)
				if (!gpid[i] && time(NULL) != gtime[i]) start_getty(i);
			/* zadne getty nie wstalo przez 10 s => powloka ratunkowa na konsoli */
			if (!gettys_ok && time(NULL) - t0 >= 10 && !rescue_pid) { say("getty nie dziala - powloka ratunkowa"); start_rescue(); }
			if (rescue_pid == 0 && !gettys_ok && time(NULL) - t0 >= 10) { /* rescue sam sie zakonczyl - ponow */ start_rescue(); }
		}
		/* czekaj na sygnal, max 1 s (do respawnu / timerow) */
		{ struct timespec ts = { 1, 0 }; siginfo_t si;
		  sigtimedwait(&blk, &si, &ts); }
	}
}
