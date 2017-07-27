Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dakmw-0004Wv-Kf
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 11:33:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42252)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dakmt-0004Wa-HR
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:33:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dakms-00011E-BP
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:33:19 -0400
Received: from mail-yw0-x241.google.com ([2607:f8b0:4002:c05::241]:35179)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dakms-00010e-56
	for grub-devel@gnu.org; Thu, 27 Jul 2017 11:33:18 -0400
Received: by mail-yw0-x241.google.com with SMTP id l82so7222638ywc.2
	for <grub-devel@gnu.org>; Thu, 27 Jul 2017 08:33:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=cJRTMbtKF5ETDXHIOttXTxZGJ2dcvOl+RdpyiR75De4=;
	b=S1DsPD1K2e2PYM0ytyKhp8FKaNzS1LG6Mbdmqmt6/QN1Xgs7pM953wKalZEAdFLa4i
	MFZaXJ5D9fFRxvSXslSYo92LGh/O2GaiPxgU+VF64KKCHOGbJfho2Z0qudaO6WIidSAV
	l0aBdqWojOMQZvk6WwErXxg75zUpuqYAh+qJNyU1XB9JmRy2VYE14tNNDMuiYPP2eZD2
	rrdgB0r6U01uAa1YR4zVmmlgTsQthnUxfx1jW54u8R74BsQFA2SQHwFj/x7poI3GY/lR
	ocoIZmuwtZvznDTqp14upiTqOX2zs66Nf08bEm32vlbaKriIBVFLmILpQvq8eI3Iov17
	rQfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=cJRTMbtKF5ETDXHIOttXTxZGJ2dcvOl+RdpyiR75De4=;
	b=Ws1FJ9t9BcwdjzGhhylZu3nmsUQDQIZmPW5hST/37BSzE2PuPN9WhO5kN62mM+APLz
	HwMlZgoWFv5mjb2YUnme0YcS60Vc+9Cl7MRB7276KAyfNc9z08M9udg2zrN12sVNsnw2
	ZToXrQjKkz+4tyJJ4PLmq7mNZ/+ip3vMfsk2hFnQMqgdnKcXeFkgSs/be85bOUuFwMK9
	EeFiIa/cusTYzEosdrDAW9rz1aRW0wylFsOVjCL9XOpBOj9/3OdZo8a+uPi2B7BCbP65
	MIpskYb008yCpJTgFGmZSeckRaUSehMZfmohIiT86i++TBhWIB5pPHHxWO4DQVD6e7zE
	icMA==
X-Gm-Message-State: AIVw113J3LL3QsvlvZxr0f1voKZ/lYG1agHuTwnGZr7qtspVwjVxyZos
	lcNqN1LvdwvorgyIPvAhfsu85DG2u2c9
X-Received: by 10.37.196.130 with SMTP id u124mr3908717ybf.135.1501169597069; 
	Thu, 27 Jul 2017 08:33:17 -0700 (PDT)
MIME-Version: 1.0
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-8-leif.lindholm@linaro.org>
	<20170727152936.GI25491@router-fw-old.local.net-space.pl>
In-Reply-To: <20170727152936.GI25491@router-fw-old.local.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Jul 2017 15:33:06 +0000
Message-ID: <CAEaD8JP3G-P0oEmJJTcdD=xWSvZ0goURujqTDVaNvEAjNhpDnQ@mail.gmail.com>
Subject: Re: [PATCH 7/7] efi: change heap allocation type to
	GRUB_EFI_LOADER_CODE
To: The development of GNU GRUB <grub-devel@gnu.org>, leif.lindholm@linaro.org
Cc: agraf@suse.de, ard.biesheuvel@linaro.org, kraxel@redhat.com, 
	lersek@redhat.com
Content-Type: multipart/alternative; boundary="94eb2c0541f094d60b05554e48f5"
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
X-List-Received-Date: Thu, 27 Jul 2017 15:33:21 -0000

--94eb2c0541f094d60b05554e48f5
Content-Type: text/plain; charset="UTF-8"

On Thu, Jul 27, 2017, 17:30 Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Jun 12, 2017 at 03:53:41PM +0100, Leif Lindholm wrote:
> > With upcoming changes to EDK2, allocations of type EFI_LOADER_DATA may
> > not return regions with execute ability. Since modules are loaded onto
> > the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE in
> > order to permit execution on systems with this feature enabled.
> >
> > Closes: 50420
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/kern/efi/mm.c | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > index 7b1763bc5..f27a48e68 100644
> > --- a/grub-core/kern/efi/mm.c
> > +++ b/grub-core/kern/efi/mm.c
> > @@ -404,7 +404,9 @@ add_memory_regions (grub_efi_memory_descriptor_t
> *memory_map,
> >         pages = required_pages;
> >       }
> >
> > -      addr = grub_efi_allocate_pages (start, pages);
> > +      addr = grub_efi_allocate_pages_real (start, pages,
> > +                                        GRUB_EFI_ALLOCATE_ADDRESS,
> > +                                        GRUB_EFI_LOADER_CODE);
>
> Is it really needed? Is any module exectued in place or does it contain
> code ready to run out of the box?
>
All the modules are loaded to heap

>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c0541f094d60b05554e48f5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Jul 27, 2017, 1=
7:30 Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-spa=
ce.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, Jun 12=
, 2017 at 03:53:41PM +0100, Leif Lindholm wrote:<br>
&gt; With upcoming changes to EDK2, allocations of type EFI_LOADER_DATA may=
<br>
&gt; not return regions with execute ability. Since modules are loaded onto=
<br>
&gt; the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE in<b=
r>
&gt; order to permit execution on systems with this feature enabled.<br>
&gt;<br>
&gt; Closes: 50420<br>
&gt;<br>
&gt; Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linar=
o.org" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/kern/efi/mm.c | 4 +++-<br>
&gt;=C2=A0 1 file changed, 3 insertions(+), 1 deletion(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
&gt; index 7b1763bc5..f27a48e68 100644<br>
&gt; --- a/grub-core/kern/efi/mm.c<br>
&gt; +++ b/grub-core/kern/efi/mm.c<br>
&gt; @@ -404,7 +404,9 @@ add_memory_regions (grub_efi_memory_descriptor_t *=
memory_map,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pages =3D required_pages;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 addr =3D grub_efi_allocate_pages (start, pages);=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 addr =3D grub_efi_allocate_pages_real (start, pa=
ges,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB=
_EFI_ALLOCATE_ADDRESS,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB=
_EFI_LOADER_CODE);<br>
<br>
Is it really needed? Is any module exectued in place or does it contain<br>
code ready to run out of the box?<br></blockquote></div><div>All the module=
s are loaded to heap</div><div class=3D"gmail_quote"><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">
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

--94eb2c0541f094d60b05554e48f5--

