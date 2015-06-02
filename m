Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YzlFz-000097-HX
	for mharc-grub-devel@gnu.org; Tue, 02 Jun 2015 08:25:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58525)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YzlFv-0008UG-02
	for grub-devel@gnu.org; Tue, 02 Jun 2015 08:25:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YzlFs-000428-PM
	for grub-devel@gnu.org; Tue, 02 Jun 2015 08:25:18 -0400
Received: from mail-wg0-x231.google.com ([2a00:1450:400c:c00::231]:33587)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YzlFs-00041f-E2
	for grub-devel@gnu.org; Tue, 02 Jun 2015 08:25:16 -0400
Received: by wgez8 with SMTP id z8so138487325wge.0
	for <grub-devel@gnu.org>; Tue, 02 Jun 2015 05:25:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=iL5xEhP3/B6BnBrhGZqyp0LzWxVOmRrnqiplCVI+zMk=;
	b=GGQTPak02fqHtEKMmkY4+ITgkOH1DX4jeXB1F6zbBefO/A5Epvq+9mIMc7MSlyxyM8
	MS2DLsS/5zF5MVU8/klpDlKWm90Ks83FUaikpsSkIpejUui6SFmYRhSJmmM0F1Jcd18v
	o/hc1QfnkEhv7y1g104ANRKjK9IcQsq6lj5pT4LR36p1wXGmS1AnZaHmiLb7tHXrtw8A
	Vqu54k8mWJDyzazc1KOI8nCt/xFl63rXh553IUX5iwzy8hHUwrQbLw9p3yU8Yq5vegTv
	juOo4mHBn18hLdRLYRc0EC9UZANImvEgncNl9uJqiP+KU2J76JVjji5HL1233I4xmhIV
	HG9Q==
MIME-Version: 1.0
X-Received: by 10.194.78.14 with SMTP id x14mr49259334wjw.48.1433247915738;
	Tue, 02 Jun 2015 05:25:15 -0700 (PDT)
Received: by 10.27.85.79 with HTTP; Tue, 2 Jun 2015 05:25:15 -0700 (PDT)
Received: by 10.27.85.79 with HTTP; Tue, 2 Jun 2015 05:25:15 -0700 (PDT)
In-Reply-To: <20150602120917.GI8790@bivouac.eciton.net>
References: <20150602120917.GI8790@bivouac.eciton.net>
Date: Tue, 2 Jun 2015 14:25:15 +0200
Message-ID: <CAEaD8JMUuHKmrrL=24F4_430=X2cYxYAYnzBz35FZraYjisHjQ@mail.gmail.com>
Subject: Re: arm64 softfloat
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfd05b4e48b71051788083e
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::231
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
X-List-Received-Date: Tue, 02 Jun 2015 12:25:20 -0000

--047d7bfd05b4e48b71051788083e
Content-Type: text/plain; charset=UTF-8

Please give more details as to where we have floats. We shouldn't have any
On Jun 2, 2015 14:09, "Leif Lindholm" <leif.lindholm@linaro.org> wrote:

> Hi,
>
> As I mentioned yeaterday, I ran into some toolchain issues yesterday.
> When attempting my first build on Fedora 22, which uses GCC5.1, the
> build fails. First with an internal compiler error, and with a
> workaround for that, it simply refuses to go past.
>
> Basically, AArch64 (arm64) does not define a soft-float ABI. Recent
> versions of GCC now (presumably correctly) bails out when encountering
> floating-point if +nofp has been specified in -march flags. Also, the
> UEFI specification mandates that for aarch64 the cpu is configured
> such that floating-point exceptions are not generated - so it should
> be safe to generate floating-point instructions.
>
> So would it be possible to do something like the below?:
>
> From a1821c9222bab447b2d3faccf69e518c65e0f638 Mon Sep 17 00:00:00 2001
> From: Leif Lindholm <leif.lindholm@linaro.org>
> Date: Mon, 1 Jun 2015 23:58:44 +0100
> Subject: [PATCH] arm64: do not force-enable soft-float
>
> AArch64 (arm64) does not define a soft-float ABI. GCC5.1 now (presumably
> correctly) bails out when encountering floating-point if +nofp has been
> specified in -march flags. Also, the UEFI specification mandates that
> the cpu is configured such that floating-point exceptions are not
> generated - so it should be safe to generate floating-point instructions.
>
> So drop +nofp and +nosimd from configure.ac for arm64.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  configure.ac | 15 +++------------
>  1 file changed, 3 insertions(+), 12 deletions(-)
>
> diff --git a/configure.ac b/configure.ac
> index 891c14f..0a6d2e9 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -686,9 +686,8 @@ if test x"$platform" != xemu ; then
>    AC_CACHE_CHECK([for options to get soft-float],
> grub_cv_target_cc_soft_float, [
>      grub_cv_target_cc_soft_float=no
>      if test "x$target_cpu" = xarm64; then
> -       CFLAGS="$TARGET_CFLAGS -march=armv8-a+nofp+nosimd -Werror"
> -       AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> -
> [grub_cv_target_cc_soft_float="-march=armv8-a+nofp+nosimd"], [])
> +       CFLAGS="$TARGET_CFLAGS -Werror"
> +       grub_cv_target_cc_soft_float=""
>      fi
>      if test "x$target_cpu" = xia64; then
>         CFLAGS="$TARGET_CFLAGS -mno-inline-float-divide -mno-inline-sqrt
> -Werror"
> @@ -720,15 +719,7 @@ if test x"$platform" != xemu ; then
>        TARGET_CFLAGS="$TARGET_CFLAGS $grub_cv_target_cc_soft_float"
>        ;;
>    esac
> -  case x"$grub_cv_target_cc_soft_float" in
> -    x"-march=armv8-a+nofp+nosimd")
> -      # +nosimd disables also the cache opcodes that we need in asm.
> -      TARGET_CCASFLAGS="$TARGET_CCASFLAGS -march=armv8-a+nofp"
> -      ;;
> -    *)
> -      TARGET_CCASFLAGS="$TARGET_CCASFLAGS $grub_cv_target_cc_soft_float"
> -      ;;
> -  esac
> +  TARGET_CCASFLAGS="$TARGET_CCASFLAGS $grub_cv_target_cc_soft_float"
>
>  fi
>
> --
> 2.1.4
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bfd05b4e48b71051788083e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Please give more details as to where we have floats. We shou=
ldn&#39;t have any</p>
<div class=3D"gmail_quote">On Jun 2, 2015 14:09, &quot;Leif Lindholm&quot; =
&lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a=
>&gt; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
As I mentioned yeaterday, I ran into some toolchain issues yesterday.<br>
When attempting my first build on Fedora 22, which uses GCC5.1, the<br>
build fails. First with an internal compiler error, and with a<br>
workaround for that, it simply refuses to go past.<br>
<br>
Basically, AArch64 (arm64) does not define a soft-float ABI. Recent<br>
versions of GCC now (presumably correctly) bails out when encountering<br>
floating-point if +nofp has been specified in -march flags. Also, the<br>
UEFI specification mandates that for aarch64 the cpu is configured<br>
such that floating-point exceptions are not generated - so it should<br>
be safe to generate floating-point instructions.<br>
<br>
So would it be possible to do something like the below?:<br>
<br>
From a1821c9222bab447b2d3faccf69e518c65e0f638 Mon Sep 17 00:00:00 2001<br>
From: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.li=
ndholm@linaro.org</a>&gt;<br>
Date: Mon, 1 Jun 2015 23:58:44 +0100<br>
Subject: [PATCH] arm64: do not force-enable soft-float<br>
<br>
AArch64 (arm64) does not define a soft-float ABI. GCC5.1 now (presumably<br=
>
correctly) bails out when encountering floating-point if +nofp has been<br>
specified in -march flags. Also, the UEFI specification mandates that<br>
the cpu is configured such that floating-point exceptions are not<br>
generated - so it should be safe to generate floating-point instructions.<b=
r>
<br>
So drop +nofp and +nosimd from <a href=3D"http://configure.ac" target=3D"_b=
lank">configure.ac</a> for arm64.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0<a href=3D"http://configure.ac" target=3D"_blank">configure.ac</a> | =
15 +++------------<br>
=C2=A01 file changed, 3 insertions(+), 12 deletions(-)<br>
<br>
diff --git a/<a href=3D"http://configure.ac" target=3D"_blank">configure.ac=
</a> b/<a href=3D"http://configure.ac" target=3D"_blank">configure.ac</a><b=
r>
index 891c14f..0a6d2e9 100644<br>
--- a/<a href=3D"http://configure.ac" target=3D"_blank">configure.ac</a><br=
>
+++ b/<a href=3D"http://configure.ac" target=3D"_blank">configure.ac</a><br=
>
@@ -686,9 +686,8 @@ if test x&quot;$platform&quot; !=3D xemu ; then<br>
=C2=A0 =C2=A0AC_CACHE_CHECK([for options to get soft-float], grub_cv_target=
_cc_soft_float, [<br>
=C2=A0 =C2=A0 =C2=A0grub_cv_target_cc_soft_float=3Dno<br>
=C2=A0 =C2=A0 =C2=A0if test &quot;x$target_cpu&quot; =3D xarm64; then<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0CFLAGS=3D&quot;$TARGET_CFLAGS -march=3Darmv8-a+=
nofp+nosimd -Werror&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])]=
,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 [grub_cv_target_cc_soft_float=3D&quot;-march=3Darmv8-a+nofp+nosi=
md&quot;], [])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0CFLAGS=3D&quot;$TARGET_CFLAGS -Werror&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_cv_target_cc_soft_float=3D&quot;&quot;<br>
=C2=A0 =C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0 =C2=A0if test &quot;x$target_cpu&quot; =3D xia64; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 CFLAGS=3D&quot;$TARGET_CFLAGS -mno-inline-float=
-divide -mno-inline-sqrt -Werror&quot;<br>
@@ -720,15 +719,7 @@ if test x&quot;$platform&quot; !=3D xemu ; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS $grub_cv_ta=
rget_cc_soft_float&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0;;<br>
=C2=A0 =C2=A0esac<br>
-=C2=A0 case x&quot;$grub_cv_target_cc_soft_float&quot; in<br>
-=C2=A0 =C2=A0 x&quot;-march=3Darmv8-a+nofp+nosimd&quot;)<br>
-=C2=A0 =C2=A0 =C2=A0 # +nosimd disables also the cache opcodes that we nee=
d in asm.<br>
-=C2=A0 =C2=A0 =C2=A0 TARGET_CCASFLAGS=3D&quot;$TARGET_CCASFLAGS -march=3Da=
rmv8-a+nofp&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 ;;<br>
-=C2=A0 =C2=A0 *)<br>
-=C2=A0 =C2=A0 =C2=A0 TARGET_CCASFLAGS=3D&quot;$TARGET_CCASFLAGS $grub_cv_t=
arget_cc_soft_float&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 ;;<br>
-=C2=A0 esac<br>
+=C2=A0 TARGET_CCASFLAGS=3D&quot;$TARGET_CCASFLAGS $grub_cv_target_cc_soft_=
float&quot;<br>
<br>
=C2=A0fi<br>
<br>
--<br>
2.1.4<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bfd05b4e48b71051788083e--

