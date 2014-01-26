Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W7YCe-00052F-Cq
	for mharc-grub-devel@gnu.org; Sun, 26 Jan 2014 17:29:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50193)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1W7YCX-00051A-Kl
	for grub-devel@gnu.org; Sun, 26 Jan 2014 17:29:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1W7YCS-0007b0-0S
	for grub-devel@gnu.org; Sun, 26 Jan 2014 17:29:13 -0500
Received: from mail-bk0-f51.google.com ([209.85.214.51]:53644)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1W7YCR-0007an-Pq
	for grub-devel@gnu.org; Sun, 26 Jan 2014 17:29:07 -0500
Received: by mail-bk0-f51.google.com with SMTP id w10so2439650bkz.24
	for <grub-devel@gnu.org>; Sun, 26 Jan 2014 14:29:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type;
	bh=vOAEyRe8GRje+dLxTU7CLKBxXBZ3ax0UJlq/eDqWb4s=;
	b=fbV0MEiQ4Fwb+epys/+q1G90Kze68aIvGbsjNx7SZMXDENju/IA1JhHe/TJNzpoiKX
	9fFn3mgvn/SK8DIqY8TopUumMzmITIWhmGwC/DWUcrfeShej7EoJtk0lehjKKIGczFYS
	dbF5GYe3HG4pt3Vo4nFheqLgD5eSso30NIMDtib5bd7zCuUK7khv4tzNSlSQGiWL7hxg
	SXCo4a0WaNeaS7KnwCG3MMcLCfAMRhj15sxoYY4sDM9Iovd1CKYAdmE6vELufINiDkN8
	SqGuuOo5+b6lyOk47od9llzgcEF56E4Zm5Z6leymgdWwUbDKSrbVAFf4HoAGisTfAVOi
	KzDA==
X-Gm-Message-State: ALoCoQmlnH+PRAck4CUjFSFfzxpEzch3coMJASdR97mCltXjKtrIrL4qJDLBBM1azTp7WShIRV76
X-Received: by 10.204.53.201 with SMTP id n9mr3818140bkg.85.1390775345927;
	Sun, 26 Jan 2014 14:29:05 -0800 (PST)
Received: from crass-Ideapad-Z570 ([2605:6000:100c:4078:a587:b7f3:867b:8cea])
	by mx.google.com with ESMTPSA id
	d5sm11301632bkc.9.2014.01.26.14.29.04 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sun, 26 Jan 2014 14:29:05 -0800 (PST)
Date: Sun, 26 Jan 2014 16:29:00 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Subject: Add TARGET_CFLAGS to efiemu link format test
Message-ID: <20140126162900.1b2c2b86@crass-Ideapad-Z570>
X-Mailer: Claws Mail 3.9.3 (GTK+ 2.24.20; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="MP_/H1hfqlNCRF8iJO3LQIXNdap"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.214.51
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
X-List-Received-Date: Sun, 26 Jan 2014 22:29:18 -0000

--MP_/H1hfqlNCRF8iJO3LQIXNdap
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Its been a while since I've compiled grub using the latest git.  When I
just did, the build now fails in configure when evaluating the efiemu
link format test (which was being automatically chosen by efiemu
option being guessed to "yes"). The proximate issue was that the test
program failed to compile due to a missing include directory (which may
be the result of a packaging issue on my machine).

Whereas when compiling for the emu platform the efiemu allows for the
CFLAGS to be affected by the TARGET_CFLAGS environment variable, there
is no equivalent method to affect the CFLAGS of the test for i386
platforms.  So I added TARGET_CFLAGS (and TARGET_LDFLAGS) for symmetry
with the emu platform.

The attached patch allowed me to successfully compile with efiemu
(untested since I don't actually use efiemu).  Perhaps it will be of
use to others.

Glenn


--MP_/H1hfqlNCRF8iJO3LQIXNdap
Content-Type: text/x-patch
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename=add-target-cflags-to-efiemu-link-format-test.patch

diff --git a/configure.ac b/configure.ac
index 8888c2f..1a8c341 100644
--- a/configure.ac
+++ b/configure.ac
@@ -718,7 +718,7 @@ if test x"$platform" = xefi ; then
 fi
 if test x"$efiemu_excuse" = x ; then
   AC_CACHE_CHECK([whether options required for efiemu work], grub_cv_cc_efiemu, [
-    CFLAGS="-m64 -nostdlib -O2 -mcmodel=large -mno-red-zone"
+    CFLAGS="$TARGET_CFLAGS -m64 -nostdlib -O2 -mcmodel=large -mno-red-zone"
     AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
 		      [grub_cv_cc_efiemu=yes],
 		      [grub_cv_cc_efiemu=no])
@@ -731,8 +731,8 @@ if test x"$efiemu_excuse" = x ; then
   AC_CACHE_CHECK([for efiemu64 linking format], [grub_cv_target_cc_efiemu64_link_format], [
     grub_cv_target_cc_efiemu64_link_format=unknown
     for format in -melf_x86_64 -melf_x86_64_fbsd -melf_x86_64_obsd -melf_x86_64_haiku -arch,x86_64; do
-      CFLAGS="-m64 -nostdlib -O2 -mcmodel=large -mno-red-zone"
-      LDFLAGS="-m64 -Wl,$format -nostdlib -static"
+      CFLAGS="$TARGET_CFLAGS -m64 -nostdlib -O2 -mcmodel=large -mno-red-zone"
+      LDFLAGS="$TARGET_LDFLAGS -m64 -Wl,$format -nostdlib -static"
       AC_LINK_IFELSE([AC_LANG_PROGRAM([[
       asm (".globl start; start:");
       asm (".globl _start; _start:");

--MP_/H1hfqlNCRF8iJO3LQIXNdap--

