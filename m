Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z9w8u-0007XA-RA
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2015 10:04:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36200)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z9w8s-0007Wr-LB
	for grub-devel@gnu.org; Tue, 30 Jun 2015 10:04:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z9w8o-0003F5-8v
	for grub-devel@gnu.org; Tue, 30 Jun 2015 10:04:06 -0400
Received: from mail-wg0-x234.google.com ([2a00:1450:400c:c00::234]:35355)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z9w8n-0003E0-Te
	for grub-devel@gnu.org; Tue, 30 Jun 2015 10:04:02 -0400
Received: by wgjx7 with SMTP id x7so10696911wgj.2
	for <grub-devel@gnu.org>; Tue, 30 Jun 2015 07:03:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=S0OZPUar2VSs7eMA0SXH9bsvl0YN6PkorNKyCe6kNUs=;
	b=Ra+H6i9qABQ+tsZo+V1LCVWg6sNeY1Hsbr8V1qqK8Wb6ut5gpq5dTmJGRUCk2kIdsI
	Pl9er3IFMzIBwNcSp8S8OH7PnNCtXU/m3caGtrkx6Vv9yNz5AffQEVJYTCKGGBTPTWUf
	V52+fkfotzYCjUWKzdrfOXyNkeyzx2Hxt+N5RVi9KRDF8INhzJgidLKsQThRkq7oCGoC
	NEY2Dhi/0WXOp6VrFrTgDH96kNoBLx31zohUUyn8UZjXI1MYeM7QeBjQjMlLbdblGEdB
	Uw1Bu2LV2s+tlcsHWH8/CSNJGmaILsaiPwXobVBQRRVPuse7Upi5KsiqMk7fqoeyqpaj
	9u0w==
MIME-Version: 1.0
X-Received: by 10.180.99.132 with SMTP id eq4mr3532769wib.88.1435673039880;
	Tue, 30 Jun 2015 07:03:59 -0700 (PDT)
Received: by 10.27.175.106 with HTTP; Tue, 30 Jun 2015 07:03:59 -0700 (PDT)
Received: by 10.27.175.106 with HTTP; Tue, 30 Jun 2015 07:03:59 -0700 (PDT)
In-Reply-To: <1435669013-3741-2-git-send-email-pfsmorigo@linux.vnet.ibm.com>
References: <1435669013-3741-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<1435669013-3741-2-git-send-email-pfsmorigo@linux.vnet.ibm.com>
Date: Tue, 30 Jun 2015 16:03:59 +0200
Message-ID: <CAEaD8JP0asKdZy82WRmMRX+uLviKGzTPeFUVfD5o8yqJM_eZUQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] Add powerpc little-endian (ppc64le) flags
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec55550988e81bb0519bcad23
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::234
Cc: Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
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
X-List-Received-Date: Tue, 30 Jun 2015 14:04:08 -0000

--bcaec55550988e81bb0519bcad23
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Which compilers support these flags? I'm concerned of breaking old compiler=
s
Le 30 juin 2015 14:57, "Paulo Flabiano Smorigo" <
pfsmorigo@linux.vnet.ibm.com> a =C3=A9crit :

> libgcc dependency was removed *just* for this target because
> the distros that use ppc64el doesn't have 32-bit support on it.
>
> * configure.ac: Add targets for powerpc64el and skip libgcc.
> * Makefile.am: Likewise.
> ---
>  configure.ac | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/configure.ac b/configure.ac
> index fd8a62e..0a79fad 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -116,6 +116,7 @@ if test "x$with_platform" =3D x; then
>      x86_64-*) platform=3Dpc ;;
>      powerpc-*) platform=3Dieee1275 ;;
>      powerpc64-*) platform=3Dieee1275 ;;
> +    powerpc64le-*) platform=3Dieee1275 ;;
>      sparc64-*) platform=3Dieee1275 ;;
>      mipsel-*) platform=3Dloongson ;;
>      mips-*) platform=3Darc ;;
> @@ -138,6 +139,7 @@ case "$target_cpu"-"$platform" in
>    x86_64-none) ;;
>    x86_64-*) target_cpu=3Di386 ;;
>    powerpc64-ieee1275) target_cpu=3Dpowerpc ;;
> +  powerpc64le-ieee1275) target_cpu=3Dpowerpc ;;
>  esac
>
>  # Check if the platform is supported, make final adjustments.
> @@ -601,6 +603,12 @@ if test "x$target_cpu" =3D xi386 && test "x$platform=
"
> !=3D xemu; then
>    TARGET_CFLAGS=3D"$TARGET_CFLAGS -march=3Di386"
>  fi
>
> +if test x$target_cpu =3D xpowerpc; then
> +  TARGET_CFLAGS=3D"$TARGET_CFLAGS -mbig-endian"
> +  TARGET_CCASFLAGS=3D"$TARGET_CCASFLAGS -mbig-endian"
> +  TARGET_LDFLAGS=3D"$TARGET_LDFLAGS -static -mbig-endian"
> +fi
> +
>  if test "x$target_m32" =3D x1; then
>    # Force 32-bit mode.
>    TARGET_CFLAGS=3D"$TARGET_CFLAGS -m32"
> --
> 2.1.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--bcaec55550988e81bb0519bcad23
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Which compilers support these flags? I&#39;m concerned of br=
eaking old compilers</p>
<div class=3D"gmail_quote">Le=C2=A030 juin 2015 14:57, &quot;Paulo Flabiano=
 Smorigo&quot; &lt;<a href=3D"mailto:pfsmorigo@linux.vnet.ibm.com">pfsmorig=
o@linux.vnet.ibm.com</a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">libgcc dependency was removed *just* for this =
target because<br>
the distros that use ppc64el doesn&#39;t have 32-bit support on it.<br>
<br>
* <a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank">conf=
igure.ac</a>: Add targets for powerpc64el and skip libgcc.<br>
* Makefile.am: Likewise.<br>
---<br>
=C2=A0<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank">=
configure.ac</a> | 8 ++++++++<br>
=C2=A01 file changed, 8 insertions(+)<br>
<br>
diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_=
blank">configure.ac</a> b/<a href=3D"http://configure.ac" rel=3D"noreferrer=
" target=3D"_blank">configure.ac</a><br>
index fd8a62e..0a79fad 100644<br>
--- a/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank">=
configure.ac</a><br>
+++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D"_blank">=
configure.ac</a><br>
@@ -116,6 +116,7 @@ if test &quot;x$with_platform&quot; =3D x; then<br>
=C2=A0 =C2=A0 =C2=A0x86_64-*) platform=3Dpc ;;<br>
=C2=A0 =C2=A0 =C2=A0powerpc-*) platform=3Dieee1275 ;;<br>
=C2=A0 =C2=A0 =C2=A0powerpc64-*) platform=3Dieee1275 ;;<br>
+=C2=A0 =C2=A0 powerpc64le-*) platform=3Dieee1275 ;;<br>
=C2=A0 =C2=A0 =C2=A0sparc64-*) platform=3Dieee1275 ;;<br>
=C2=A0 =C2=A0 =C2=A0mipsel-*) platform=3Dloongson ;;<br>
=C2=A0 =C2=A0 =C2=A0mips-*) platform=3Darc ;;<br>
@@ -138,6 +139,7 @@ case &quot;$target_cpu&quot;-&quot;$platform&quot; in<b=
r>
=C2=A0 =C2=A0x86_64-none) ;;<br>
=C2=A0 =C2=A0x86_64-*) target_cpu=3Di386 ;;<br>
=C2=A0 =C2=A0powerpc64-ieee1275) target_cpu=3Dpowerpc ;;<br>
+=C2=A0 powerpc64le-ieee1275) target_cpu=3Dpowerpc ;;<br>
=C2=A0esac<br>
<br>
=C2=A0# Check if the platform is supported, make final adjustments.<br>
@@ -601,6 +603,12 @@ if test &quot;x$target_cpu&quot; =3D xi386 &amp;&amp; =
test &quot;x$platform&quot; !=3D xemu; then<br>
=C2=A0 =C2=A0TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -march=3Di386&quot;<br>
=C2=A0fi<br>
<br>
+if test x$target_cpu =3D xpowerpc; then<br>
+=C2=A0 TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -mbig-endian&quot;<br>
+=C2=A0 TARGET_CCASFLAGS=3D&quot;$TARGET_CCASFLAGS -mbig-endian&quot;<br>
+=C2=A0 TARGET_LDFLAGS=3D&quot;$TARGET_LDFLAGS -static -mbig-endian&quot;<b=
r>
+fi<br>
+<br>
=C2=A0if test &quot;x$target_m32&quot; =3D x1; then<br>
=C2=A0 =C2=A0# Force 32-bit mode.<br>
=C2=A0 =C2=A0TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -m32&quot;<br>
--<br>
2.1.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--bcaec55550988e81bb0519bcad23--

