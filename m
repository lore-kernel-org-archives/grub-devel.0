Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deikD-0007x6-PC
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:10:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60728)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deikA-0007wc-Lx
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:10:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deik8-0000GR-R6
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:10:54 -0400
Received: from mail-yw0-x243.google.com ([2607:f8b0:4002:c05::243]:35025)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1deik8-0000Fw-L1
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:10:52 -0400
Received: by mail-yw0-x243.google.com with SMTP id l82so349556ywc.2
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:10:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=vYmBWs8wLsuSTuIo80ZZ595PGf7rCoFOy1X2gR79BeQ=;
	b=PvFTDP/kQPau777Jb7KRMzTrFNzNwg28QyMqWN5H1H3x5YoGRuiwUxJ4vL/IIpnn4l
	QIoX9uSh+jafOGgjRtZK8HkCODOmkVs18h0qTuYJCSsbRlUw4Swv2xwSSOUnJi4UlDAp
	T/C7ysKvhr1L7BIPl45p0sb6z8w1Sm9BA04aQQD2nkyhKw1S9LEywz/SH6Sy8qLgAzAB
	OZnDjP193lRPdVtjxwQO64Q9G5WHmc5hvqbO2BVUUNCLkM5Kjq7fIf4jI5gwRe8RfOVH
	NqBlHqmiBCPB+SXu8OtVpxbSCCsm8oW+XxCJ/anW7ydTlLdlR88RpJJ1nj9I8XtPxZk/
	3z8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=vYmBWs8wLsuSTuIo80ZZ595PGf7rCoFOy1X2gR79BeQ=;
	b=LxDWsJLtRnrW92p4fVsG1zpNoyaS3CRPs+Ujo/V1ucBOvkCBp+NGTDBs+/ppgCXZUQ
	r+l1f22CszKx4iWrb5cVto2Hep4DqlyyuNDVIgNUT8PGYuRcUoviIXGtn4PXw1dy1wBr
	h76kQ5SLPpUJWdqCCg28J+2JX4jqq6HJ6wRo8HBc4Ovc2/P27k5VAEu/a/XOIVeJps8D
	o7MRkfQQOj5VzwI1w6sfrYa7l7olYVYK09nbjkv8hcejfxgkbklFEeC5/ha0BaJomfGU
	ebfacNCMMqYGVt2ZkCejWMgmDSB6zDYvy6t7vCMIwQDGKLVhPV6HpepXHs9bXgrq7+aQ
	DfQg==
X-Gm-Message-State: AHYfb5jteOlPzYvN3YDihPyRE6wbT0dKkv8+tG9dJHXOYPUkex4Jaunc
	H8xY33WWfT4PUC4BUImz6VZHguJOwBWN
X-Received: by 10.13.236.129 with SMTP id v123mr525733ywe.345.1502115051824;
	Mon, 07 Aug 2017 07:10:51 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-14-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-14-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 14:10:41 +0000
Message-ID: <CAEaD8JOF8jAs5N34NSp6O7pYWtgzByvELV=JPNqHbE3iFU-gZg@mail.gmail.com>
Subject: Re: [PATCH v2 13/14] efi: restrict arm/arm64 linux loader initrd
	placement
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="94eb2c0859c813828f05562a6a2b"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::243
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
X-List-Received-Date: Mon, 07 Aug 2017 14:10:56 -0000

--94eb2c0859c813828f05562a6a2b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM

Le Thu, Aug 3, 2017 =C3=A0 12:15 PM, Leif Lindholm <leif.lindholm@linaro.or=
g> a
=C3=A9crit :

> The 32-bit arm Linux kernel is built as a zImage, which self-decompresses
> down to near start of RAM. In order for an initrd/initramfs to be
> accessible, it needs to be placed within the first ~768MB of RAM.
> The initrd loader built into the kernel EFI stub restricts this down to
> 512MB for simplicity - so enable the same restriction in grub.
>
> For arm64, the requirement is within a 1GB aligned 32GB window also
> covering the (runtime) kernel image. Since the EFI stub loader itself
> will attempt to relocate to near start of RAM, force initrd to be loaded
> completely within the first 32GB of RAM.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/loader/arm64/linux.c | 39
> ++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 38 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/arm64/linux.c
> b/grub-core/loader/arm64/linux.c
> index 8cd44230d..a96019a3b 100644
> --- a/grub-core/loader/arm64/linux.c
> +++ b/grub-core/loader/arm64/linux.c
> @@ -194,6 +194,42 @@ grub_linux_unload (void)
>    return GRUB_ERR_NONE;
>  }
>
> +/*
> + * This function returns a pointer to a legally allocated initrd buffer,
> + * or NULL if unsuccessful
> + */
> +static void *
> +allocate_initrd_mem (int initrd_pages)
> +{
> +  grub_addr_t max_addr;
> +
> +  if (grub_efi_get_ram_base (&max_addr) !=3D GRUB_ERR_NONE)
> +    return NULL;
> +
> +  /*
> +   * As per linux/Documentation/arm/Booting
> +   * ARM initrd needs to be covered by kernel linear mapping,
> +   * so place it in the first 512MB of DRAM.
> +   *
> +   * As per linux/Documentation/arm64/booting.txt
> +   * ARM64 initrd needs to be contained entirely within a 1GB aligned
> window
> +   * of up to 32GB of size that covers the kernel image as well.
> +   * Since the EFI stub loader will attempt to load the kernel near star=
t
> of
> +   * RAM, place the buffer in the first 32GB of RAM.
> +   */
> +#ifdef __arm__
> +#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
> +#else /* __aarch64__ */
> +#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)
> +#endif
> +
> +  max_addr +=3D INITRD_MAX_ADDRESS_OFFSET - 1;
> +
> +  return grub_efi_allocate_pages_real (max_addr, initrd_pages,
> +                                      GRUB_EFI_ALLOCATE_MAX_ADDRESS,
> +                                      GRUB_EFI_LOADER_DATA);
> +}
> +
>  static grub_err_t
>  grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
>                  int argc, char *argv[])
> @@ -222,7 +258,8 @@ grub_cmd_initrd (grub_command_t cmd __attribute__
> ((unused)),
>    grub_dprintf ("linux", "Loading initrd\n");
>
>    initrd_pages =3D (GRUB_EFI_BYTES_TO_PAGES (initrd_size));
> -  initrd_mem =3D grub_efi_allocate_pages (0, initrd_pages);
> +  initrd_mem =3D allocate_initrd_mem (initrd_pages);
> +
>    if (!initrd_mem)
>      {
>        grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c0859c813828f05562a6a2b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr">=
Le=C2=A0Thu, Aug 3, 2017 =C3=A0=C2=A012:15 PM, Leif Lindholm &lt;<a href=3D=
"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; a =C3=A9=
crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">The 32-bit arm Linux ke=
rnel is built as a zImage, which self-decompresses<br>
down to near start of RAM. In order for an initrd/initramfs to be<br>
accessible, it needs to be placed within the first ~768MB of RAM.<br>
The initrd loader built into the kernel EFI stub restricts this down to<br>
512MB for simplicity - so enable the same restriction in grub.<br>
<br>
For arm64, the requirement is within a 1GB aligned 32GB window also<br>
covering the (runtime) kernel image. Since the EFI stub loader itself<br>
will attempt to relocate to near start of RAM, force initrd to be loaded<br=
>
completely within the first 32GB of RAM.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/arm64/linux.c | 39 +++++++++++++++++++++++++++++++++=
+++++-<br>
=C2=A01 file changed, 38 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.=
c<br>
index 8cd44230d..a96019a3b 100644<br>
--- a/grub-core/loader/arm64/linux.c<br>
+++ b/grub-core/loader/arm64/linux.c<br>
@@ -194,6 +194,42 @@ grub_linux_unload (void)<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0}<br>
<br>
+/*<br>
+ * This function returns a pointer to a legally allocated initrd buffer,<b=
r>
+ * or NULL if unsuccessful<br>
+ */<br>
+static void *<br>
+allocate_initrd_mem (int initrd_pages)<br>
+{<br>
+=C2=A0 grub_addr_t max_addr;<br>
+<br>
+=C2=A0 if (grub_efi_get_ram_base (&amp;max_addr) !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 /*<br>
+=C2=A0 =C2=A0* As per linux/Documentation/arm/Booting<br>
+=C2=A0 =C2=A0* ARM initrd needs to be covered by kernel linear mapping,<br=
>
+=C2=A0 =C2=A0* so place it in the first 512MB of DRAM.<br>
+=C2=A0 =C2=A0*<br>
+=C2=A0 =C2=A0* As per linux/Documentation/arm64/booting.txt<br>
+=C2=A0 =C2=A0* ARM64 initrd needs to be contained entirely within a 1GB al=
igned window<br>
+=C2=A0 =C2=A0* of up to 32GB of size that covers the kernel image as well.=
<br>
+=C2=A0 =C2=A0* Since the EFI stub loader will attempt to load the kernel n=
ear start of<br>
+=C2=A0 =C2=A0* RAM, place the buffer in the first 32GB of RAM.<br>
+=C2=A0 =C2=A0*/<br>
+#ifdef __arm__<br>
+#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)<br>
+#else /* __aarch64__ */<br>
+#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)<br>
+#endif<br>
+<br>
+=C2=A0 max_addr +=3D INITRD_MAX_ADDRESS_OFFSET - 1;<br>
+<br>
+=C2=A0 return grub_efi_allocate_pages_real (max_addr, initrd_pages,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI_ALLOCA=
TE_MAX_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI_LOADER=
_DATA);<br>
+}<br>
+<br>
=C2=A0static grub_err_t<br>
=C2=A0grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int argc, cha=
r *argv[])<br>
@@ -222,7 +258,8 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((unu=
sed)),<br>
=C2=A0 =C2=A0grub_dprintf (&quot;linux&quot;, &quot;Loading initrd\n&quot;)=
;<br>
<br>
=C2=A0 =C2=A0initrd_pages =3D (GRUB_EFI_BYTES_TO_PAGES (initrd_size));<br>
-=C2=A0 initrd_mem =3D grub_efi_allocate_pages (0, initrd_pages);<br>
+=C2=A0 initrd_mem =3D allocate_initrd_mem (initrd_pages);<br>
+<br>
=C2=A0 =C2=A0if (!initrd_mem)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&quot;out=
 of memory&quot;));<br>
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
</blockquote></div>

--94eb2c0859c813828f05562a6a2b--

