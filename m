Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dakYZ-00089u-W9
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 11:18:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56779)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dakYX-00089n-Mn
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:18:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dakYW-0007SI-1m
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:18:29 -0400
Received: from mail-yw0-x244.google.com ([2607:f8b0:4002:c05::244]:34253)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dakYV-0007S4-Rh
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:18:27 -0400
Received: by mail-yw0-x244.google.com with SMTP id t139so4476703ywg.1
	for <grub-devel@gnu.org>; Thu, 27 Jul 2017 08:18:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=lDSUkDPX6WDkYJLC1DayynrBCO7II1l0PdRLl5lIGb8=;
	b=NKz5XR1hb1adPXF9Gd9DMshXCbMNucpeXBuDBw1XnorAZOGPGnppO+3h6yyOp8+w7t
	O8vjF9V8pbo/Amr0Hgvl7V6YVub1yGIXCtxoaX9zK8KTgLBjlUlMu2L4Vg9tkbNNUe8y
	GMCfCWDa8Nre8rWcZ8Z79LzKER3GpztHwmrGJoY7iFFJecnsHzZnsT3rtYLZinMPVDJf
	VnSURvZDOSAqLZHEsuZBD/XWBFIOjmDjh7V0PzbYTDFsS0hW+kcLuOnq43hBjEvQlWoA
	IYYwg3c04sLaTSG75boDUSM5SWZJkjl/OS2EKsvcWAPeKqAkyXkpvLSs0sROlLRHqenX
	S18Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=lDSUkDPX6WDkYJLC1DayynrBCO7II1l0PdRLl5lIGb8=;
	b=R09HnD2BcMkPKflG8IN1SaYnCJjLx382Ph+x6JjhQJA5lesTjVg5Mge0OAMFrJ/+yB
	mtNVDICEMqXiCVDxVCmAn5Fv7zloSPcDG2IBA1BdGNQzIbcXt4D3iBbM8I1WLSJOIwZ/
	heBJ7/JR44reMrzoqPK0fUEpnBGs4qOL+xa6OaocI+CzURoJlUvA7+LlP6YWU5ItmJrd
	oeLrnvG/G5eC0Sd5GU8Vz7Mz3M0U8ZUDShS1NGpOmfopn19Gg76AZye22xhlko21vci8
	lxi7oO9c3O5d/QT4Kn/ec6HCirjz/kI5uhoifr+zgQeY5PTq7xUcJSUB2yMQpmfZX2gI
	cBGw==
X-Gm-Message-State: AIVw113Bt93T+0Kb7oJNf61H7FNZKpMG82Xj280DVVUYAaqEd7UK2++s
	+QUkTZbn469ZNwcCqj0Gf2RtsXCCAZ4r
X-Received: by 10.37.177.3 with SMTP id g3mr997410ybj.62.1501168706825; Thu,
	27 Jul 2017 08:18:26 -0700 (PDT)
MIME-Version: 1.0
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-7-leif.lindholm@linaro.org>
	<20170727151604.GH25491@router-fw-old.local.net-space.pl>
In-Reply-To: <20170727151604.GH25491@router-fw-old.local.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Jul 2017 15:18:16 +0000
Message-ID: <CAEaD8JOiuQyeTcmPrwvHsh0UMSCBVSrjUp=NWm+w+KfuKBP2GQ@mail.gmail.com>
Subject: Re: [PATCH 6/7] efi: restrict arm/arm64 linux loader initrd placement
To: The development of GNU GRUB <grub-devel@gnu.org>, leif.lindholm@linaro.org
Cc: agraf@suse.de, ard.biesheuvel@linaro.org, kraxel@redhat.com, 
	lersek@redhat.com
Content-Type: multipart/alternative; boundary="f403045f313684b5b605554e1381"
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
X-List-Received-Date: Thu, 27 Jul 2017 15:18:31 -0000

--f403045f313684b5b605554e1381
Content-Type: text/plain; charset="UTF-8"

On Thu, Jul 27, 2017, 17:16 Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Jun 12, 2017 at 03:53:40PM +0100, Leif Lindholm wrote:
> > The 32-bit arm Linux kernel is built as a zImage, which self-decompresses
> > down to near start of RAM. In order for an initrd/initramfs to be
> > accessible, it needs to be placed within the first ~768MB of RAM.
> > The initrd loader built into the kernel EFI stub restricts this down to
> > 512MB for simplicity - so enable the same restriction in grub.
> >
> > For arm64, the requirement is within a 1GB aligned 32GB window also
> > covering the (runtime) kernel image. Since the EFI stub loader itself
> > will attempt to relocate to near start of RAM, force initrd to be loaded
> > completely within the first 32GB of RAM.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/loader/arm64/linux.c | 39
> ++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 38 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/loader/arm64/linux.c
> b/grub-core/loader/arm64/linux.c
> > index 8cd44230d..7e989c2b9 100644
> > --- a/grub-core/loader/arm64/linux.c
> > +++ b/grub-core/loader/arm64/linux.c
> > @@ -35,6 +35,23 @@
> >
> >  GRUB_MOD_LICENSE ("GPLv3+");
> >
> > +/*
> > + * As per linux/Documentation/arm/Booting
> > + * ARM initrd needs to be covered by kernel linear mapping,
> > + * so place it in the first 512MB of DRAM.
> > + *
> > + * As per linux/Documentation/arm64/booting.txt
> > + * ARM64 initrd needs to be contained entirely within a 1GB aligned
> window
> > + * of up to 32GB of size that covers the kernel image as well.
> > + * Since the EFI stub loader will attempt to load the kernel near start
> of
> > + * RAM, place the buffer in the first 32GB of RAM.
> > + */
> > +#ifdef __arm__
> > +#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
> > +#else /* __aarch64__ */
> > +#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)
> > +#endif
> > +
> >  static grub_dl_t my_mod;
> >  static int loaded;
> >
> > @@ -194,6 +211,25 @@ grub_linux_unload (void)
> >    return GRUB_ERR_NONE;
> >  }
> >
> > +/*
> > + * This function returns a pointer to a legally allocated initrd buffer,
> > + * or NULL if unsuccessful
> > + */
> > +static void *
> > +allocate_initrd_mem (int initrd_pages)
> > +{
> > +  grub_addr_t max_addr;
> > +
> > +  if (grub_efi_get_dram_base (&max_addr) != GRUB_ERR_NONE)
> > +    return NULL;
> > +
> > +  max_addr += INITRD_MAX_ADDRESS_OFFSET - 1;
>
> I do not understand this. Why do not pass simply INITRD_MAX_ADDRESS_OFFSET
> instead of max_addr to grub_efi_allocate_pages_real()?
>
On ARM it's common for RAM to start at address different from 0

>
> > +  return grub_efi_allocate_pages_real (max_addr, initrd_pages,
> > +                                    GRUB_EFI_ALLOCATE_MAX_ADDRESS,
> > +                                    GRUB_EFI_LOADER_DATA);
> > +}
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f403045f313684b5b605554e1381
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Jul 27, 2017, 1=
7:16 Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-spa=
ce.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, Jun 12=
, 2017 at 03:53:40PM +0100, Leif Lindholm wrote:<br>
&gt; The 32-bit arm Linux kernel is built as a zImage, which self-decompres=
ses<br>
&gt; down to near start of RAM. In order for an initrd/initramfs to be<br>
&gt; accessible, it needs to be placed within the first ~768MB of RAM.<br>
&gt; The initrd loader built into the kernel EFI stub restricts this down t=
o<br>
&gt; 512MB for simplicity - so enable the same restriction in grub.<br>
&gt;<br>
&gt; For arm64, the requirement is within a 1GB aligned 32GB window also<br=
>
&gt; covering the (runtime) kernel image. Since the EFI stub loader itself<=
br>
&gt; will attempt to relocate to near start of RAM, force initrd to be load=
ed<br>
&gt; completely within the first 32GB of RAM.<br>
&gt;<br>
&gt; Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linar=
o.org" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/loader/arm64/linux.c | 39 ++++++++++++++++++++++++++++=
++++++++++-<br>
&gt;=C2=A0 1 file changed, 38 insertions(+), 1 deletion(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/l=
inux.c<br>
&gt; index 8cd44230d..7e989c2b9 100644<br>
&gt; --- a/grub-core/loader/arm64/linux.c<br>
&gt; +++ b/grub-core/loader/arm64/linux.c<br>
&gt; @@ -35,6 +35,23 @@<br>
&gt;<br>
&gt;=C2=A0 GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;<br>
&gt; +/*<br>
&gt; + * As per linux/Documentation/arm/Booting<br>
&gt; + * ARM initrd needs to be covered by kernel linear mapping,<br>
&gt; + * so place it in the first 512MB of DRAM.<br>
&gt; + *<br>
&gt; + * As per linux/Documentation/arm64/booting.txt<br>
&gt; + * ARM64 initrd needs to be contained entirely within a 1GB aligned w=
indow<br>
&gt; + * of up to 32GB of size that covers the kernel image as well.<br>
&gt; + * Since the EFI stub loader will attempt to load the kernel near sta=
rt of<br>
&gt; + * RAM, place the buffer in the first 32GB of RAM.<br>
&gt; + */<br>
&gt; +#ifdef __arm__<br>
&gt; +#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)<br>
&gt; +#else /* __aarch64__ */<br>
&gt; +#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)<br>
&gt; +#endif<br>
&gt; +<br>
&gt;=C2=A0 static grub_dl_t my_mod;<br>
&gt;=C2=A0 static int loaded;<br>
&gt;<br>
&gt; @@ -194,6 +211,25 @@ grub_linux_unload (void)<br>
&gt;=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt; +/*<br>
&gt; + * This function returns a pointer to a legally allocated initrd buff=
er,<br>
&gt; + * or NULL if unsuccessful<br>
&gt; + */<br>
&gt; +static void *<br>
&gt; +allocate_initrd_mem (int initrd_pages)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_addr_t max_addr;<br>
&gt; +<br>
&gt; +=C2=A0 if (grub_efi_get_dram_base (&amp;max_addr) !=3D GRUB_ERR_NONE)=
<br>
&gt; +=C2=A0 =C2=A0 return NULL;<br>
&gt; +<br>
&gt; +=C2=A0 max_addr +=3D INITRD_MAX_ADDRESS_OFFSET - 1;<br>
<br>
I do not understand this. Why do not pass simply INITRD_MAX_ADDRESS_OFFSET<=
br>
instead of max_addr to grub_efi_allocate_pages_real()?<br></blockquote></di=
v><div>On ARM it&#39;s common for RAM to start at address different from 0<=
/div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt; +=C2=A0 return grub_efi_allocate_pages_real (max_addr, initrd_pages,<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI_ALLOCATE_=
MAX_ADDRESS,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI_LOADER_DA=
TA);<br>
&gt; +}<br>
<br>
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--f403045f313684b5b605554e1381--

