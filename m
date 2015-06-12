Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z3NaM-0003M3-54
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2015 07:57:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57584)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z3NaH-0003GH-7T
	for grub-devel@gnu.org; Fri, 12 Jun 2015 07:57:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z3NaA-0003gl-S1
	for grub-devel@gnu.org; Fri, 12 Jun 2015 07:57:17 -0400
Received: from mail-la0-x22e.google.com ([2a00:1450:4010:c03::22e]:33554)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z3NaA-0003gW-KG
	for grub-devel@gnu.org; Fri, 12 Jun 2015 07:57:10 -0400
Received: by lacdj3 with SMTP id dj3so237031lac.0
	for <grub-devel@gnu.org>; Fri, 12 Jun 2015 04:57:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=xbFylYWu4aRv6kn7hbWQrkZ5TRy/fpFoT889oq80ptA=;
	b=Ax7ESHsgLhXxseX149Sca2neMPOqvUtPMNgcI1Dfs9exEPXLN+/qBskypRluE0SWo6
	3xN+ckQOtEQ3T80fbkV13k0wz8ILvw3fFeJ0l+PGLWpq1wYYaw8f5bEGeoPZm1KNu6mg
	XXTJA2WcoReHeHAYTRUXnMOMPMfrcLn+Wobcn12vsvJjahNGpt8Sh6t6CCQZAWLVmZg5
	uU+5xdb1xiLKG2spEEKwV4urkeWlWLAVmf8B3PkqlHH+AzXa1Qo+/4DxlLkOPAkdNHT7
	1/KX+OdZ2fEChu5ox8y/8t1cONpgFXBnQv6+/AvC00eFz8kFFpsxxQkE2ZS+zD2F8eeF
	u/JQ==
X-Received: by 10.153.7.133 with SMTP id dc5mr6743212lad.17.1434110229615;
	Fri, 12 Jun 2015 04:57:09 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	jw8sm794417lbc.39.2015.06.12.04.57.09
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 12 Jun 2015 04:57:09 -0700 (PDT)
Date: Fri, 12 Jun 2015 14:57:08 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Heiher <r@hev.cc>
Subject: Re: [PATCH 1/2] MIPS: Loongson: Add support for Loongson3.
Message-ID: <20150612145708.64143663@opensuse.site>
In-Reply-To: <CAHirt9j_uS7LWZUdN-uN1T6-5baKa4X5svqVhwMLMWoMbcOCDw@mail.gmail.com>
References: <CAHirt9jYngY0wa6hhXTUHffgF07DjxQFu0_Y-GNyJhQz9nt0fg@mail.gmail.com>
	<20150612130207.4708fb9f@opensuse.site>
	<CAHirt9j_uS7LWZUdN-uN1T6-5baKa4X5svqVhwMLMWoMbcOCDw@mail.gmail.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22e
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
X-List-Received-Date: Fri, 12 Jun 2015 11:57:19 -0000

=D0=92 Fri, 12 Jun 2015 19:52:31 +0800
Heiher <r@hev.cc> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Hi,
>=20
> Thanks for reivew.
>=20
> On Fri, Jun 12, 2015 at 6:02 PM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
>=20
> > =D0=92 Mon, 8 Jun 2015 17:25:16 +0800
> > Heiher <r@hev.cc> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >
> > > --- a/grub-core/bus/pci.c
> > > +++ b/grub-core/bus/pci.c
> > > @@ -72,7 +72,7 @@ grub_dma_get_virt (struct grub_pci_dma_chunk *ch)
> > >  grub_uint32_t
> > >  grub_dma_get_phys (struct grub_pci_dma_chunk *ch)
> > >  {
> > > -  return (((grub_uint32_t) ch) & 0x1fffffff) | 0x80000000;
> > > +  return (((grub_uint32_t) ch) & 0x1fffffff);
> >
> > I do not have experience with hardware but that does not look right.
> > Either this chunk breaks existing hardware or this part was not needed
> > in the first place. I suspect the former because later you re-add the
> > same code in subsequent patch.
> >
>=20
> I think this is a old mistake that caused grub on loongson3 broken. The d=
ma
> chunk address (ch & 0x1fffffff) is physical address. and it or 0x80000000
> is cached virtual address.
>=20

So if this is not needed for existing platforms please make it separate
patch to make it obvious and facilitate regression search. Do not hide
it inside additional platform support.

> My next subsequent patch fixed grub_dma_get_virt (not grub_dma_get_phys)
> function,  because the Loongson 3B has a dma cached coherent issue, just
> only access memory by uncached for dma. so i add a grub_dma_coherent flag
> to control grub_dma_get_virt return cached virtual address or uncached.
>=20
>=20
> >
> > This makes it hard to bisect later as it leaves some commits in
> > non-functional state.
> >
> > Could you please rearrange your patches so that they do not impact
> > existing platforms?
> >
>=20
> I have tested on Loongson 2F and Loongson 3A, 3B platforms. I have not
> tested on qemu mips, and i will do that next. thanks!
>=20


