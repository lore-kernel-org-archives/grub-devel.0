Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XruEP-0004F3-TV
	for mharc-grub-devel@gnu.org; Fri, 21 Nov 2014 14:51:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39314)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daggs@gmx.com>) id 1XruEH-00046R-Et
	for grub-devel@gnu.org; Fri, 21 Nov 2014 14:51:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daggs@gmx.com>) id 1XruE9-0005Uq-IF
	for grub-devel@gnu.org; Fri, 21 Nov 2014 14:50:52 -0500
Received: from mout.gmx.net ([212.227.15.18]:55035)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daggs@gmx.com>) id 1XruE9-0005UU-7d
	for grub-devel@gnu.org; Fri, 21 Nov 2014 14:50:45 -0500
Received: from [109.67.171.137] by 3capp-mailcom-bs06.server.lan (via HTTP);
	Fri, 21 Nov 2014 20:50:42 +0100
MIME-Version: 1.0
Message-ID: <trinity-a0867f65-8551-4485-b281-e893bfed01fc-1416599442421@3capp-mailcom-bs06>
From: daggs <daggs@gmx.com>
To: grub-devel@gnu.org
Subject: [PATCH] force lfs for posix systems.
Content-Type: multipart/mixed;
	boundary=rekcebs-3cf78e89-b5ce-4eea-b184-8a7b0b920139
Date: Fri, 21 Nov 2014 20:50:42 +0100
Importance: normal
Sensitivity: Normal
X-Priority: 3
X-Provags-ID: V03:K0:wSHISAs9798TiX3qQRn3hx0OgTNaS2qwL0ItXpLgzWC
	fSqtfyEswBSOBg94M17FIAniQlZGmUEYQZsNdJWYyTyZXx6FPk
	4tdskMG969YWfrlrPdpfjLKm0yxXTH6wNLIkwOo2a5mvAZ44yt
	H28i0OvWxhMEcSgFk56hX9CypittGwhJFR0+F3agtxkhlBbkkf
	w7MTtGhj2YmWGzj7p5XIcA1P3pTzC7O8StUXo3QDS6coFy5dTD
	bh2EHZ3c4ebRn9pfn92F+QnqiKCMBcatPEiTaNuBmWVkBAQn//
	pEYchSeoQplv9P8LzFh2qNamA+s
X-UI-Out-Filterresults: notjunk:1;
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 212.227.15.18
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 21 Nov 2014 19:51:01 -0000

--rekcebs-3cf78e89-b5ce-4eea-b184-8a7b0b920139
Content-Type: text/plain; charset=UTF-8

Greetings,

I'd like to propose the following patch which allows grub to compiled against musl libc.
the chance that someone will try to compile new grub in glibc-2.1 and below is pretty slim.

it was tested on grub-2.02_beta2.

Thanks.
--rekcebs-3cf78e89-b5ce-4eea-b184-8a7b0b920139
Content-Type: text/x-patch
Content-Disposition: attachment;
 filename=0010-force_lfs_for_posix_systems.patch

--- a/grub-core/osdep/unix/hostdisk.c	2014-11-21 19:07:33.780000000 +0000
+++ b/grub-core/osdep/unix/hostdisk.c	2014-11-21 19:10:48.690000000 +0000
@@ -48,11 +48,6 @@
 #ifdef __linux__
 # include <sys/ioctl.h>         /* ioctl */
 # include <sys/mount.h>
-# if !defined(__GLIBC__) || \
-        ((__GLIBC__ < 2) || ((__GLIBC__ == 2) && (__GLIBC_MINOR__ < 1)))
-/* Maybe libc doesn't have large file support.  */
-#  include <linux/unistd.h>     /* _llseek */
-# endif /* (GLIBC < 2) || ((__GLIBC__ == 2) && (__GLIBC_MINOR < 1)) */
 #endif /* __linux__ */
 
 grub_uint64_t
@@ -79,24 +74,6 @@ grub_util_get_fd_size (grub_util_fd_t fd
   return st.st_size;
 }
 
-#if defined(__linux__) && (!defined(__GLIBC__) || \
-        ((__GLIBC__ < 2) || ((__GLIBC__ == 2) && (__GLIBC_MINOR__ < 1))))
-  /* Maybe libc doesn't have large file support.  */
-int
-grub_util_fd_seek (grub_util_fd_t fd, grub_uint64_t off)
-{
-  loff_t offset, result;
-  static int _llseek (uint filedes, ulong hi, ulong lo,
-		      loff_t *res, uint wh);
-  _syscall5 (int, _llseek, uint, filedes, ulong, hi, ulong, lo,
-	     loff_t *, res, uint, wh);
-
-  offset = (loff_t) off;
-  if (_llseek (fd, offset >> 32, offset & 0xffffffff, &result, SEEK_SET))
-    return -1;
-  return GRUB_ERR_NONE;
-}
-#else
 int
 grub_util_fd_seek (grub_util_fd_t fd, grub_uint64_t off)
 {
@@ -107,8 +84,6 @@ grub_util_fd_seek (grub_util_fd_t fd, gr
 
   return 0;
 }
-#endif
-
 
 /* Read LEN bytes from FD in BUF. Return less than or equal to zero if an
    error occurs, otherwise return LEN.  */
--rekcebs-3cf78e89-b5ce-4eea-b184-8a7b0b920139--

