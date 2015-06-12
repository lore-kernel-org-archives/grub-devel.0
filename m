Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z3NbZ-000447-A0
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2015 07:58:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57924)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1Z3NbW-00040m-JK
	for grub-devel@gnu.org; Fri, 12 Jun 2015 07:58:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <r@hev.cc>) id 1Z3NbQ-0003wC-JW
	for grub-devel@gnu.org; Fri, 12 Jun 2015 07:58:34 -0400
Received: from mail-wi0-f180.google.com ([209.85.212.180]:36689)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1Z3NbQ-0003vu-Ay
	for grub-devel@gnu.org; Fri, 12 Jun 2015 07:58:28 -0400
Received: by wigg3 with SMTP id g3so15090042wig.1
	for <grub-devel@gnu.org>; Fri, 12 Jun 2015 04:58:27 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=SC/O7sjU9qdp/XRUm9npXzrNSxxUr8GN2LyXEXPBWUg=;
	b=nKJ8ER3qp3/YxtUeEuH6yYFBhwJR1cWimbpnOBWAIgsD5Q9BGqS3AMETcrzwn40bru
	oZABbyC5+KbtOjdhWHPM5IXMH5DLf6NHjQog7KozxI1DtEB84b0ggZsVSxqskE04B3DE
	cTkNkwnweLwL60I9lgp2Ub8lB3QynAs/dJXlvfX927rnqp+AyFoTf9UUGx/2S/ZTiB8X
	841+yVV8BXQV9VZVErqcorXyXpvgVOV/3n0ThDpAXtZ4AwgJ2fItjQGq5JNkVAesIh89
	DDYemBvuDVvZbX1vDiwZ87RlwRYHpioAuZk4iHUb5w2x3FkCVN0NMmzITgvIVZ5D8fCZ
	epUQ==
X-Gm-Message-State: ALoCoQn4kF7p0YtOtUTMOh3SYMmRVsdWlQ1+GvT2gwvv2P99hM6IC/5qdIpaGbpNQrFwNS30siex
MIME-Version: 1.0
X-Received: by 10.194.7.97 with SMTP id i1mr26228717wja.107.1434110307630;
	Fri, 12 Jun 2015 04:58:27 -0700 (PDT)
Received: by 10.194.125.20 with HTTP; Fri, 12 Jun 2015 04:58:27 -0700 (PDT)
X-Originating-IP: [107.170.230.69]
Received: by 10.194.125.20 with HTTP; Fri, 12 Jun 2015 04:58:27 -0700 (PDT)
In-Reply-To: <20150612145708.64143663@opensuse.site>
References: <CAHirt9jYngY0wa6hhXTUHffgF07DjxQFu0_Y-GNyJhQz9nt0fg@mail.gmail.com>
	<20150612130207.4708fb9f@opensuse.site>
	<CAHirt9j_uS7LWZUdN-uN1T6-5baKa4X5svqVhwMLMWoMbcOCDw@mail.gmail.com>
	<20150612145708.64143663@opensuse.site>
Date: Fri, 12 Jun 2015 19:58:27 +0800
Message-ID: <CAHirt9i3PS34-5MZJSWW6-QQ_0thJtM8Kpcm+0tpSiDGZeDzXA@mail.gmail.com>
Subject: Re: [PATCH 1/2] MIPS: Loongson: Add support for Loongson3.
From: Heiher <r@hev.cc>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=047d7b5d86a5749708051850d320
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.180
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 12 Jun 2015 11:58:35 -0000

--047d7b5d86a5749708051850d320
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

Ok, you are right.
On Jun 12, 2015 7:57 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:

> =D0=92 Fri, 12 Jun 2015 19:52:31 +0800
> Heiher <r@hev.cc> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > Hi,
> >
> > Thanks for reivew.
> >
> > On Fri, Jun 12, 2015 at 6:02 PM, Andrei Borzenkov <arvidjaar@gmail.com>
> > wrote:
> >
> > > =D0=92 Mon, 8 Jun 2015 17:25:16 +0800
> > > Heiher <r@hev.cc> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > >
> > > > --- a/grub-core/bus/pci.c
> > > > +++ b/grub-core/bus/pci.c
> > > > @@ -72,7 +72,7 @@ grub_dma_get_virt (struct grub_pci_dma_chunk *ch)
> > > >  grub_uint32_t
> > > >  grub_dma_get_phys (struct grub_pci_dma_chunk *ch)
> > > >  {
> > > > -  return (((grub_uint32_t) ch) & 0x1fffffff) | 0x80000000;
> > > > +  return (((grub_uint32_t) ch) & 0x1fffffff);
> > >
> > > I do not have experience with hardware but that does not look right.
> > > Either this chunk breaks existing hardware or this part was not neede=
d
> > > in the first place. I suspect the former because later you re-add the
> > > same code in subsequent patch.
> > >
> >
> > I think this is a old mistake that caused grub on loongson3 broken. The
> dma
> > chunk address (ch & 0x1fffffff) is physical address. and it or 0x800000=
00
> > is cached virtual address.
> >
>
> So if this is not needed for existing platforms please make it separate
> patch to make it obvious and facilitate regression search. Do not hide
> it inside additional platform support.
>
> > My next subsequent patch fixed grub_dma_get_virt (not grub_dma_get_phys=
)
> > function,  because the Loongson 3B has a dma cached coherent issue, jus=
t
> > only access memory by uncached for dma. so i add a grub_dma_coherent fl=
ag
> > to control grub_dma_get_virt return cached virtual address or uncached.
> >
> >
> > >
> > > This makes it hard to bisect later as it leaves some commits in
> > > non-functional state.
> > >
> > > Could you please rearrange your patches so that they do not impact
> > > existing platforms?
> > >
> >
> > I have tested on Loongson 2F and Loongson 3A, 3B platforms. I have not
> > tested on qemu mips, and i will do that next. thanks!
> >
>
>

--047d7b5d86a5749708051850d320
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Hi,</p>
<p dir=3D"ltr">Ok, you are right.</p>
<div class=3D"gmail_quote">On Jun 12, 2015 7:57 PM, &quot;Andrei Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=D0=92 Fri,=
 12 Jun 2015 19:52:31 +0800<br>
Heiher &lt;r@hev.cc&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; Hi,<br>
&gt;<br>
&gt; Thanks for reivew.<br>
&gt;<br>
&gt; On Fri, Jun 12, 2015 at 6:02 PM, Andrei Borzenkov &lt;<a href=3D"mailt=
o:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt;<br>
&gt; wrote:<br>
&gt;<br>
&gt; &gt; =D0=92 Mon, 8 Jun 2015 17:25:16 +0800<br>
&gt; &gt; Heiher &lt;r@hev.cc&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt;<br>
&gt; &gt; &gt; --- a/grub-core/bus/pci.c<br>
&gt; &gt; &gt; +++ b/grub-core/bus/pci.c<br>
&gt; &gt; &gt; @@ -72,7 +72,7 @@ grub_dma_get_virt (struct grub_pci_dma_chu=
nk *ch)<br>
&gt; &gt; &gt;=C2=A0 grub_uint32_t<br>
&gt; &gt; &gt;=C2=A0 grub_dma_get_phys (struct grub_pci_dma_chunk *ch)<br>
&gt; &gt; &gt;=C2=A0 {<br>
&gt; &gt; &gt; -=C2=A0 return (((grub_uint32_t) ch) &amp; 0x1fffffff) | 0x8=
0000000;<br>
&gt; &gt; &gt; +=C2=A0 return (((grub_uint32_t) ch) &amp; 0x1fffffff);<br>
&gt; &gt;<br>
&gt; &gt; I do not have experience with hardware but that does not look rig=
ht.<br>
&gt; &gt; Either this chunk breaks existing hardware or this part was not n=
eeded<br>
&gt; &gt; in the first place. I suspect the former because later you re-add=
 the<br>
&gt; &gt; same code in subsequent patch.<br>
&gt; &gt;<br>
&gt;<br>
&gt; I think this is a old mistake that caused grub on loongson3 broken. Th=
e dma<br>
&gt; chunk address (ch &amp; 0x1fffffff) is physical address. and it or 0x8=
0000000<br>
&gt; is cached virtual address.<br>
&gt;<br>
<br>
So if this is not needed for existing platforms please make it separate<br>
patch to make it obvious and facilitate regression search. Do not hide<br>
it inside additional platform support.<br>
<br>
&gt; My next subsequent patch fixed grub_dma_get_virt (not grub_dma_get_phy=
s)<br>
&gt; function,=C2=A0 because the Loongson 3B has a dma cached coherent issu=
e, just<br>
&gt; only access memory by uncached for dma. so i add a grub_dma_coherent f=
lag<br>
&gt; to control grub_dma_get_virt return cached virtual address or uncached=
.<br>
&gt;<br>
&gt;<br>
&gt; &gt;<br>
&gt; &gt; This makes it hard to bisect later as it leaves some commits in<b=
r>
&gt; &gt; non-functional state.<br>
&gt; &gt;<br>
&gt; &gt; Could you please rearrange your patches so that they do not impac=
t<br>
&gt; &gt; existing platforms?<br>
&gt; &gt;<br>
&gt;<br>
&gt; I have tested on Loongson 2F and Loongson 3A, 3B platforms. I have not=
<br>
&gt; tested on qemu mips, and i will do that next. thanks!<br>
&gt;<br>
<br>
</blockquote></div>

--047d7b5d86a5749708051850d320--

