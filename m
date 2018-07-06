Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbTQe-0004qS-V3
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 12:17:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38269)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1fbTQc-0004qJ-Ar
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:17:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1fbTQa-0004AH-Nk
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:17:50 -0400
Received: from mail-it0-x242.google.com ([2607:f8b0:4001:c0b::242]:55326)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <michel.hermier@gmail.com>)
	id 1fbTQa-00049n-H9
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:17:48 -0400
Received: by mail-it0-x242.google.com with SMTP id 16-v6so17183873itl.5
	for <grub-devel@gnu.org>; Fri, 06 Jul 2018 09:17:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=G6RHXcGoC9JGoQojU0QvjKU5NA4+CT6oYRh/FODSabY=;
	b=K7LOF5h8vnPlJoVuOyvmKrJ9+pP1jdqHQ/nl83TDoR544OhT7AlCiVhfZcpJH3/k91
	bNBTbHN7CmYb8RgLBaMXY3zFD1l7koOCBr5y6wCk0JgZbHXP20tW9opcDFE8uZTNx0zA
	Df+KtoyryIhuLGr63T+fwDiKe+m7M2avE4ik246geZrCNPZ69eWwCS1iQIRwqujTpIue
	qTo4JpV2dh03sMZWvqLYqJ8FWniLMGov779dZeTeLnL6k033TOtQkc/OVSNVk8X7i1XL
	UcQP//tMur/85HtBWxOL0ZSUKdPN1nnXnGFfYvZj0h8X+21WMQx9LZbKXNjRzyHweCzS
	nC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=G6RHXcGoC9JGoQojU0QvjKU5NA4+CT6oYRh/FODSabY=;
	b=fbahH360Fzmc6DV4q6EWBMiHLzu3TkWPuqJLImY06SEV3eqzYSBDvNWDcw6yS5m16H
	EjSF0qumlkmrTqOZ9IorvNCadju3H7KfUcaX35PuDGWTn08b+ThjfSEcXXEVQM1QQxot
	feA5S1esHUADUT1XI6bX3JFfr9GAdx2KG1RSq0vd3eP+cryMQPQ6bgoXd3hsYDBnJziz
	OlcfIabZvtcrnQyTsI2bHlo3KVeI5mQkAIoR5NN6eFnUhGnwa6dZIKUAVjkfGcFRnpWw
	VwaFCU/dZnnkTcb9MtMnH83AVfE8d1HsyT99hSVpNqy5Giyav2UxDeuuwRPW8YXDzDJL
	Z0tA==
X-Gm-Message-State: APt69E1p9MFdhz6qkjP+PdVcKiSDf0GftJHnpJa2YChnmnxOOWUO0QWQ
	XhjUV+Q8jlhe4jokTc4HWFIQSWZ2O4QiK1PcKXw=
X-Google-Smtp-Source: AAOMgpeVGGcALMzLi3yNeq2RfEqA+nbEJcvYU+zMt9RIonIurNxEoAyiH/kgADYAR2XsEi07lalEU9ikeBjp5nAFEr8=
X-Received: by 2002:a02:b5ce:: with SMTP id
	y14-v6mr8969291jaj.128.1530893867110; 
	Fri, 06 Jul 2018 09:17:47 -0700 (PDT)
MIME-Version: 1.0
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-3-leif.lindholm@linaro.org>
	<20180706151227.GN26572@olila.local.net-space.pl>
In-Reply-To: <20180706151227.GN26572@olila.local.net-space.pl>
From: Michel Hermier <michel.hermier@gmail.com>
Date: Fri, 6 Jul 2018 18:17:34 +0200
Message-ID: <CAAZ5spCHQyiMTP09o+9P3BVegfhDXVAZAYJeyJ6Ff0awgHmpmg@mail.gmail.com>
Subject: Re: [PATCH v3 2/6] efi: add grub_efi_get_ram_base() function for arm64
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leif Lindholm <leif.lindholm@linaro.org>
Content-Type: multipart/alternative; boundary="00000000000023548d05705701e4"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::242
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
X-List-Received-Date: Fri, 06 Jul 2018 16:17:51 -0000

--00000000000023548d05705701e4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 6 juil. 2018 =C3=A0 17:17, Daniel Kiper <daniel.kiper@oracle.com> a
=C3=A9crit :

> On Wed, Jun 27, 2018 at 06:17:16PM +0100, Leif Lindholm wrote:
> > Since ARM platforms do not have a common memory map, add a helper
> > function that finds the lowest address region with the EFI_MEMORY_WB
> > attribute set in the UEFI memory map.
> >
> > Required for the arm64 efi linux loader to restrict the initrd
> > location to where it will be accessible by the kernel at runtime.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/kern/efi/mm.c | 36 ++++++++++++++++++++++++++++++++++++
> >  include/grub/efi/efi.h  |  3 +++
> >  2 files changed, 39 insertions(+)
> >
> > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > index fd39d23b4..10ffa2c9b 100644
> > --- a/grub-core/kern/efi/mm.c
> > +++ b/grub-core/kern/efi/mm.c
> > @@ -629,3 +629,39 @@ grub_efi_mm_init (void)
> >    grub_efi_free_pages ((grub_addr_t) memory_map,
> >                      2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
> >  }
> > +
> > +#if defined (__aarch64__)
> > +grub_err_t
> > +grub_efi_get_ram_base(grub_addr_t *base_addr)
> > +{
> > +  grub_efi_memory_descriptor_t *memory_map;
> > +  grub_efi_memory_descriptor_t *desc;
>
>      grub_efi_memory_descriptor_t *desc, *memory_map;
>

For readability and ease of understanding, I think mmap_size should be
renamed to memory_map_size (or the other way around) to explicit/uniformize
naming.


> > +  grub_efi_uintn_t mmap_size;
> > +  grub_efi_uintn_t desc_size;
>
>      grub_efi_uintn_t desc_size, mmap_size;
>
> > +  int ret;
> > +
> > +  mmap_size =3D grub_efi_find_mmap_size();
> > +
> > +  memory_map =3D grub_malloc (mmap_size);
> > +  if (! memory_map)
> > +    return GRUB_ERR_OUT_OF_MEMORY;
> > +  ret =3D grub_efi_get_memory_map (&mmap_size, memory_map, NULL,
> > +                              &desc_size, NULL);
> > +
> > +  if (ret < 1)
> > +    return GRUB_ERR_BUG;
> > +
> > +  for (desc =3D memory_map, *base_addr =3D GRUB_UINT_MAX;
> > +       (grub_addr_t) desc < ((grub_addr_t) memory_map + mmap_size);
> > +       desc =3D NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
> > +    {
> > +      if (desc->attribute & GRUB_EFI_MEMORY_WB)
>            *base_addr =3D grub_min (*base_addr, desc->physical_start);
>
> > +     if (desc->physical_start < *base_addr)
> > +       *base_addr =3D desc->physical_start;
> > +    }
>
> And then you can drop these curly brackets.
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000023548d05705701e4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">=
Le ven. 6 juil. 2018 =C3=A0 17:17, Daniel Kiper &lt;<a href=3D"mailto:danie=
l.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">On Wed, Jun 27, 2018 at 06:17:16PM +01=
00, Leif Lindholm wrote:<br>
&gt; Since ARM platforms do not have a common memory map, add a helper<br>
&gt; function that finds the lowest address region with the EFI_MEMORY_WB<b=
r>
&gt; attribute set in the UEFI memory map.<br>
&gt;<br>
&gt; Required for the arm64 efi linux loader to restrict the initrd<br>
&gt; location to where it will be accessible by the kernel at runtime.<br>
&gt;<br>
&gt; Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linar=
o.org" target=3D"_blank" rel=3D"noreferrer">leif.lindholm@linaro.org</a>&gt=
;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/kern/efi/mm.c | 36 +++++++++++++++++++++++++++++++++++=
+<br>
&gt;=C2=A0 include/grub/efi/efi.h=C2=A0 |=C2=A0 3 +++<br>
&gt;=C2=A0 2 files changed, 39 insertions(+)<br>
&gt;<br>
&gt; diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
&gt; index fd39d23b4..10ffa2c9b 100644<br>
&gt; --- a/grub-core/kern/efi/mm.c<br>
&gt; +++ b/grub-core/kern/efi/mm.c<br>
&gt; @@ -629,3 +629,39 @@ grub_efi_mm_init (void)<br>
&gt;=C2=A0 =C2=A0 grub_efi_free_pages ((grub_addr_t) memory_map,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));<br>
&gt;=C2=A0 }<br>
&gt; +<br>
&gt; +#if defined (__aarch64__)<br>
&gt; +grub_err_t<br>
&gt; +grub_efi_get_ram_base(grub_addr_t *base_addr)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_efi_memory_descriptor_t *memory_map;<br>
&gt; +=C2=A0 grub_efi_memory_descriptor_t *desc;<br>
<br>
=C2=A0 =C2=A0 =C2=A0grub_efi_memory_descriptor_t *desc, *memory_map;<br></b=
lockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">For rea=
dability and ease of understanding, I think mmap_size should be renamed to =
memory_map_size (or the other way around) to explicit/uniformize naming.</d=
iv><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote"=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">
<br>
&gt; +=C2=A0 grub_efi_uintn_t mmap_size;<br>
&gt; +=C2=A0 grub_efi_uintn_t desc_size;<br>
<br>
=C2=A0 =C2=A0 =C2=A0grub_efi_uintn_t desc_size, mmap_size;<br>
<br>
&gt; +=C2=A0 int ret;<br>
&gt; +<br>
&gt; +=C2=A0 mmap_size =3D grub_efi_find_mmap_size();<br>
&gt; +<br>
&gt; +=C2=A0 memory_map =3D grub_malloc (mmap_size);<br>
&gt; +=C2=A0 if (! memory_map)<br>
&gt; +=C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_MEMORY;<br>
&gt; +=C2=A0 ret =3D grub_efi_get_memory_map (&amp;mmap_size, memory_map, N=
ULL,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;desc_size, NULL);<br>
&gt; +<br>
&gt; +=C2=A0 if (ret &lt; 1)<br>
&gt; +=C2=A0 =C2=A0 return GRUB_ERR_BUG;<br>
&gt; +<br>
&gt; +=C2=A0 for (desc =3D memory_map, *base_addr =3D GRUB_UINT_MAX;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0(grub_addr_t) desc &lt; ((grub_addr_t) mem=
ory_map + mmap_size);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0desc =3D NEXT_MEMORY_DESCRIPTOR (desc, des=
c_size))<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (desc-&gt;attribute &amp; GRUB_EFI_MEMORY_WB)=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*base_addr =3D grub_min (*base_add=
r, desc-&gt;physical_start);<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (desc-&gt;physical_start &lt; *base_addr)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*base_addr =3D desc-&gt;physical_start;<br=
>
&gt; +=C2=A0 =C2=A0 }<br>
<br>
And then you can drop these curly brackets.<br>
<br>
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000023548d05705701e4--

