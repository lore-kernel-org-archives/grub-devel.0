Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2GGB-0008T7-F4
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2005 18:38:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2GBw-0007Wz-2b
	for grub-devel@gnu.org; Mon, 08 Aug 2005 18:33:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2GBc-0007P1-C9
	for grub-devel@gnu.org; Mon, 08 Aug 2005 18:33:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2GBb-0007Nn-8n
	for grub-devel@gnu.org; Mon, 08 Aug 2005 18:33:35 -0400
Received: from [205.158.62.67] (helo=webmail-outgoing.us4.outblaze.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E2GKF-0000q4-Km
	for grub-devel@gnu.org; Mon, 08 Aug 2005 18:42:32 -0400
Received: from unknown (unknown [192.168.9.180])
	by webmail-outgoing.us4.outblaze.com (Postfix) with QMQP id
	BEF3618001B3
	for <grub-devel@gnu.org>; Mon,  8 Aug 2005 22:27:48 +0000 (GMT)
X-OB-Received: from unknown (205.158.62.49)
	by wfilter.us4.outblaze.com; 8 Aug 2005 22:27:48 -0000
Received: by ws1-1.us4.outblaze.com (Postfix, from userid 1001)
	id B0FC14BEAD; Mon,  8 Aug 2005 22:27:48 +0000 (GMT)
Content-Transfer-Encoding: 7bit
Content-Type: multipart/alternative; boundary="_----------=_1123540068315351"
MIME-Version: 1.0
Date: Mon, 08 Aug 2005 17:27:48 -0500
Received: from [84.53.202.16] by ws1-1.us4.outblaze.com with http for
	nruslan@mail.com; Mon, 08 Aug 2005 17:27:48 -0500
From: "Ruslan Nikolaev" <nruslan@mail.com>
To: grub-devel@gnu.org
X-Originating-Ip: 84.53.202.16
X-Originating-Server: ws1-1.us4.outblaze.com
Message-Id: <20050808222748.B0FC14BEAD@ws1-1.us4.outblaze.com>
Subject: [PATCH] x86_64 compiling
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
X-List-Received-Date: Mon, 08 Aug 2005 22:38:18 -0000

This is a multi-part message in MIME format.

--_----------=_1123540068315351
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="iso-8859-5"

Hi all! I recently made patch for x86_64 compiling support. It seems to
be working (I've tested it with chain loading). Please note that CC_ARCH
is keeped just for passing it to BUILD_CC because CC is overrided for
amd64. Also it creates links to i386 specific headers and config files
during configuring.

What do you think about it?

2005-08-08  Ruslan Nikolaev  <nruslan@mail.com>  * configure.ac: Added
x86_64 support.

PATCH:

diff -urN old/configure.ac new/configure.ac ---
old/configure.ac 2005-08-08 19:08:41.000000000 +0000 +++
new/configure.ac 2005-08-09 01:25:14.135290880 +0000 @@ -22,16 +22,27 @@
 case "$host_cpu" in i[[3456]]86) host_cpu=3Di386 ;; +  x86_64) ;; powerpc)
;; *) AC_MSG_ERROR([unsupported CPU type]) ;;  esac  case
"$host_cpu"-"$host_vendor" in i386-*) host_vendor=3Dpc ;; +  x86_64-*)
host_vendor=3Dpc ;; powerpc-*) host_vendor=3Dieee1275 ;; *)
AC_MSG_ERROR([unsupported machine type]) ;;  esac +# Keep CC for BUILD_CC
+CC_ARCH=3D"$CC" + +# Override x86_64 settings +if test "x$host_cpu" =3D
xx86_64; then +  CC=3D"$CC -m32" +  LD=3D"ld -melf_i386" +fi +
 AC_SUBST(host_cpu)  AC_SUBST(host_vendor) @@ -62,8 +73,8 @@
tmp_CFLAGS=3D"$tmp_CFLAGS -O2 -fno-strength-reduce -fno-unroll-loops" fi -=
=20
# Force no alignment to save space on i386. -  if test "x$host_cpu" =3D
xi386; then +  # Force no alignment to save space on i386/x86_64. +  if
test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then
AC_CACHE_CHECK([whether -falign-loops works], [falign_loop_flag], [
CFLAGS=3D"-falign-loops=3D1" AC_TRY_COMPILE(, , [falign_loop_flag=3Dyes],
[falign_loop_flag=3Dno]) @@ -82,13 +93,13 @@  # Defined in aclocal.m4.
 grub_ASM_USCORE -if test "x$host_cpu" =3D xi386; then +if test
"x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then
grub_CHECK_START_SYMBOL grub_CHECK_BSS_START_SYMBOL grub_CHECK_END_SYMBOL
 fi -if test "x$host_cpu" =3D xi386; then +if test "x$host_cpu" =3D xi386 -o
"x$host_cpu" =3D xx86_64; then grub_I386_ASM_PREFIX_REQUIREMENT
grub_I386_ASM_ADDR32 grub_I386_ASM_ABSOLUTE_WITHOUT_ASTERISK @@ -113,7
+124,7 @@ AC_CHECK_PROGS(BUILD_CC, [gcc egcs cc], [AC_MSG_ERROR([none of
gcc, egcs and cc is found. set BUILD_CC manually.])])  else -=20
BUILD_CC=3D"$CC" +  BUILD_CC=3D"$CC_ARCH" AC_SUBST(BUILD_CC)  fi @@ -130,8
+141,8 @@  AC_CHECK_SIZEOF(void *)  AC_CHECK_SIZEOF(long) -# Check LZO
when compiling for the i386. -if test "x$host_cpu" =3D xi386; then +# Check
LZO when compiling for the i386/x86_64. +if test "x$host_cpu" =3D xi386 -o
"x$host_cpu" =3D xx86_64; then AC_CHECK_LIB(lzo, __lzo_init2, ,
AC_MSG_ERROR([LZO library version 1.02 or later is required]))
AC_CHECK_FUNC(lzo1x_999_compress, , @@ -150,6 +161,13 @@
 CFLAGS=3D"$tmp_CFLAGS"  CPPFLAGS=3D"$tmp_CPPFLAGS" +# Create links for
x86_64 +if test "x$host_cpu" =3D xx86_64; then +=20
AC_CONFIG_LINKS([include/grub/x86_64:include/grub/i386]) +=20
AC_CONFIG_LINKS([conf/x86_64-$host_vendor.mk:conf/i386-$host_vendor.mk +=20
 conf/x86_64-$host_vendor.rmk:conf/i386-$host_vendor.rmk]) +fi +  #
Output files.  AC_CONFIG_LINKS([include/grub/cpu:include/grub/$host_cpu
  include/grub/machine:include/grub/$host_cpu/$host_vendor])

--=20
___________________________________________________________
Sign-up for Ads Free at Mail.com
http://promo.mail.com/adsfreejump.htm


--_----------=_1123540068315351
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset="iso-8859-5"

<P>Hi all!

I recently made patch for x86_64 compiling support. It seems to be working =
(I've tested it with chain loading).
Please note that CC_ARCH is keeped just for passing it to BUILD_CC because =
CC is overrided for amd64. Also it creates links to i386 specific headers a=
nd config files during configuring.
</P>
<P>What do you think about it?</P>
<P>2005-08-08&nbsp; Ruslan Nikolaev&nbsp; &lt;nruslan@mail.com&gt;
&nbsp;* configure.ac: Added x86_64 support.</P>
<P>&nbsp;</P>
<P>PATCH:</P>
<P>diff -urN old/configure.ac new/configure.ac
--- old/configure.ac&nbsp;2005-08-08 19:08:41.000000000 +0000
+++ new/configure.ac&nbsp;2005-08-09 01:25:14.135290880 +0000
@@ -22,16 +22,27 @@
&nbsp;
&nbsp;case "$host_cpu" in
&nbsp;&nbsp; i[[3456]]86) host_cpu=3Di386 ;;
+&nbsp; x86_64) ;;
&nbsp;&nbsp; powerpc) ;;
&nbsp;&nbsp; *) AC_MSG_ERROR([unsupported CPU type]) ;;
&nbsp;esac
&nbsp;
&nbsp;case "$host_cpu"-"$host_vendor" in
&nbsp;&nbsp; i386-*) host_vendor=3Dpc ;;
+&nbsp; x86_64-*) host_vendor=3Dpc ;;
&nbsp;&nbsp; powerpc-*) host_vendor=3Dieee1275 ;;
&nbsp;&nbsp; *) AC_MSG_ERROR([unsupported machine type]) ;;
&nbsp;esac
&nbsp;
+# Keep CC for BUILD_CC
+CC_ARCH=3D"$CC"
+
+# Override x86_64 settings
+if test "x$host_cpu" =3D xx86_64; then
+&nbsp; CC=3D"$CC -m32"
+&nbsp; LD=3D"ld -melf_i386"
+fi
+
&nbsp;AC_SUBST(host_cpu)
&nbsp;AC_SUBST(host_vendor)
&nbsp;
@@ -62,8 +73,8 @@
&nbsp;&nbsp;&nbsp;&nbsp; tmp_CFLAGS=3D"$tmp_CFLAGS -O2 -fno-strength-reduce=
 -fno-unroll-loops"
&nbsp;&nbsp; fi
&nbsp;
-&nbsp; # Force no alignment to save space on i386.
-&nbsp; if test "x$host_cpu" =3D xi386; then
+&nbsp; # Force no alignment to save space on i386/x86_64.
+&nbsp; if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then
&nbsp;&nbsp;&nbsp;&nbsp; AC_CACHE_CHECK([whether -falign-loops works], [fal=
ign_loop_flag], [
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CFLAGS=3D"-falign-loops=3D1"
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; AC_TRY_COMPILE(, , [falign_loop_flag=
=3Dyes], [falign_loop_flag=3Dno])
@@ -82,13 +93,13 @@
&nbsp;
&nbsp;# Defined in aclocal.m4.
&nbsp;grub_ASM_USCORE
-if test "x$host_cpu" =3D xi386; then
+if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then
&nbsp;&nbsp; grub_CHECK_START_SYMBOL
&nbsp;&nbsp; grub_CHECK_BSS_START_SYMBOL
&nbsp;&nbsp; grub_CHECK_END_SYMBOL
&nbsp;fi
&nbsp;
-if test "x$host_cpu" =3D xi386; then
+if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then
&nbsp;&nbsp; grub_I386_ASM_PREFIX_REQUIREMENT
&nbsp;&nbsp; grub_I386_ASM_ADDR32
&nbsp;&nbsp; grub_I386_ASM_ABSOLUTE_WITHOUT_ASTERISK
@@ -113,7 +124,7 @@
&nbsp;&nbsp; AC_CHECK_PROGS(BUILD_CC, [gcc egcs cc],
&nbsp;&nbsp;&nbsp; [AC_MSG_ERROR([none of gcc, egcs and cc is found. set BU=
ILD_CC manually.])])
&nbsp;else
-&nbsp; BUILD_CC=3D"$CC"
+&nbsp; BUILD_CC=3D"$CC_ARCH"
&nbsp;&nbsp; AC_SUBST(BUILD_CC)
&nbsp;fi
&nbsp;
@@ -130,8 +141,8 @@
&nbsp;AC_CHECK_SIZEOF(void *)
&nbsp;AC_CHECK_SIZEOF(long)
&nbsp;
-# Check LZO when compiling for the i386.
-if test "x$host_cpu" =3D xi386; then
+# Check LZO when compiling for the i386/x86_64.
+if test "x$host_cpu" =3D xi386 -o "x$host_cpu" =3D xx86_64; then
&nbsp;&nbsp; AC_CHECK_LIB(lzo, __lzo_init2, ,
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; AC_MSG_ERROR([LZO library =
version 1.02 or later is required]))
&nbsp;&nbsp; AC_CHECK_FUNC(lzo1x_999_compress, ,=20
@@ -150,6 +161,13 @@
&nbsp;CFLAGS=3D"$tmp_CFLAGS"
&nbsp;CPPFLAGS=3D"$tmp_CPPFLAGS"
&nbsp;
+# Create links for x86_64
+if test "x$host_cpu" =3D xx86_64; then
+&nbsp; AC_CONFIG_LINKS([include/grub/x86_64:include/grub/i386])
+&nbsp; AC_CONFIG_LINKS([conf/x86_64-$host_vendor.mk:conf/i386-$host_vendor=
.mk
+&nbsp; &nbsp;conf/x86_64-$host_vendor.rmk:conf/i386-$host_vendor.rmk])
+fi
+
&nbsp;# Output files.
&nbsp;AC_CONFIG_LINKS([include/grub/cpu:include/grub/$host_cpu
&nbsp;&nbsp;include/grub/machine:include/grub/$host_cpu/$host_vendor]) &nbs=
p;</P><BR>

--=20
<p>___________________________________________________________<br>Sign-up f=
or Ads Free at Mail.com<br>
<a href=3D"http://mail01.mail.com/scripts/payment/adtracking.cgi?bannercode=
=3Dadsfreejump01" target=3D"_blank">http://www.mail.com/?sr=3Dsignup</a></p>

--_----------=_1123540068315351--



