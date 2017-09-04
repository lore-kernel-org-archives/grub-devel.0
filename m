Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dosTG-0004Mn-LE
	for mharc-grub-devel@gnu.org; Mon, 04 Sep 2017 10:35:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59920)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dosTA-0004LX-0o
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:35:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dosT4-0001Fy-Mo
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:35:20 -0400
Received: from mail-oi0-x242.google.com ([2607:f8b0:4003:c06::242]:38871)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dosT4-0001EJ-Fw
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:35:14 -0400
Received: by mail-oi0-x242.google.com with SMTP id t75so402475oie.5
	for <grub-devel@gnu.org>; Mon, 04 Sep 2017 07:35:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=HNpvGC940hxE54zM3pnz1z5gsdXO9KjGivVR1IK5SJU=;
	b=utnNXeIcPF0mxWr24zeI/uezQT8tU411T6mRLc9bx16OX2edodOjresVqIz75J2l8P
	3ArGZN9FX9fSOINsBb5iiPoewvvENHej8D0615ryeLacl1huzuJ+bYMWDfvRBZJQasaD
	6q8H7Kcxwwn1GhgGm5Qfe4UyAALROl5KzG0aSia6aUBvv1dm3HsFAG17ISZv0qWoVCqK
	bqIv6rnbkx0yKmLCooCNXXZ6/+p5mV5opnyXrGnk2oMO/Aa6u/hNCxZu0xP139B2MMgB
	Q3oM2m4bC4NzPF3Vwfb6tBZfLAsIhciclTulWuSj0dQ7nNH5YLFLmFhsShUaV88NB/po
	ClYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=HNpvGC940hxE54zM3pnz1z5gsdXO9KjGivVR1IK5SJU=;
	b=sKdtCAbPsx7uCPrBntN20wNv7L+1dk5C3+sPbbCuf97uh69Q2Uw47lhLtJiTNRBF0T
	8weXyxshdhJAh5uELJhvr74Pb1UgWH3AKXdURgbeHZ/yxAK8fKPN0is4XwZls2MJyrE/
	FzvPtoDVbUM4hq8Ej4JDUceGE04s4Bzi4zzehDyBg2AiV5C8Xoo1616lvbz39G37YW0B
	7RqcousB4kyYiHd/omnt8OfCou/XlKMlCCaQzvjdBO1nmVAA90eQAKO5JDxuOSiuG5UE
	0HY0a3EkmWALTe9deMR6hYWRfs6eGnQaB7zjKn3aubQhj7fj28Dr+xTMWX5TvCltvLcx
	hlUg==
X-Gm-Message-State: AHPjjUgl5aRXs3VoZ5D6wtEOxY06F6FMQNchZXtNZ7l/FGBlfUU4j8M4
	iTLUNjbTz2ka6L107uo5TdyUUYuyNeaJ
X-Google-Smtp-Source: ADKCNb7IU9Jbxdmejz1aDhRpez2GOJF57cZM3DirZIwSxGLSaKBxEy9cihnIyGQZgtYcK5NcjGou7oBCvKihkwvPY2s=
X-Received: by 10.202.85.140 with SMTP id j134mr750153oib.222.1504535712409;
	Mon, 04 Sep 2017 07:35:12 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-11-leif.lindholm@linaro.org>
	<CAEaD8JN6SLMwaGMMZuNiB+A+8ZhBCNGOFDkSiP8RAkd_8ugyGQ@mail.gmail.com>
	<20170904143112.757ohoxxpugoruhi@bivouac.eciton.net>
In-Reply-To: <20170904143112.757ohoxxpugoruhi@bivouac.eciton.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 04 Sep 2017 14:35:01 +0000
Message-ID: <CAEaD8JMWFuXEQ=JKkvkhWZA7SzmUfDJPy8A76xixoXbCNAZCPQ@mail.gmail.com>
Subject: Re: [PATCH v2 10/14] loader: switch arm/linux to
	grub_linux_kernel_header struct
To: Leif Lindholm <leif.lindholm@linaro.org>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="001a113de35cb0af8505585e0478"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::242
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
X-List-Received-Date: Mon, 04 Sep 2017 14:35:25 -0000

--001a113de35cb0af8505585e0478
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Great, thanks!

On Mon, Sep 4, 2017, 16:31 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> On Mon, Aug 07, 2017 at 02:07:19PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > Le Thu, Aug 3, 2017 =C3=A0 12:15 PM, Leif Lindholm <leif.lindholm@linar=
o.org>
> a
> > =C3=A9crit :
> >
> > > Use kernel header struct and generic magic definition to align with
> > > arm64/linux loader.
> > >
> > > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > ---
> > >  grub-core/loader/arm/linux.c | 11 +++++------
> > >  include/grub/arm/linux.h     | 15 ++++++++++++---
> > >  2 files changed, 17 insertions(+), 9 deletions(-)
> > >
> > > diff --git a/grub-core/loader/arm/linux.c
> b/grub-core/loader/arm/linux.c
> > > index e64c79a95..067f69894 100644
> > > --- a/grub-core/loader/arm/linux.c
> > > +++ b/grub-core/loader/arm/linux.c
> > > @@ -46,9 +46,6 @@ static const void *current_fdt;
> > >
> > >  typedef void (*kernel_entry_t) (int, unsigned long, void *);
> > >
> > > -#define LINUX_ZIMAGE_OFFSET    0x24
> > > -#define LINUX_ZIMAGE_MAGIC     0x016f2818
> > > -
> > >  #define LINUX_PHYS_OFFSET        (0x00008000)
> > >  #define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x02000000)
> > >  #define LINUX_FDT_PHYS_OFFSET    (LINUX_INITRD_PHYS_OFFSET - 0x10000=
)
> > > @@ -315,6 +312,7 @@ linux_boot (void)
> > >  static grub_err_t
> > >  linux_load (const char *filename, grub_file_t file)
> > >  {
> > > +  struct grub_linux_kernel_header *lh;
> > >    int size;
> > >
> > >    size =3D grub_file_size (file);
> > > @@ -337,9 +335,10 @@ linux_load (const char *filename, grub_file_t
> file)
> > >        return grub_errno;
> > >      }
> > >
> > > -  if (size > LINUX_ZIMAGE_OFFSET + 4
> > > -      && *(grub_uint32_t *) (linux_addr + LINUX_ZIMAGE_OFFSET)
> > > -      =3D=3D LINUX_ZIMAGE_MAGIC)
> > > +  lh =3D (void *) linux_addr;
> > > +
> > > +  if ((grub_size_t) size > sizeof (*lh) &&
> > > +      lh->magic =3D=3D GRUB_LINUX_MAGIC_SIGNATURE)
> > >      ;
> > >    else if (size > 0x8000 && *(grub_uint32_t *) (linux_addr) =3D=3D
> 0xea000006
> > >            && machine_type =3D=3D GRUB_ARM_MACHINE_TYPE_RASPBERRY_PI)
> > > diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> > > index f217f8281..802090239 100644
> > > --- a/include/grub/arm/linux.h
> > > +++ b/include/grub/arm/linux.h
> > > @@ -20,11 +20,20 @@
> > >  #ifndef GRUB_LINUX_CPU_HEADER
> > >  #define GRUB_LINUX_CPU_HEADER 1
> > >
> > > -#define LINUX_ZIMAGE_OFFSET 0x24
> > > -#define LINUX_ZIMAGE_MAGIC  0x016f2818
> > > -
> > >  #include "system.h"
> > >
> > > +#define GRUB_LINUX_MAGIC_SIGNATURE 0x016f2818
> > > +
> > > +struct grub_linux_kernel_header {
> > >
> > This maz clash with other architectures preventing including several
> > architecture files in the same file. We need it to create tools like
> > grub-file .
>
> Right, then I do need to inject some patches renaming this struct and
> signature on x86 too.
>
> /
>     Leif
>
> > > +  grub_uint32_t code0;
> > > +  grub_uint32_t reserved1[8];
> > > +  grub_uint32_t magic;
> > > +  grub_uint32_t start; /* _start */
> > > +  grub_uint32_t end;   /* _edata */
> > > +  grub_uint32_t reserved2[4];
> > > +  grub_uint32_t hdr_offset;
> > > +};
> > > +
> > >  #if defined GRUB_MACHINE_UBOOT
> > >  # include <grub/uboot/uboot.h>
> > >  # define LINUX_ADDRESS        (start_of_ram + 0x8000)
> > > --
> > > 2.11.0
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
>
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a113de35cb0af8505585e0478
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Great, thanks! </div><span>
</span><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, Sep 4, 2017,=
 16:31 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org" target=
=3D"_blank">leif.lindholm@linaro.org</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">On Mon, Aug 07, 2017 at 02:07:19PM +0000, Vladimir &#39;ph=
coder&#39; Serbinenko wrote:<br>
&gt; Le Thu, Aug 3, 2017 =C3=A0 12:15 PM, Leif Lindholm &lt;<a href=3D"mail=
to:leif.lindholm@linaro.org" target=3D"_blank">leif.lindholm@linaro.org</a>=
&gt; a<br>
&gt; =C3=A9crit :<br>
&gt;<br>
&gt; &gt; Use kernel header struct and generic magic definition to align wi=
th<br>
&gt; &gt; arm64/linux loader.<br>
&gt; &gt;<br>
&gt; &gt; Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@=
linaro.org" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 grub-core/loader/arm/linux.c | 11 +++++------<br>
&gt; &gt;=C2=A0 include/grub/arm/linux.h=C2=A0 =C2=A0 =C2=A0| 15 ++++++++++=
++---<br>
&gt; &gt;=C2=A0 2 files changed, 17 insertions(+), 9 deletions(-)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/=
linux.c<br>
&gt; &gt; index e64c79a95..067f69894 100644<br>
&gt; &gt; --- a/grub-core/loader/arm/linux.c<br>
&gt; &gt; +++ b/grub-core/loader/arm/linux.c<br>
&gt; &gt; @@ -46,9 +46,6 @@ static const void *current_fdt;<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 typedef void (*kernel_entry_t) (int, unsigned long, void *)=
;<br>
&gt; &gt;<br>
&gt; &gt; -#define LINUX_ZIMAGE_OFFSET=C2=A0 =C2=A0 0x24<br>
&gt; &gt; -#define LINUX_ZIMAGE_MAGIC=C2=A0 =C2=A0 =C2=A00x016f2818<br>
&gt; &gt; -<br>
&gt; &gt;=C2=A0 #define LINUX_PHYS_OFFSET=C2=A0 =C2=A0 =C2=A0 =C2=A0 (0x000=
08000)<br>
&gt; &gt;=C2=A0 #define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x020=
00000)<br>
&gt; &gt;=C2=A0 #define LINUX_FDT_PHYS_OFFSET=C2=A0 =C2=A0 (LINUX_INITRD_PH=
YS_OFFSET - 0x10000)<br>
&gt; &gt; @@ -315,6 +312,7 @@ linux_boot (void)<br>
&gt; &gt;=C2=A0 static grub_err_t<br>
&gt; &gt;=C2=A0 linux_load (const char *filename, grub_file_t file)<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt; +=C2=A0 struct grub_linux_kernel_header *lh;<br>
&gt; &gt;=C2=A0 =C2=A0 int size;<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 size =3D grub_file_size (file);<br>
&gt; &gt; @@ -337,9 +335,10 @@ linux_load (const char *filename, grub_file_=
t file)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt;<br>
&gt; &gt; -=C2=A0 if (size &gt; LINUX_ZIMAGE_OFFSET + 4<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 &amp;&amp; *(grub_uint32_t *) (linux_addr +=
 LINUX_ZIMAGE_OFFSET)<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =3D=3D LINUX_ZIMAGE_MAGIC)<br>
&gt; &gt; +=C2=A0 lh =3D (void *) linux_addr;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if ((grub_size_t) size &gt; sizeof (*lh) &amp;&amp;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 lh-&gt;magic =3D=3D GRUB_LINUX_MAGIC_SIGNAT=
URE)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 ;<br>
&gt; &gt;=C2=A0 =C2=A0 else if (size &gt; 0x8000 &amp;&amp; *(grub_uint32_t=
 *) (linux_addr) =3D=3D 0xea000006<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; machine_type =
=3D=3D GRUB_ARM_MACHINE_TYPE_RASPBERRY_PI)<br>
&gt; &gt; diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h<=
br>
&gt; &gt; index f217f8281..802090239 100644<br>
&gt; &gt; --- a/include/grub/arm/linux.h<br>
&gt; &gt; +++ b/include/grub/arm/linux.h<br>
&gt; &gt; @@ -20,11 +20,20 @@<br>
&gt; &gt;=C2=A0 #ifndef GRUB_LINUX_CPU_HEADER<br>
&gt; &gt;=C2=A0 #define GRUB_LINUX_CPU_HEADER 1<br>
&gt; &gt;<br>
&gt; &gt; -#define LINUX_ZIMAGE_OFFSET 0x24<br>
&gt; &gt; -#define LINUX_ZIMAGE_MAGIC=C2=A0 0x016f2818<br>
&gt; &gt; -<br>
&gt; &gt;=C2=A0 #include &quot;system.h&quot;<br>
&gt; &gt;<br>
&gt; &gt; +#define GRUB_LINUX_MAGIC_SIGNATURE 0x016f2818<br>
&gt; &gt; +<br>
&gt; &gt; +struct grub_linux_kernel_header {<br>
&gt; &gt;<br>
&gt; This maz clash with other architectures preventing including several<b=
r>
&gt; architecture files in the same file. We need it to create tools like<b=
r>
&gt; grub-file .<br>
<br>
Right, then I do need to inject some patches renaming this struct and<br>
signature on x86 too.<br>
<br>
/<br>
=C2=A0 =C2=A0 Leif<br>
<br>
&gt; &gt; +=C2=A0 grub_uint32_t code0;<br>
&gt; &gt; +=C2=A0 grub_uint32_t reserved1[8];<br>
&gt; &gt; +=C2=A0 grub_uint32_t magic;<br>
&gt; &gt; +=C2=A0 grub_uint32_t start; /* _start */<br>
&gt; &gt; +=C2=A0 grub_uint32_t end;=C2=A0 =C2=A0/* _edata */<br>
&gt; &gt; +=C2=A0 grub_uint32_t reserved2[4];<br>
&gt; &gt; +=C2=A0 grub_uint32_t hdr_offset;<br>
&gt; &gt; +};<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 #if defined GRUB_MACHINE_UBOOT<br>
&gt; &gt;=C2=A0 # include &lt;grub/uboot/uboot.h&gt;<br>
&gt; &gt;=C2=A0 # define LINUX_ADDRESS=C2=A0 =C2=A0 =C2=A0 =C2=A0 (start_of=
_ram + 0x8000)<br>
&gt; &gt; --<br>
&gt; &gt; 2.11.0<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-deve=
l@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>
&gt; &gt;<br>
<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
</blockquote></div>

--001a113de35cb0af8505585e0478--

