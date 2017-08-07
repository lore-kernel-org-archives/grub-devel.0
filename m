Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deknn-00059l-M4
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 12:22:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45621)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deknh-000555-Dg
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:22:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deknc-000766-31
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:22:41 -0400
Received: from mail-yw0-x235.google.com ([2607:f8b0:4002:c05::235]:33965)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1deknb-00075e-Ry
	for grub-devel@gnu.org; Mon, 07 Aug 2017 12:22:36 -0400
Received: by mail-yw0-x235.google.com with SMTP id s143so5799459ywg.1
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 09:22:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=dNuWKuiCl+XmAXW0bjo6R+RwlWW0HclwgUudanxAdQ4=;
	b=CIOVsV8eSdhS3PclmTNNzmicCBOgFxuCUFmUD7/Go9EaN5MxVt7Iv5ERJ2F6jfR3MK
	juSg5rBvQO9eaR2ai2btKKFtUBFK9VxDwnq6Nwopquq2M0AuY2AqmLyjz3svARmPJQ8B
	VbHI8vRIrSU7W8adGRuwaZIValQ6GcN/k7Sj/gF41zpP6ucheX6QY2R8Ebpj+a8ulKGU
	KyHYEdfizsDj2X6JjbHMEutYCssfH/9rB8Ij1QbCoUWYx3OvF4jbZsyF++lnmcQdjRml
	aLAaHE7ppm7M0+SPAirj1eDbR7fL1SCWW8ciq6EdL/aZREmoPvIvphzIjxo5Jk4048tf
	Z0PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=dNuWKuiCl+XmAXW0bjo6R+RwlWW0HclwgUudanxAdQ4=;
	b=sT6ISLcforFRVnRb9AbLvE9ZDaeQHsU4ozlvRd0p2U7z5duazW2Oxad1doVsNgY8jh
	hySOh1zrUeVF9Ky6mWTsLzAtQTc25qCeaQpHWy9vQd73U7fKZgahUhZpD6DVneE89ii9
	pxAlZacXK7kPHQWvzBZbXEyI8uRKbhY/YJDH04T8Gzu6n1JYemtA/wEqglVuZGoKCmHM
	JbgpxeaxTCrY1XV+t006+tCs2FIKRZepOr7cCblfvJIO8ovith13V4m/TvSvkItUF6oY
	GvCZ036dFqX+yRw2mad5VXPFDXyoBN3Iw/0TF/vw6YHxsniKjJHtdeZwFA215NRvpIVV
	vkpA==
X-Gm-Message-State: AHYfb5hozzuhUb/9t6+R9HUhGIStFnv5wr5oULWZRyh1OGz4uFj4J2Wf
	QKnwbR1/y/U2f0bWYxnbBqK2JZJZ4zMW
X-Received: by 10.37.197.211 with SMTP id v202mr915411ybe.268.1502122954915;
	Mon, 07 Aug 2017 09:22:34 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-15-leif.lindholm@linaro.org>
	<CAEaD8JMV8fcDy=RdAJ-R-zMW6=n2O2Hw+frPa-na8HRwkc4kMQ@mail.gmail.com>
	<20170807161841.GS29262@char.us.oracle.com>
In-Reply-To: <20170807161841.GS29262@char.us.oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 16:22:24 +0000
Message-ID: <CAEaD8JPKH3Xdj-2b7XOhXkqEGj+Z0GLHds2pao=xc73bLkzsQA@mail.gmail.com>
Subject: Re: [PATCH v2 14/14] efi: change heap allocation type to
	GRUB_EFI_LOADER_CODE
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="94eb2c1471aa230d0005562c41ea"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::235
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
X-List-Received-Date: Mon, 07 Aug 2017 16:22:46 -0000

--94eb2c1471aa230d0005562c41ea
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

It means that the patch is fine but something else stops it from being
committed. In this case I wanted to go through the whole stack first

Le Mon, Aug 7, 2017 =C3=A0 6:19 PM, Konrad Rzeszutek Wilk <konrad.wilk@orac=
le.com>
a =C3=A9crit :

> On Mon, Aug 07, 2017 at 02:11:16PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > LGTM
>
> Is LGTM equivalant to Acked-by?
>
> >
> > Le Thu, Aug 3, 2017 =C3=A0 12:09 PM, Leif Lindholm <leif.lindholm@linar=
o.org>
> a
> > =C3=A9crit :
> >
> > > With upcoming changes to EDK2, allocations of type EFI_LOADER_DATA ma=
y
> > > not return regions with execute ability. Since modules are loaded ont=
o
> > > the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE in
> > > order to permit execution on systems with this feature enabled.
> > >
> > > Closes: 50420
> > >
> > > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > > ---
> > >  grub-core/kern/efi/mm.c | 4 +++-
> > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > > index c8fffe902..f1424f2e4 100644
> > > --- a/grub-core/kern/efi/mm.c
> > > +++ b/grub-core/kern/efi/mm.c
> > > @@ -448,7 +448,9 @@ add_memory_regions (grub_efi_memory_descriptor_t
> > > *memory_map,
> > >           pages =3D required_pages;
> > >         }
> > >
> > > -      addr =3D grub_efi_allocate_pages (start, pages);
> > > +      addr =3D grub_efi_allocate_pages_real (start, pages,
> > > +                                          GRUB_EFI_ALLOCATE_ADDRESS,
> > > +                                          GRUB_EFI_LOADER_CODE);
> > >        if (! addr)
> > >         grub_fatal ("cannot allocate conventional memory %p with %u
> pages",
> > >                     (void *) ((grub_addr_t) start),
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
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c1471aa230d0005562c41ea
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">It means that the patch is fine but something else stops i=
t from being committed. In this case I wanted to go through the whole stack=
 first</div><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0Mon, Au=
g 7, 2017 =C3=A0=C2=A06:19 PM, Konrad Rzeszutek Wilk &lt;<a href=3D"mailto:=
konrad.wilk@oracle.com">konrad.wilk@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">On Mon, Aug 07, 2017 at 02:11:16PM =
+0000, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; LGTM<br>
<br>
Is LGTM equivalant to Acked-by?<br>
<br>
&gt;<br>
&gt; Le Thu, Aug 3, 2017 =C3=A0 12:09 PM, Leif Lindholm &lt;<a href=3D"mail=
to:leif.lindholm@linaro.org" target=3D"_blank">leif.lindholm@linaro.org</a>=
&gt; a<br>
&gt; =C3=A9crit :<br>
&gt;<br>
&gt; &gt; With upcoming changes to EDK2, allocations of type EFI_LOADER_DAT=
A may<br>
&gt; &gt; not return regions with execute ability. Since modules are loaded=
 onto<br>
&gt; &gt; the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE=
 in<br>
&gt; &gt; order to permit execution on systems with this feature enabled.<b=
r>
&gt; &gt;<br>
&gt; &gt; Closes: 50420<br>
&gt; &gt;<br>
&gt; &gt; Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@=
linaro.org" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 grub-core/kern/efi/mm.c | 4 +++-<br>
&gt; &gt;=C2=A0 1 file changed, 3 insertions(+), 1 deletion(-)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br=
>
&gt; &gt; index c8fffe902..f1424f2e4 100644<br>
&gt; &gt; --- a/grub-core/kern/efi/mm.c<br>
&gt; &gt; +++ b/grub-core/kern/efi/mm.c<br>
&gt; &gt; @@ -448,7 +448,9 @@ add_memory_regions (grub_efi_memory_descripto=
r_t<br>
&gt; &gt; *memory_map,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pages =3D required_pages;=
<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt;<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 addr =3D grub_efi_allocate_pages (start, pa=
ges);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 addr =3D grub_efi_allocate_pages_real (star=
t, pages,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 GRUB_EFI_ALLOCATE_ADDRESS,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 GRUB_EFI_LOADER_CODE);<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (! addr)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_fatal (&quot;cannot allocat=
e conventional memory %p with %u pages&quot;,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0(void *) ((grub_addr_t) start),<br>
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
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c1471aa230d0005562c41ea--

