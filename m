Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2H3e-00073I-98
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2005 19:29:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2H3b-00072c-RX
	for grub-devel@gnu.org; Mon, 08 Aug 2005 19:29:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2H2x-0006lq-Sl
	for grub-devel@gnu.org; Mon, 08 Aug 2005 19:28:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2H2v-0006Ta-Gw
	for grub-devel@gnu.org; Mon, 08 Aug 2005 19:28:41 -0400
Received: from [205.158.62.67] (helo=webmail-outgoing.us4.outblaze.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E2GtK-0003Ap-RA
	for grub-devel@gnu.org; Mon, 08 Aug 2005 19:18:47 -0400
Received: from unknown (unknown [192.168.9.180])
	by webmail-outgoing.us4.outblaze.com (Postfix) with QMQP id
	8CE1718001DE
	for <grub-devel@gnu.org>; Mon,  8 Aug 2005 23:04:31 +0000 (GMT)
X-OB-Received: from unknown (205.158.62.49)
	by wfilter.us4.outblaze.com; 8 Aug 2005 23:04:31 -0000
Received: by ws1-1.us4.outblaze.com (Postfix, from userid 1001)
	id 7F9534BEAD; Mon,  8 Aug 2005 23:04:31 +0000 (GMT)
Content-Transfer-Encoding: 7bit
Content-Type: multipart/alternative; boundary="_----------=_1123542271154701"
MIME-Version: 1.0
Date: Mon, 08 Aug 2005 18:04:31 -0500
Received: from [84.53.202.16] by ws1-1.us4.outblaze.com with http for
	nruslan@mail.com; Mon, 08 Aug 2005 18:04:31 -0500
From: "Ruslan Nikolaev" <nruslan@mail.com>
To: grub-devel@gnu.org
X-Originating-Ip: 84.53.202.16
X-Originating-Server: ws1-1.us4.outblaze.com
Message-Id: <20050808230431.7F9534BEAD@ws1-1.us4.outblaze.com>
Subject: [PATCH] x86_64 compiling (fixed message)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 08 Aug 2005 23:29:24 -0000

This is a multi-part message in MIME format.

--_----------=_1123542271154701
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="iso-8859-5"

I'm sorry... Previous message contains patch w/o new lines.

PATCH:

diff -urN old/configure.ac new/configure.ac

--- old/configure.ac 2005-08-08 19:08:41.000000000 +0000

+++ new/configure.ac 2005-08-09 01:25:14.135290880 +0000

@@ -22,16 +22,27 @@

case "$host_cpu" in

i[[3456]]86) host_cpu=3Di386 ;;

+ x86_64) ;;

powerpc) ;;

*) AC_MSG_ERROR([unsupported CPU type]) ;;

esac

case "$host_cpu"-"$host_vendor" in

i386-*) host_vendor=3Dpc ;;

+ x86_64-*) host_vendor=3Dpc ;;

powerpc-*) host_vendor=3Dieee1275 ;;

*) AC_MSG_ERROR([unsupported machine type]) ;;

esac

+# Keep CC for BUILD_CC

+CC_ARCH=3D"$CC"

+

+# Override x86_64 settings

+if test "x$host_cpu" =3D xx86_64; then

+ CC=3D"$CC -m32"

+ LD=3D"ld -melf_i386"

+fi

+

AC_SUBST(host_cpu)

AC_SUBST(host_vendor)

@@ -62,8 +73,8 @@

tmp_CFLAGS=3D"$tmp_CFLAGS -O2 -fno-strength-reduce -fno-unroll-loops"

fi

- # Force no alignment to save space on i386.

- if test "x$host_cpu" =3D xi386; then

+ # Force no alignment to save space on i386/x86_64.

+ if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then

AC_CACHE_CHECK([whether -falign-loops works], [falign_loop_flag], [

CFLAGS=3D"-falign-loops=3D1"

AC_TRY_COMPILE(, , [falign_loop_flag=3Dyes], [falign_loop_flag=3Dno])

@@ -82,13 +93,13 @@

# Defined in aclocal.m4.

grub_ASM_USCORE

-if test "x$host_cpu" =3D xi386; then

+if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then

grub_CHECK_START_SYMBOL

grub_CHECK_BSS_START_SYMBOL

grub_CHECK_END_SYMBOL

fi

-if test "x$host_cpu" =3D xi386; then

+if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then

grub_I386_ASM_PREFIX_REQUIREMENT

grub_I386_ASM_ADDR32

grub_I386_ASM_ABSOLUTE_WITHOUT_ASTERISK

@@ -113,7 +124,7 @@

AC_CHECK_PROGS(BUILD_CC, [gcc egcs cc],

[AC_MSG_ERROR([none of gcc, egcs and cc is found. set BUILD_CC
manually.])])

else

- BUILD_CC=3D"$CC"

+ BUILD_CC=3D"$CC_ARCH"

AC_SUBST(BUILD_CC)

fi

@@ -130,8 +141,8 @@

AC_CHECK_SIZEOF(void *)

AC_CHECK_SIZEOF(long)

-# Check LZO when compiling for the i386.

-if test "x$host_cpu" =3D xi386; then

+# Check LZO when compiling for the i386/x86_64.

+if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then

AC_CHECK_LIB(lzo, __lzo_init2, ,

AC_MSG_ERROR([LZO library version 1.02 or later is required]))

AC_CHECK_FUNC(lzo1x_999_compress, ,

@@ -150,6 +161,13 @@

CFLAGS=3D"$tmp_CFLAGS"

CPPFLAGS=3D"$tmp_CPPFLAGS"

+# Create links for x86_64

+if test "x$host_cpu" =3D xx86_64; then

+ AC_CONFIG_LINKS([include/grub/x86_64:include/grub/i386])

+ AC_CONFIG_LINKS([conf/x86_64-$host_vendor.mk:conf/i386-$host_vendor.mk

+ conf/x86_64-$host_vendor.rmk:conf/i386-$host_vendor.rmk])

+fi

+

# Output files.

AC_CONFIG_LINKS([include/grub/cpu:include/grub/$host_cpu

include/grub/machine:include/grub/$host_cpu/$host_vendor])

--=20
___________________________________________________________
Sign-up for Ads Free at Mail.com
http://promo.mail.com/adsfreejump.htm


--_----------=_1123542271154701
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset="iso-8859-5"

<P>I'm sorry... Previous message contains patch w/o new lines.</P>
<P>PATCH:</P><FONT size=3D2>
<P>diff -urN old/configure.ac new/configure.ac</P>
<P>--- old/configure.ac 2005-08-08 19:08:41.000000000 +0000</P>
<P>+++ new/configure.ac 2005-08-09 01:25:14.135290880 +0000</P>
<P>@@ -22,16 +22,27 @@</P>
<P></P>
<P>case "$host_cpu" in</P>
<P>i[[3456]]86) host_cpu=3Di386 ;;</P>
<P>+ x86_64) ;;</P>
<P>powerpc) ;;</P>
<P>*) AC_MSG_ERROR([unsupported CPU type]) ;;</P>
<P>esac</P>
<P></P>
<P>case "$host_cpu"-"$host_vendor" in</P>
<P>i386-*) host_vendor=3Dpc ;;</P>
<P>+ x86_64-*) host_vendor=3Dpc ;;</P>
<P>powerpc-*) host_vendor=3Dieee1275 ;;</P>
<P>*) AC_MSG_ERROR([unsupported machine type]) ;;</P>
<P>esac</P>
<P></P>
<P>+# Keep CC for BUILD_CC</P>
<P>+CC_ARCH=3D"$CC"</P>
<P>+</P>
<P>+# Override x86_64 settings</P>
<P>+if test "x$host_cpu" =3D xx86_64; then</P>
<P>+ CC=3D"$CC -m32"</P>
<P>+ LD=3D"ld -melf_i386"</P>
<P>+fi</P>
<P>+</P>
<P>AC_SUBST(host_cpu)</P>
<P>AC_SUBST(host_vendor)</P>
<P></P>
<P>@@ -62,8 +73,8 @@</P>
<P>tmp_CFLAGS=3D"$tmp_CFLAGS -O2 -fno-strength-reduce -fno-unroll-loops"</P>
<P>fi</P>
<P></P>
<P>- # Force no alignment to save space on i386.</P>
<P>- if test "x$host_cpu" =3D xi386; then</P>
<P>+ # Force no alignment to save space on i386/x86_64.</P>
<P>+ if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then</P>
<P>AC_CACHE_CHECK([whether -falign-loops works], [falign_loop_flag], [</P>
<P>CFLAGS=3D"-falign-loops=3D1"</P>
<P>AC_TRY_COMPILE(, , [falign_loop_flag=3Dyes], [falign_loop_flag=3Dno])</P>
<P>@@ -82,13 +93,13 @@</P>
<P></P>
<P># Defined in aclocal.m4.</P>
<P>grub_ASM_USCORE</P>
<P>-if test "x$host_cpu" =3D xi386; then</P>
<P>+if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then</P>
<P>grub_CHECK_START_SYMBOL</P>
<P>grub_CHECK_BSS_START_SYMBOL</P>
<P>grub_CHECK_END_SYMBOL</P>
<P>fi</P>
<P></P>
<P>-if test "x$host_cpu" =3D xi386; then</P>
<P>+if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then</P>
<P>grub_I386_ASM_PREFIX_REQUIREMENT</P>
<P>grub_I386_ASM_ADDR32</P>
<P>grub_I386_ASM_ABSOLUTE_WITHOUT_ASTERISK</P>
<P>@@ -113,7 +124,7 @@</P>
<P>AC_CHECK_PROGS(BUILD_CC, [gcc egcs cc],</P>
<P>[AC_MSG_ERROR([none of gcc, egcs and cc is found. set BUILD_CC manually.=
])])</P>
<P>else</P>
<P>- BUILD_CC=3D"$CC"</P>
<P>+ BUILD_CC=3D"$CC_ARCH"</P>
<P>AC_SUBST(BUILD_CC)</P>
<P>fi</P>
<P></P>
<P>@@ -130,8 +141,8 @@</P>
<P>AC_CHECK_SIZEOF(void *)</P>
<P>AC_CHECK_SIZEOF(long)</P>
<P></P>
<P>-# Check LZO when compiling for the i386.</P>
<P>-if test "x$host_cpu" =3D xi386; then</P>
<P>+# Check LZO when compiling for the i386/x86_64.</P>
<P>+if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then</P>
<P>AC_CHECK_LIB(lzo, __lzo_init2, ,</P>
<P>AC_MSG_ERROR([LZO library version 1.02 or later is required]))</P>
<P>AC_CHECK_FUNC(lzo1x_999_compress, , </P>
<P>@@ -150,6 +161,13 @@</P>
<P>CFLAGS=3D"$tmp_CFLAGS"</P>
<P>CPPFLAGS=3D"$tmp_CPPFLAGS"</P>
<P></P>
<P>+# Create links for x86_64</P>
<P>+if test "x$host_cpu" =3D xx86_64; then</P>
<P>+ AC_CONFIG_LINKS([include/grub/x86_64:include/grub/i386])</P>
<P>+ AC_CONFIG_LINKS([conf/x86_64-$host_vendor.mk:conf/i386-$host_vendor.mk=
</P>
<P>+ conf/x86_64-$host_vendor.rmk:conf/i386-$host_vendor.rmk])</P>
<P>+fi</P>
<P>+</P>
<P># Output files.</P>
<P>AC_CONFIG_LINKS([include/grub/cpu:include/grub/$host_cpu</P>
<P>include/grub/machine:include/grub/$host_cpu/$host_vendor])</P></FONT><BR>

--=20
<p>___________________________________________________________<br>Sign-up f=
or Ads Free at Mail.com<br>
<a href=3D"http://mail01.mail.com/scripts/payment/adtracking.cgi?bannercode=
=3Dadsfreejump01" target=3D"_blank">http://www.mail.com/?sr=3Dsignup</a></p>

--_----------=_1123542271154701--



