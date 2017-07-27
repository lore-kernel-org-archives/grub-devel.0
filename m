Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dakuz-0000XD-E7
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 11:41:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49957)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dakuw-0000VU-4a
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:41:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dakuu-0007vq-Qk
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:41:38 -0400
Received: from mail-yw0-x241.google.com ([2607:f8b0:4002:c05::241]:38766)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dakuu-0007vb-KP
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:41:36 -0400
Received: by mail-yw0-x241.google.com with SMTP id p68so6729044ywg.5
	for <grub-devel@gnu.org>; Thu, 27 Jul 2017 08:41:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=lyxmme6/SLnMcCOcArCI8EAoY57F0fKLW3l76B0yeQk=;
	b=Cii5nBb5cMkuzfjgCpZ4DyGsQvj3l2a+gOGdwoDSQ3I20FyFBQkCEXVn0LAv1Kjsai
	YdbpyDm8Clkks1pDea2WeLSBYQ9HXjzVqEYYtj627ARNndwRFlOInNMT2k3b4RX+ciye
	+c+CpE31v71A3G1RKgRqHX/YERR05cmiDnNNhpPrnm/IWfe9cWV7HjAEv89GOffadRAK
	pNZUZXRUEu2DdmwK6z+uG2Pk39+5c6pJGuvSLBuud4a3mtSu/ll8xcc+6/gEnqSKH24B
	H8/S/U0jQdEaCK43N06d2eRehSTMhgWbIaR+dp4Da2/qUDkhxwgU/6ZsdPxRJESdSK+t
	sfVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=lyxmme6/SLnMcCOcArCI8EAoY57F0fKLW3l76B0yeQk=;
	b=ACCOflZpmuZV3zrne0RRT1Rhu4Xxlh/Y11Kqzf5fYry2mTucEqZOUZdqZT8DZT4jlZ
	sdCex6c7nWZRhTn8VV3MCpAmVruFcS6FDknnHPowTbRGczGYFNoQoer+oh1VpyZhEbEb
	QTu6m1C/LIhj88wgvZlW+fFMtG7zO3yyfoluH1amMGWQdb0LQ2aaUp9SapWaEnLUYCFo
	ojfQf9nMyKlp7EWI5LS0VlISyh/UbVLrVlzE+QSIMACE8RpwLZ9qyt8hfnHSGlGi04H/
	i/LOlIGDgsrT3c8XF3Uc5Y3p2qiQl9fnnfXMnFm5ETCfbzEStW+mpeMWbjpybJdBIbHQ
	5OeA==
X-Gm-Message-State: AIVw110SqBJ2gy7roFCaqM34BnJOlkU+Xe0ynt4PdOupUIeQTUvLg9nA
	ye4mGiOlI6m6yenI7kVsqAEwUdJfkg==
X-Received: by 10.37.197.211 with SMTP id v202mr3917037ybe.268.1501170095830; 
	Thu, 27 Jul 2017 08:41:35 -0700 (PDT)
MIME-Version: 1.0
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-7-leif.lindholm@linaro.org>
	<20170727151604.GH25491@router-fw-old.local.net-space.pl>
	<CAEaD8JOiuQyeTcmPrwvHsh0UMSCBVSrjUp=NWm+w+KfuKBP2GQ@mail.gmail.com>
	<20170727154019.GK25491@router-fw-old.local.net-space.pl>
In-Reply-To: <20170727154019.GK25491@router-fw-old.local.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Jul 2017 15:41:25 +0000
Message-ID: <CAEaD8JOF79iuRitCmQ9nMHRPpVf-3ZBuMbwh=kYVzsZObaA2Ng@mail.gmail.com>
Subject: Re: [PATCH 6/7] efi: restrict arm/arm64 linux loader initrd placement
To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Cc: agraf@suse.de, ard.biesheuvel@linaro.org, kraxel@redhat.com, 
	leif.lindholm@linaro.org, lersek@redhat.com
Content-Type: multipart/alternative; boundary="94eb2c1471aa4f451405554e66cb"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::241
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
X-List-Received-Date: Thu, 27 Jul 2017 15:41:39 -0000

--94eb2c1471aa4f451405554e66cb
Content-Type: text/plain; charset="UTF-8"

On Thu, Jul 27, 2017, 17:40 Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, Jul 27, 2017 at 03:18:16PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > On Thu, Jul 27, 2017, 17:16 Daniel Kiper <dkiper@net-space.pl> wrote:
> > > On Mon, Jun 12, 2017 at 03:53:40PM +0100, Leif Lindholm wrote:
> > > > The 32-bit arm Linux kernel is built as a zImage, which
> self-decompresses
> > > > down to near start of RAM. In order for an initrd/initramfs to be
> > > > accessible, it needs to be placed within the first ~768MB of RAM.
> > > > The initrd loader built into the kernel EFI stub restricts this down
> to
> > > > 512MB for simplicity - so enable the same restriction in grub.
> > > >
> > > > For arm64, the requirement is within a 1GB aligned 32GB window also
> > > > covering the (runtime) kernel image. Since the EFI stub loader itself
> > > > will attempt to relocate to near start of RAM, force initrd to be
> loaded
> > > > completely within the first 32GB of RAM.
> > > >
> > > > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > > ---
> > > >  grub-core/loader/arm64/linux.c | 39
> > > ++++++++++++++++++++++++++++++++++++++-
> > > >  1 file changed, 38 insertions(+), 1 deletion(-)
> > > >
> > > > diff --git a/grub-core/loader/arm64/linux.c
> > > b/grub-core/loader/arm64/linux.c
> > > > index 8cd44230d..7e989c2b9 100644
> > > > --- a/grub-core/loader/arm64/linux.c
> > > > +++ b/grub-core/loader/arm64/linux.c
> > > > @@ -35,6 +35,23 @@
> > > >
> > > >  GRUB_MOD_LICENSE ("GPLv3+");
> > > >
> > > > +/*
> > > > + * As per linux/Documentation/arm/Booting
> > > > + * ARM initrd needs to be covered by kernel linear mapping,
> > > > + * so place it in the first 512MB of DRAM.
> > > > + *
> > > > + * As per linux/Documentation/arm64/booting.txt
> > > > + * ARM64 initrd needs to be contained entirely within a 1GB aligned
> > > window
> > > > + * of up to 32GB of size that covers the kernel image as well.
> > > > + * Since the EFI stub loader will attempt to load the kernel near
> start
> > > of
> > > > + * RAM, place the buffer in the first 32GB of RAM.
> > > > + */
> > > > +#ifdef __arm__
> > > > +#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
> > > > +#else /* __aarch64__ */
> > > > +#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)
> > > > +#endif
> > > > +
> > > >  static grub_dl_t my_mod;
> > > >  static int loaded;
> > > >
> > > > @@ -194,6 +211,25 @@ grub_linux_unload (void)
> > > >    return GRUB_ERR_NONE;
> > > >  }
> > > >
> > > > +/*
> > > > + * This function returns a pointer to a legally allocated initrd
> buffer,
> > > > + * or NULL if unsuccessful
> > > > + */
> > > > +static void *
> > > > +allocate_initrd_mem (int initrd_pages)
> > > > +{
> > > > +  grub_addr_t max_addr;
> > > > +
> > > > +  if (grub_efi_get_dram_base (&max_addr) != GRUB_ERR_NONE)
> > > > +    return NULL;
> > > > +
> > > > +  max_addr += INITRD_MAX_ADDRESS_OFFSET - 1;
> > >
> > > I do not understand this. Why do not pass simply
> INITRD_MAX_ADDRESS_OFFSET
> > > instead of max_addr to grub_efi_allocate_pages_real()?
> > >
> > On ARM it's common for RAM to start at address different from 0
>
> OK, but, AIUI we have to load initrd no higher than
> INITRD_MAX_ADDRESS_OFFSET.
> So, we do not care where the region starts. We care where region ends.
> Am I missing something?
>
The limit is relative to the start of RAM.

>
> Daniel
>

--94eb2c1471aa4f451405554e66cb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Jul 27, 2017, 1=
7:40 Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-spa=
ce.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Thu, Jul 27=
, 2017 at 03:18:16PM +0000, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br=
>
&gt; On Thu, Jul 27, 2017, 17:16 Daniel Kiper &lt;<a href=3D"mailto:dkiper@=
net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt; wrote:<br>
&gt; &gt; On Mon, Jun 12, 2017 at 03:53:40PM +0100, Leif Lindholm wrote:<br=
>
&gt; &gt; &gt; The 32-bit arm Linux kernel is built as a zImage, which self=
-decompresses<br>
&gt; &gt; &gt; down to near start of RAM. In order for an initrd/initramfs =
to be<br>
&gt; &gt; &gt; accessible, it needs to be placed within the first ~768MB of=
 RAM.<br>
&gt; &gt; &gt; The initrd loader built into the kernel EFI stub restricts t=
his down to<br>
&gt; &gt; &gt; 512MB for simplicity - so enable the same restriction in gru=
b.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; For arm64, the requirement is within a 1GB aligned 32GB wind=
ow also<br>
&gt; &gt; &gt; covering the (runtime) kernel image. Since the EFI stub load=
er itself<br>
&gt; &gt; &gt; will attempt to relocate to near start of RAM, force initrd =
to be loaded<br>
&gt; &gt; &gt; completely within the first 32GB of RAM.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lind=
holm@linaro.org" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
&gt; &gt; &gt; ---<br>
&gt; &gt; &gt;=C2=A0 grub-core/loader/arm64/linux.c | 39<br>
&gt; &gt; ++++++++++++++++++++++++++++++++++++++-<br>
&gt; &gt; &gt;=C2=A0 1 file changed, 38 insertions(+), 1 deletion(-)<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; diff --git a/grub-core/loader/arm64/linux.c<br>
&gt; &gt; b/grub-core/loader/arm64/linux.c<br>
&gt; &gt; &gt; index 8cd44230d..7e989c2b9 100644<br>
&gt; &gt; &gt; --- a/grub-core/loader/arm64/linux.c<br>
&gt; &gt; &gt; +++ b/grub-core/loader/arm64/linux.c<br>
&gt; &gt; &gt; @@ -35,6 +35,23 @@<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; +/*<br>
&gt; &gt; &gt; + * As per linux/Documentation/arm/Booting<br>
&gt; &gt; &gt; + * ARM initrd needs to be covered by kernel linear mapping,=
<br>
&gt; &gt; &gt; + * so place it in the first 512MB of DRAM.<br>
&gt; &gt; &gt; + *<br>
&gt; &gt; &gt; + * As per linux/Documentation/arm64/booting.txt<br>
&gt; &gt; &gt; + * ARM64 initrd needs to be contained entirely within a 1GB=
 aligned<br>
&gt; &gt; window<br>
&gt; &gt; &gt; + * of up to 32GB of size that covers the kernel image as we=
ll.<br>
&gt; &gt; &gt; + * Since the EFI stub loader will attempt to load the kerne=
l near start<br>
&gt; &gt; of<br>
&gt; &gt; &gt; + * RAM, place the buffer in the first 32GB of RAM.<br>
&gt; &gt; &gt; + */<br>
&gt; &gt; &gt; +#ifdef __arm__<br>
&gt; &gt; &gt; +#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)<br>
&gt; &gt; &gt; +#else /* __aarch64__ */<br>
&gt; &gt; &gt; +#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 10=
24)<br>
&gt; &gt; &gt; +#endif<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt;=C2=A0 static grub_dl_t my_mod;<br>
&gt; &gt; &gt;=C2=A0 static int loaded;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; @@ -194,6 +211,25 @@ grub_linux_unload (void)<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt; &gt; &gt;=C2=A0 }<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; +/*<br>
&gt; &gt; &gt; + * This function returns a pointer to a legally allocated i=
nitrd buffer,<br>
&gt; &gt; &gt; + * or NULL if unsuccessful<br>
&gt; &gt; &gt; + */<br>
&gt; &gt; &gt; +static void *<br>
&gt; &gt; &gt; +allocate_initrd_mem (int initrd_pages)<br>
&gt; &gt; &gt; +{<br>
&gt; &gt; &gt; +=C2=A0 grub_addr_t max_addr;<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +=C2=A0 if (grub_efi_get_dram_base (&amp;max_addr) !=3D GRUB=
_ERR_NONE)<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 return NULL;<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +=C2=A0 max_addr +=3D INITRD_MAX_ADDRESS_OFFSET - 1;<br>
&gt; &gt;<br>
&gt; &gt; I do not understand this. Why do not pass simply INITRD_MAX_ADDRE=
SS_OFFSET<br>
&gt; &gt; instead of max_addr to grub_efi_allocate_pages_real()?<br>
&gt; &gt;<br>
&gt; On ARM it&#39;s common for RAM to start at address different from 0<br=
>
<br>
OK, but, AIUI we have to load initrd no higher than INITRD_MAX_ADDRESS_OFFS=
ET.<br>
So, we do not care where the region starts. We care where region ends.<br>
Am I missing something?<br></blockquote></div><div>The limit is relative to=
 the start of RAM.</div><div class=3D"gmail_quote"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">
<br>
Daniel<br>
</blockquote></div>

--94eb2c1471aa4f451405554e66cb--

