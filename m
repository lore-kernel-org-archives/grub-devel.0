Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddJCN-0003DP-EK
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 12:42:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59813)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddJCI-0003AQ-VP
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:42:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddJCG-0004fy-55
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:42:06 -0400
Received: from mail-yw0-x243.google.com ([2607:f8b0:4002:c05::243]:38278)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ddJCF-0004f2-Te
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:42:04 -0400
Received: by mail-yw0-x243.google.com with SMTP id p68so1141742ywg.5
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 09:42:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=aRr8CRw97RSAGt7YSy6CPcTAXzj6qFPNS+kXCWaGpRE=;
	b=GlzH8hQJ16j4G0SmvBmUpyJ1Rot07xlO/Rr1YDndT+KsIFtOMKOdCA02G4Gc8kkrkt
	8R/SrFqKqM3klC/v2W74eOT+zNwdWbNxsVK7ann3eH3b39UfdJzK5mQPPkt5Gj5UmXmH
	blrxYvbkB57mI9RUkgL0NzumPvOzCCiAsDTjJYAUTYUSqSKOcWRtmT5FlHTXyoGojBYB
	EtZqthEKCWWmaqgbkFbkSjmk+6Ug9j/sBkp1ISNL/nUKw2WadqOZv9VYl+qhFQN7GcVa
	KH439rlP5hAQxOXIGqhABVO9ReJaP9tjccG4taq0MYWzP2Kpvaxls0UBO/wZmuGft8WC
	Wykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=aRr8CRw97RSAGt7YSy6CPcTAXzj6qFPNS+kXCWaGpRE=;
	b=VdvNRf0W7TDWVMBzKCZSk9lmmBa9cfFGjIP2ZKS4IisvT6M2T+66j6GSO4YQySPX9y
	QmLSnsAF/9qmUtZ6c7yyXx6//cl7WJakLF7jQsNflqHEUY9U1hc4X9kUfgeYDSopXew5
	eEmcYUlHdKGUwG9+W2PPkeHJekLio30RUbmfENmXobHNdPAEfcjv/AhpMe9755/w5K1L
	jjIQMsXJRuOGKa52O4NpYXbcSlL8RjdglZiznRgs5i8HIofXJr0hTd6y2LWEyooxX1s+
	Eaj7hrWdwzk42YQzO/nkUYxbMLvtXAk8w6rTe0ASNTzR3tjqu89tCPakkOs2U/3beZMy
	Rd0A==
X-Gm-Message-State: AIVw112KqFpmZVFdngvjGi8zOa665Q1A+V+NPs7KS5YA9NC2KSbhf3jr
	7XjPb4m/7f9OcRjrDjZeLN2j8ueCdFn8
X-Received: by 10.13.202.215 with SMTP id m206mr1610876ywd.283.1501778522614; 
	Thu, 03 Aug 2017 09:42:02 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-9-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-9-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 03 Aug 2017 16:41:52 +0000
Message-ID: <CAEaD8JNT_YxpVrDPNF-tAGVaMh4=6o2QKnTcMocJoHc1mOUP-w@mail.gmail.com>
Subject: Re: [PATCH v2 08/14] arm64 linux loader: improve type portability
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="001a114824d45f366a0555dc0f2f"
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
X-List-Received-Date: Thu, 03 Aug 2017 16:42:08 -0000

--001a114824d45f366a0555dc0f2f
Content-Type: text/plain; charset="UTF-8"

LGTM

On Thu, Aug 3, 2017, 12:10 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> In preparation for turning this into a common loader for 32-bit and 64-bit
> platforms, ensure the code will compile cleanly for either.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/loader/arm64/linux.c | 15 ++++++---------
>  grub-core/loader/efi/fdt.c     |  8 ++++----
>  2 files changed, 10 insertions(+), 13 deletions(-)
>
> diff --git a/grub-core/loader/arm64/linux.c
> b/grub-core/loader/arm64/linux.c
> index 57ee43fac..c60469e53 100644
> --- a/grub-core/loader/arm64/linux.c
> +++ b/grub-core/loader/arm64/linux.c
> @@ -58,8 +58,6 @@ grub_arm64_uefi_check_image (struct
> grub_arm64_linux_kernel_header * lh)
>                        N_("plain image kernel not supported - rebuild with
> CONFIG_(U)EFI_STUB enabled"));
>
>    grub_dprintf ("linux", "UEFI stub kernel:\n");
> -  grub_dprintf ("linux", "text_offset = 0x%012llx\n",
> -               (long long unsigned) lh->text_offset);
>    grub_dprintf ("linux", "PE/COFF header @ %08x\n", lh->hdr_offset);
>
>    return GRUB_ERR_NONE;
> @@ -87,8 +85,8 @@ finalize_params_linux (void)
>    /* Set initrd info */
>    if (initrd_start && initrd_end > initrd_start)
>      {
> -      grub_dprintf ("linux", "Initrd @ 0x%012lx-0x%012lx\n",
> -                   initrd_start, initrd_end);
> +      grub_dprintf ("linux", "Initrd @ %p-%p\n",
> +                   (void *) initrd_start, (void *) initrd_end);
>
>        retval = grub_fdt_set_prop64 (fdt, node, "linux,initrd-start",
>                                     initrd_start);
> @@ -163,7 +161,7 @@ grub_arm64_uefi_boot_image (grub_addr_t addr,
> grub_size_t size, char *args)
>
>    /* When successful, not reached */
>    b->unload_image (image_handle);
> -  grub_efi_free_pages ((grub_efi_physical_address_t)
> loaded_image->load_options,
> +  grub_efi_free_pages ((grub_addr_t) loaded_image->load_options,
>                        GRUB_EFI_BYTES_TO_PAGES
> (loaded_image->load_options_size));
>
>    return grub_errno;
> @@ -190,7 +188,7 @@ grub_linux_unload (void)
>    initrd_start = initrd_end = 0;
>    grub_free (linux_args);
>    if (kernel_addr)
> -    grub_efi_free_pages ((grub_efi_physical_address_t) kernel_addr,
> +    grub_efi_free_pages ((grub_addr_t) kernel_addr,
>                          GRUB_EFI_BYTES_TO_PAGES (kernel_size));
>    grub_fdt_unload ();
>    return GRUB_ERR_NONE;
> @@ -242,8 +240,7 @@ grub_cmd_initrd (grub_command_t cmd __attribute__
> ((unused)),
>   fail:
>    grub_initrd_close (&initrd_ctx);
>    if (initrd_mem && !initrd_start)
> -    grub_efi_free_pages ((grub_efi_physical_address_t) initrd_mem,
> -                        initrd_pages);
> +    grub_efi_free_pages ((grub_addr_t) initrd_mem, initrd_pages);
>
>    return grub_errno;
>  }
> @@ -330,7 +327,7 @@ fail:
>      grub_free (linux_args);
>
>    if (kernel_addr && !loaded)
> -    grub_efi_free_pages ((grub_efi_physical_address_t) kernel_addr,
> +    grub_efi_free_pages ((grub_addr_t) kernel_addr,
>                          GRUB_EFI_BYTES_TO_PAGES (kernel_size));
>
>    return grub_errno;
> diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
> index 9715afee0..08bdb3d51 100644
> --- a/grub-core/loader/efi/fdt.c
> +++ b/grub-core/loader/efi/fdt.c
> @@ -33,12 +33,12 @@ void *
>  grub_fdt_load (grub_size_t additional_size)
>  {
>    void *raw_fdt;
> -  grub_size_t size;
> +  unsigned int size;
>
>    if (fdt)
>      {
>        size = GRUB_EFI_BYTES_TO_PAGES (grub_fdt_get_totalsize (fdt));
> -      grub_efi_free_pages ((grub_efi_physical_address_t) fdt, size);
> +      grub_efi_free_pages ((grub_addr_t) fdt, size);
>      }
>
>    if (loaded_fdt)
> @@ -50,7 +50,7 @@ grub_fdt_load (grub_size_t additional_size)
>      raw_fdt ? grub_fdt_get_totalsize (raw_fdt) : GRUB_FDT_EMPTY_TREE_SZ;
>    size += additional_size;
>
> -  grub_dprintf ("linux", "allocating %ld bytes for fdt\n", size);
> +  grub_dprintf ("linux", "allocating %d bytes for fdt\n", size);
>    fdt = grub_efi_allocate_pages (0, GRUB_EFI_BYTES_TO_PAGES (size));
>    if (!fdt)
>      return NULL;
> @@ -89,7 +89,7 @@ grub_fdt_unload (void) {
>    if (!fdt) {
>      return;
>    }
> -  grub_efi_free_pages ((grub_efi_physical_address_t) fdt,
> +  grub_efi_free_pages ((grub_addr_t) fdt,
>                        GRUB_EFI_BYTES_TO_PAGES (grub_fdt_get_totalsize
> (fdt)));
>    fdt = NULL;
>  }
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114824d45f366a0555dc0f2f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Aug 3, 2017=
, 12:10 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.=
lindholm@linaro.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=
In preparation for turning this into a common loader for 32-bit and 64-bit<=
br>
platforms, ensure the code will compile cleanly for either.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/arm64/linux.c | 15 ++++++---------<br>
=C2=A0grub-core/loader/efi/fdt.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 8 ++++----<br>
=C2=A02 files changed, 10 insertions(+), 13 deletions(-)<br>
<br>
diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.=
c<br>
index 57ee43fac..c60469e53 100644<br>
--- a/grub-core/loader/arm64/linux.c<br>
+++ b/grub-core/loader/arm64/linux.c<br>
@@ -58,8 +58,6 @@ grub_arm64_uefi_check_image (struct grub_arm64_linux_kern=
el_header * lh)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0N_(&quot;plain image kernel not supported - rebuild with CONFIG_(=
U)EFI_STUB enabled&quot;));<br>
<br>
=C2=A0 =C2=A0grub_dprintf (&quot;linux&quot;, &quot;UEFI stub kernel:\n&quo=
t;);<br>
-=C2=A0 grub_dprintf (&quot;linux&quot;, &quot;text_offset =3D 0x%012llx\n&=
quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(long long unsigned=
) lh-&gt;text_offset);<br>
=C2=A0 =C2=A0grub_dprintf (&quot;linux&quot;, &quot;PE/COFF header @ %08x\n=
&quot;, lh-&gt;hdr_offset);<br>
<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
@@ -87,8 +85,8 @@ finalize_params_linux (void)<br>
=C2=A0 =C2=A0/* Set initrd info */<br>
=C2=A0 =C2=A0if (initrd_start &amp;&amp; initrd_end &gt; initrd_start)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;linux&quot;, &quot;Initrd @ 0x%01=
2lx-0x%012lx\n&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0initr=
d_start, initrd_end);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;linux&quot;, &quot;Initrd @ %p-%p=
\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(void=
 *) initrd_start, (void *) initrd_end);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0retval =3D grub_fdt_set_prop64 (fdt, node, &quot=
;linux,initrd-start&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 initrd_start);<br>
@@ -163,7 +161,7 @@ grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size=
_t size, char *args)<br>
<br>
=C2=A0 =C2=A0/* When successful, not reached */<br>
=C2=A0 =C2=A0b-&gt;unload_image (image_handle);<br>
-=C2=A0 grub_efi_free_pages ((grub_efi_physical_address_t) loaded_image-&gt=
;load_options,<br>
+=C2=A0 grub_efi_free_pages ((grub_addr_t) loaded_image-&gt;load_options,<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0GRUB_EFI_BYTES_TO_PAGES (loaded_image-&gt;load_options_size));<br=
>
<br>
=C2=A0 =C2=A0return grub_errno;<br>
@@ -190,7 +188,7 @@ grub_linux_unload (void)<br>
=C2=A0 =C2=A0initrd_start =3D initrd_end =3D 0;<br>
=C2=A0 =C2=A0grub_free (linux_args);<br>
=C2=A0 =C2=A0if (kernel_addr)<br>
-=C2=A0 =C2=A0 grub_efi_free_pages ((grub_efi_physical_address_t) kernel_ad=
dr,<br>
+=C2=A0 =C2=A0 grub_efi_free_pages ((grub_addr_t) kernel_addr,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0GRUB_EFI_BYTES_TO_PAGES (kernel_size));<br>
=C2=A0 =C2=A0grub_fdt_unload ();<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
@@ -242,8 +240,7 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((unu=
sed)),<br>
=C2=A0 fail:<br>
=C2=A0 =C2=A0grub_initrd_close (&amp;initrd_ctx);<br>
=C2=A0 =C2=A0if (initrd_mem &amp;&amp; !initrd_start)<br>
-=C2=A0 =C2=A0 grub_efi_free_pages ((grub_efi_physical_address_t) initrd_me=
m,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 initrd_pages);<br>
+=C2=A0 =C2=A0 grub_efi_free_pages ((grub_addr_t) initrd_mem, initrd_pages)=
;<br>
<br>
=C2=A0 =C2=A0return grub_errno;<br>
=C2=A0}<br>
@@ -330,7 +327,7 @@ fail:<br>
=C2=A0 =C2=A0 =C2=A0grub_free (linux_args);<br>
<br>
=C2=A0 =C2=A0if (kernel_addr &amp;&amp; !loaded)<br>
-=C2=A0 =C2=A0 grub_efi_free_pages ((grub_efi_physical_address_t) kernel_ad=
dr,<br>
+=C2=A0 =C2=A0 grub_efi_free_pages ((grub_addr_t) kernel_addr,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0GRUB_EFI_BYTES_TO_PAGES (kernel_size));<br>
<br>
=C2=A0 =C2=A0return grub_errno;<br>
diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c<br>
index 9715afee0..08bdb3d51 100644<br>
--- a/grub-core/loader/efi/fdt.c<br>
+++ b/grub-core/loader/efi/fdt.c<br>
@@ -33,12 +33,12 @@ void *<br>
=C2=A0grub_fdt_load (grub_size_t additional_size)<br>
=C2=A0{<br>
=C2=A0 =C2=A0void *raw_fdt;<br>
-=C2=A0 grub_size_t size;<br>
+=C2=A0 unsigned int size;<br>
<br>
=C2=A0 =C2=A0if (fdt)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0size =3D GRUB_EFI_BYTES_TO_PAGES (grub_fdt_get_t=
otalsize (fdt));<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_free_pages ((grub_efi_physical_address_t) fd=
t, size);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_efi_free_pages ((grub_addr_t) fdt, size);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0if (loaded_fdt)<br>
@@ -50,7 +50,7 @@ grub_fdt_load (grub_size_t additional_size)<br>
=C2=A0 =C2=A0 =C2=A0raw_fdt ? grub_fdt_get_totalsize (raw_fdt) : GRUB_FDT_E=
MPTY_TREE_SZ;<br>
=C2=A0 =C2=A0size +=3D additional_size;<br>
<br>
-=C2=A0 grub_dprintf (&quot;linux&quot;, &quot;allocating %ld bytes for fdt=
\n&quot;, size);<br>
+=C2=A0 grub_dprintf (&quot;linux&quot;, &quot;allocating %d bytes for fdt\=
n&quot;, size);<br>
=C2=A0 =C2=A0fdt =3D grub_efi_allocate_pages (0, GRUB_EFI_BYTES_TO_PAGES (s=
ize));<br>
=C2=A0 =C2=A0if (!fdt)<br>
=C2=A0 =C2=A0 =C2=A0return NULL;<br>
@@ -89,7 +89,7 @@ grub_fdt_unload (void) {<br>
=C2=A0 =C2=A0if (!fdt) {<br>
=C2=A0 =C2=A0 =C2=A0return;<br>
=C2=A0 =C2=A0}<br>
-=C2=A0 grub_efi_free_pages ((grub_efi_physical_address_t) fdt,<br>
+=C2=A0 grub_efi_free_pages ((grub_addr_t) fdt,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0GRUB_EFI_BYTES_TO_PAGES (grub_fdt_get_totalsize (fdt)));<br>
=C2=A0 =C2=A0fdt =3D NULL;<br>
=C2=A0}<br>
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

--001a114824d45f366a0555dc0f2f--

