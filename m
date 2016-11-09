Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c4amy-0002N9-G7
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2016 16:52:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34286)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1c4amv-0002Lw-Qv
	for grub-devel@gnu.org; Wed, 09 Nov 2016 16:52:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aaro.koskinen@iki.fi>) id 1c4amq-0004XE-V7
	for grub-devel@gnu.org; Wed, 09 Nov 2016 16:52:09 -0500
Received: from emh06.mail.saunalahti.fi ([62.142.5.116]:49293)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <aaro.koskinen@iki.fi>)
	id 1c4amq-0004Wi-L6
	for grub-devel@gnu.org; Wed, 09 Nov 2016 16:52:04 -0500
Received: from raspberrypi-2.musicnaut.iki.fi
	(85-76-21-130-nat.elisa-mobile.fi [85.76.21.130])
	by emh06.mail.saunalahti.fi (Postfix) with ESMTP id 07D2B69964;
	Wed,  9 Nov 2016 23:52:00 +0200 (EET)
Date: Wed, 9 Nov 2016 23:52:00 +0200
From: Aaro Koskinen <aaro.koskinen@iki.fi>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: phcoder@gmail.com
Subject: Re: powerpc-ieee1275 and grub-mkfont dependency
Message-ID: <20161109215200.mjtlexywyfnctqz4@raspberrypi-2.musicnaut.iki.fi>
References: <20161108222359.mf2wanxahhajfwjh@raspberrypi-2.musicnaut.iki.fi>
	<20161109184654.GA30214@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20161109184654.GA30214@router-fw-old.local.net-space.pl>
User-Agent: NeoMutt/20161014 (1.7.1)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 62.142.5.116
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Nov 2016 21:52:10 -0000

Hi,

On Wed, Nov 09, 2016 at 07:46:54PM +0100, Daniel Kiper wrote:
> On Wed, Nov 09, 2016 at 12:23:59AM +0200, Aaro Koskinen wrote:
> > When upgrading from 2.00 to 2.02~beta3, I noticed that on powerpc it's
> > no longer possible to build with --disable-grub-mkfont: ./configure
> > forces it and complains about missing fontconfig etc.
> >
> > However, when I delete those checks from the configure script, I'm able
> > to build and install a working bootloader for my G4 & G5 Macs (with the
> > same functionality as with 2.00, using either OF console or serial).
> >
> > So I think those configure checks should be relaxed. I think it's overkill
> > to require fontconfig etc. stuff just to build a serial console bootloader
> > for G5 server.
> 
> No problem. Could you send us a fix for this issue?

I'm using the below patch.

A.

---8<---

From beb8ca2c32e1720686a476b61d492ad2b5ed2c3a Mon Sep 17 00:00:00 2001
From: Aaro Koskinen <aaro.koskinen@iki.fi>
Date: Wed, 9 Nov 2016 23:26:43 +0200
Subject: [PATCH] configure.ac: don't require build time grub-mkfont on
 powerpc-ieee1275

Don't require build time grub-mkfont on powerpc-ieee1275.

Signed-off-by: Aaro Koskinen <aaro.koskinen@iki.fi>
---
 configure.ac | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/configure.ac b/configure.ac
index 9ddfc53..3d25510 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1555,11 +1555,11 @@ if test x"$grub_build_mkfont_excuse" = x ; then
 else
   enable_build_grub_mkfont=no
 fi
-if test x"$enable_build_grub_mkfont" = xno && ( test "x$platform" = xqemu || test "x$platform" = xloongson || test "x$platform" = xqemu_mips || test "x$target_cpu"-"$platform" = xpowerpc-ieee1275 || test "x$platform" = xcoreboot ); then
+if test x"$enable_build_grub_mkfont" = xno && ( test "x$platform" = xqemu || test "x$platform" = xloongson || test "x$platform" = xqemu_mips || test "x$platform" = xcoreboot ); then
   if test x"$grub_build_mkfont_excuse" = x ; then
-    AC_MSG_ERROR([qemu, powerpc-ieee1275, coreboot and loongson ports needs build-time grub-mkfont])
+    AC_MSG_ERROR([qemu, coreboot and loongson ports need build-time grub-mkfont])
   else
-    AC_MSG_ERROR([qemu, powerpc-ieee1275, coreboot and loongson ports needs build-time grub-mkfont ($grub_build_mkfont_excuse)])
+    AC_MSG_ERROR([qemu, coreboot and loongson ports need build-time grub-mkfont ($grub_build_mkfont_excuse)])
   fi
 fi
 
@@ -1629,11 +1629,11 @@ if test x"$enable_build_grub_mkfont" = xno ; then
   FONT_SOURCE=
 fi
 
-if test "x$FONT_SOURCE" = x && ( test "x$platform" = xqemu || test "x$platform" = xloongson || test "x$platform" = xqemu_mips || test "x$target_cpu"-"$platform" = xpowerpc-ieee1275 || test "x$platform" = xcoreboot ); then
+if test "x$FONT_SOURCE" = x && ( test "x$platform" = xqemu || test "x$platform" = xloongson || test "x$platform" = xqemu_mips || test "x$platform" = xcoreboot ); then
   if test x"$grub_build_mkfont_excuse" = x ; then
-    AC_MSG_ERROR([qemu, powerpc-ieee1275, coreboot and loongson ports need unifont])
+    AC_MSG_ERROR([qemu, coreboot and loongson ports need unifont])
   else
-    AC_MSG_ERROR([qemu, powerpc-ieee1275, coreboot and loongson ports need unifont ($grub_build_mkfont_excuse)])
+    AC_MSG_ERROR([qemu, coreboot and loongson ports need unifont ($grub_build_mkfont_excuse)])
   fi
 fi
 
-- 
2.9.2


