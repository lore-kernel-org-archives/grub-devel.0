Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deii4-0006N2-Gk
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:08:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59656)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deii2-0006Lp-5N
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:08:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deii0-0007Mp-J2
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:08:42 -0400
Received: from mail-yw0-x244.google.com ([2607:f8b0:4002:c05::244]:34181)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1deii0-0007Mf-Ce
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:08:40 -0400
Received: by mail-yw0-x244.google.com with SMTP id t139so352038ywg.1
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:08:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=7mSLjBJk3SGXaV2Xf7klAo6XSYSD2Kq2UFGOiVqhuTA=;
	b=G1AsgeehDqJZxOVDEOy97wHwlDPBktJRtyXutKb3vf486D3bb/NDfMQoiloX2BiVaE
	f41n3C9QI/UGmxhoqwxd7q2O18sUUoMBEwK9QVZAf0sz0LI9evhIl7HeKGgb+A9ja8H/
	yHmasKNT6X5ERN8ZVdWmNZM4e1yRLGVRSvU8NRld/uY42rZTA4X4NxzavhZzkeUGc+CW
	DndRUtnFnpeQKhkZ00KrzeGyAjsuAvDVi8eCVeRvM/vf8ykChP3EQOMotDgEcAGxeKLm
	0wxB8PBUVfdVTAlBvCuBGC6ErwH8M8yVtakB+ZKjGd9n7eZqM89tWHwYF3IwTXLL6NRF
	6Mgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=7mSLjBJk3SGXaV2Xf7klAo6XSYSD2Kq2UFGOiVqhuTA=;
	b=V+VyEtVCFFzydGxncfiMAa9jIyhU+WEjr1kHw05FdQsDSZUz2PvAUsa6Y7I4dxHxh1
	R/x8z6+ZeA7Dx5V4NhsSo7eRyLHbsOk5LFubz1ZVlEfPk6BGi6KyMFbn0EewGHLgrcxS
	nojv936xfqreLkcJ48UovNij8GNtuG+lVKEGy+qEGVSYnBPW6Hn47vd/au7wvKUBlA03
	oLpyAezpVlqT/prTAfMxCxjPtmTzEAeEvN7221lLt0/P+PmLgZxSxeQtW4XIMBW9fToN
	sXncMXUo8Z41zoEi2IicVR1xG/ymO9fJqwO0GL/fUvPmAFxGseQV/GHpPE4PvNKCxq69
	+vbQ==
X-Gm-Message-State: AHYfb5gkTNzfgqRd1sUBcAFJ+kqzd4xigHIwABoS4vVBIBEX2Kktbd6+
	pvPkftjJ+mVQGiqAgKXk9Qqv3l6HOx+C
X-Received: by 10.37.221.135 with SMTP id u129mr531196ybg.185.1502114919573;
	Mon, 07 Aug 2017 07:08:39 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-12-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-12-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 14:08:29 +0000
Message-ID: <CAEaD8JNpsvMLGN9K2RpJ41PiaY3aMgJi4KLQbvWvQ30MV1c3AA@mail.gmail.com>
Subject: Re: [PATCH v2 11/14] arm/efi: switch to arm64 linux loader
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="001a114bc9d631830e05562a6216"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::244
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
X-List-Received-Date: Mon, 07 Aug 2017 14:08:43 -0000

--001a114bc9d631830e05562a6216
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le Thu, Aug 3, 2017 =C3=A0 12:10 PM, Leif Lindholm <leif.lindholm@linaro.or=
g> a
=C3=A9crit :

> Switch over to the EFI-stub aware arm64 loader for 32-bit ARM platforms.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/Makefile.core.def | 6 +++---
>  grub-core/kern/efi/mm.c     | 2 +-
>  include/grub/efi/efi.h      | 2 --
>  3 files changed, 4 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index a65c27f7f..87f80d316 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -229,7 +229,6 @@ kernel =3D {
>    ia64_efi =3D kern/ia64/cache.c;
>
>    arm_efi =3D kern/arm/efi/init.c;
> -  arm_efi =3D kern/arm/efi/misc.c;
>    arm_efi =3D kern/efi/fdt.c;
>
>    arm64_efi =3D kern/arm64/efi/init.c;
> @@ -1698,7 +1697,8 @@ module =3D {
>    powerpc_ieee1275 =3D loader/powerpc/ieee1275/linux.c;
>    sparc64_ieee1275 =3D loader/sparc64/ieee1275/linux.c;
>    ia64_efi =3D loader/ia64/efi/linux.c;
> -  arm =3D loader/arm/linux.c;
> +  arm_uboot =3D loader/arm/linux.c;
> +  arm_efi =3D loader/arm64/linux.c;
>
This misses arm-coreboot

>    arm64 =3D loader/arm64/linux.c;
>    common =3D loader/linux.c;
>    common =3D lib/cmdline.c;
> @@ -1707,7 +1707,7 @@ module =3D {
>
>  module =3D {
>    name =3D fdt;
> -  arm64 =3D loader/efi/fdt.c;
> +  efi =3D loader/efi/fdt.c;
>    common =3D lib/fdt.c;
>    enable =3D fdt;
>  };
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 1e62eff8f..c8fffe902 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -572,7 +572,7 @@ grub_efi_mm_init (void)
>                        2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
>  }
>
> -#if defined (__aarch64__)
> +#if defined (__aarch64__) || defined (__arm__)
>  grub_err_t
>  grub_efi_get_ram_base(grub_addr_t *base_addr)
>  {
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index 149969941..ec691bd44 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -89,8 +89,6 @@ extern void (*EXPORT_VAR(grub_efi_net_config))
> (grub_efi_handle_t hnd,
>
>  #if defined(__arm__) || defined(__aarch64__)
>  void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
> -#endif
> -#if defined(__aarch64__)
>  grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
>  #include <grub/cpu/linux.h>
>  grub_err_t grub_efi_linux_check_image(struct grub_linux_kernel_header
> *lh);
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114bc9d631830e05562a6216
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Thu, Aug 3, 2017 =C3=A0=C2=A012:10 PM, Leif Lindholm &lt;<a href=3D"mail=
to:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; a =C3=A9crit=
=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">Switch over to the EFI-stub=
 aware arm64 loader for 32-bit ARM platforms.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/Makefile.core.def | 6 +++---<br>
=C2=A0grub-core/kern/efi/mm.c=C2=A0 =C2=A0 =C2=A0| 2 +-<br>
=C2=A0include/grub/efi/efi.h=C2=A0 =C2=A0 =C2=A0 | 2 --<br>
=C2=A03 files changed, 4 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index a65c27f7f..87f80d316 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -229,7 +229,6 @@ kernel =3D {<br>
=C2=A0 =C2=A0ia64_efi =3D kern/ia64/cache.c;<br>
<br>
=C2=A0 =C2=A0arm_efi =3D kern/arm/efi/init.c;<br>
-=C2=A0 arm_efi =3D kern/arm/efi/misc.c;<br>
=C2=A0 =C2=A0arm_efi =3D kern/efi/fdt.c;<br>
<br>
=C2=A0 =C2=A0arm64_efi =3D kern/arm64/efi/init.c;<br>
@@ -1698,7 +1697,8 @@ module =3D {<br>
=C2=A0 =C2=A0powerpc_ieee1275 =3D loader/powerpc/ieee1275/linux.c;<br>
=C2=A0 =C2=A0sparc64_ieee1275 =3D loader/sparc64/ieee1275/linux.c;<br>
=C2=A0 =C2=A0ia64_efi =3D loader/ia64/efi/linux.c;<br>
-=C2=A0 arm =3D loader/arm/linux.c;<br>
+=C2=A0 arm_uboot =3D loader/arm/linux.c;<br>
+=C2=A0 arm_efi =3D loader/arm64/linux.c;<br></blockquote><div>This misses =
arm-coreboot=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0arm64 =3D loader/arm64/linux.c;<br>
=C2=A0 =C2=A0common =3D loader/linux.c;<br>
=C2=A0 =C2=A0common =3D lib/cmdline.c;<br>
@@ -1707,7 +1707,7 @@ module =3D {<br>
<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D fdt;<br>
-=C2=A0 arm64 =3D loader/efi/fdt.c;<br>
+=C2=A0 efi =3D loader/efi/fdt.c;<br>
=C2=A0 =C2=A0common =3D lib/fdt.c;<br>
=C2=A0 =C2=A0enable =3D fdt;<br>
=C2=A0};<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index 1e62eff8f..c8fffe902 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -572,7 +572,7 @@ grub_efi_mm_init (void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A02 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));<br>
=C2=A0}<br>
<br>
-#if defined (__aarch64__)<br>
+#if defined (__aarch64__) || defined (__arm__)<br>
=C2=A0grub_err_t<br>
=C2=A0grub_efi_get_ram_base(grub_addr_t *base_addr)<br>
=C2=A0{<br>
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h<br>
index 149969941..ec691bd44 100644<br>
--- a/include/grub/efi/efi.h<br>
+++ b/include/grub/efi/efi.h<br>
@@ -89,8 +89,6 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_=
handle_t hnd,<br>
<br>
=C2=A0#if defined(__arm__) || defined(__aarch64__)<br>
=C2=A0void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);<br>
-#endif<br>
-#if defined(__aarch64__)<br>
=C2=A0grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);<br>
=C2=A0#include &lt;grub/cpu/linux.h&gt;<br>
=C2=A0grub_err_t grub_efi_linux_check_image(struct grub_linux_kernel_header=
 *lh);<br>
--<br>
2.11.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a114bc9d631830e05562a6216--

