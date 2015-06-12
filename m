Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z3NVq-00011u-EB
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2015 07:52:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56246)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1Z3NVn-00011J-Eg
	for grub-devel@gnu.org; Fri, 12 Jun 2015 07:52:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <r@hev.cc>) id 1Z3NVi-0001Lx-Dc
	for grub-devel@gnu.org; Fri, 12 Jun 2015 07:52:39 -0400
Received: from mail-wi0-f174.google.com ([209.85.212.174]:37361)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1Z3NVi-0001LR-54
	for grub-devel@gnu.org; Fri, 12 Jun 2015 07:52:34 -0400
Received: by wifx6 with SMTP id x6so15100730wif.0
	for <grub-devel@gnu.org>; Fri, 12 Jun 2015 04:52:32 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=n8Z2QisBKK+vL3qBDDwW+zFsVvemnfVbAbMVjMsyJ8w=;
	b=RjNn2WO8342RAdb3d8IGeDOFzM42pfo0/OGlPIHDSwMlVpg6fVxHpYdKFcD7Wcblaw
	0DlKn6MeLWGZzof6R0/1/GHSFWqa+NTnmBtWp/WIq0ee3c07osQuyMc9JhWkW5HpHh7j
	RTG9Fix+FfeGq9GtGImimjN9OyHVqrxSmLTn/s6BEd7iEtXzAargBLwblDhoxZHbpvYw
	+cGVOh1TGwAbla668WTlEG7PjJs0W0AXUbsxuPspyPAsL1+GidG3Zj7hWkrMnRv1iNX8
	fj6h4BLiVe1/EjBwNYJ6SMnDGukx0UvXtj4V4v/9NEc0/eFNabPBbSkemfdUQd1Dq0cc
	zzIg==
X-Gm-Message-State: ALoCoQlw9CemgR4VYQ978mRzWcsfbaxzB6tkFePQhIDqcuo97ndBusOgQSdud1qVYH6QIojGBU8E
MIME-Version: 1.0
X-Received: by 10.194.192.98 with SMTP id hf2mr26146504wjc.23.1434109952054;
	Fri, 12 Jun 2015 04:52:32 -0700 (PDT)
Received: by 10.194.125.20 with HTTP; Fri, 12 Jun 2015 04:52:31 -0700 (PDT)
X-Originating-IP: [107.170.230.69]
In-Reply-To: <20150612130207.4708fb9f@opensuse.site>
References: <CAHirt9jYngY0wa6hhXTUHffgF07DjxQFu0_Y-GNyJhQz9nt0fg@mail.gmail.com>
	<20150612130207.4708fb9f@opensuse.site>
Date: Fri, 12 Jun 2015 19:52:31 +0800
Message-ID: <CAHirt9j_uS7LWZUdN-uN1T6-5baKa4X5svqVhwMLMWoMbcOCDw@mail.gmail.com>
Subject: Re: [PATCH 1/2] MIPS: Loongson: Add support for Loongson3.
From: Heiher <r@hev.cc>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=047d7bae426c42f023051850beeb
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.174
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
X-List-Received-Date: Fri, 12 Jun 2015 11:52:40 -0000

--047d7bae426c42f023051850beeb
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for reivew.

On Fri, Jun 12, 2015 at 6:02 PM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> =D0=92 Mon, 8 Jun 2015 17:25:16 +0800
> Heiher <r@hev.cc> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > --- a/grub-core/bus/pci.c
> > +++ b/grub-core/bus/pci.c
> > @@ -72,7 +72,7 @@ grub_dma_get_virt (struct grub_pci_dma_chunk *ch)
> >  grub_uint32_t
> >  grub_dma_get_phys (struct grub_pci_dma_chunk *ch)
> >  {
> > -  return (((grub_uint32_t) ch) & 0x1fffffff) | 0x80000000;
> > +  return (((grub_uint32_t) ch) & 0x1fffffff);
>
> I do not have experience with hardware but that does not look right.
> Either this chunk breaks existing hardware or this part was not needed
> in the first place. I suspect the former because later you re-add the
> same code in subsequent patch.
>

I think this is a old mistake that caused grub on loongson3 broken. The dma
chunk address (ch & 0x1fffffff) is physical address. and it or 0x80000000
is cached virtual address.

My next subsequent patch fixed grub_dma_get_virt (not grub_dma_get_phys)
function,  because the Loongson 3B has a dma cached coherent issue, just
only access memory by uncached for dma. so i add a grub_dma_coherent flag
to control grub_dma_get_virt return cached virtual address or uncached.


>
> This makes it hard to bisect later as it leaves some commits in
> non-functional state.
>
> Could you please rearrange your patches so that they do not impact
> existing platforms?
>

I have tested on Loongson 2F and Loongson 3A, 3B platforms. I have not
tested on qemu mips, and i will do that next. thanks!

--=20
Best regards!
Heiher
http://hev.cc

--047d7bae426c42f023051850beeb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi,<br><br></div>Thanks for reivew.<br><div><div><div=
 class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Jun 12, 2015 =
at 6:02 PM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidj=
aar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<=
br><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bord=
er-left:1px solid rgb(204,204,204);padding-left:1ex">=D0=92 Mon, 8 Jun 2015=
 17:25:16 +0800<br>
Heiher &lt;r@hev.cc&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; --- a/grub-core/bus/pci.c<br>
&gt; +++ b/grub-core/bus/pci.c<br>
&gt; @@ -72,7 +72,7 @@ grub_dma_get_virt (struct grub_pci_dma_chunk *ch)<br=
>
&gt;=C2=A0 grub_uint32_t<br>
&gt;=C2=A0 grub_dma_get_phys (struct grub_pci_dma_chunk *ch)<br>
&gt;=C2=A0 {<br>
&gt; -=C2=A0 return (((grub_uint32_t) ch) &amp; 0x1fffffff) | 0x80000000;<b=
r>
&gt; +=C2=A0 return (((grub_uint32_t) ch) &amp; 0x1fffffff);<br>
<br>
I do not have experience with hardware but that does not look right.<br>
Either this chunk breaks existing hardware or this part was not needed<br>
in the first place. I suspect the former because later you re-add the<br>
same code in subsequent patch.<br></blockquote><div><br></div><div>I think =
this is a old mistake that caused grub on loongson3 broken. The dma chunk a=
ddress (ch &amp; 0x1fffffff) is physical address. and it or 0x80000000 is c=
ached virtual address.<br><br></div><div>My next subsequent patch fixed gru=
b_dma_get_virt (not grub_dma_get_phys) function,=C2=A0 because the Loongson=
 3B has a dma cached coherent issue, just only access memory by uncached fo=
r dma. so i add a grub_dma_coherent flag to control grub_dma_get_virt retur=
n cached virtual address or uncached.<br></div><div>=C2=A0<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1p=
x solid rgb(204,204,204);padding-left:1ex">
<br>
This makes it hard to bisect later as it leaves some commits in<br>
non-functional state.<br>
<br>
Could you please rearrange your patches so that they do not impact<br>
existing platforms?<br>
</blockquote></div><br></div><div class=3D"gmail_extra">I have tested on Lo=
ongson 2F and Loongson 3A, 3B platforms. I have not tested on qemu mips, an=
d i will do that next. thanks!<br clear=3D"all"></div><div class=3D"gmail_e=
xtra"><br>-- <br><div class=3D"gmail_signature">Best regards!<br>Heiher<br>=
<a href=3D"http://hev.cc" target=3D"_blank">http://hev.cc</a></div>
</div></div></div></div>

--047d7bae426c42f023051850beeb--

