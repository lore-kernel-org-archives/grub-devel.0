Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YyasQ-0005eS-Vx
	for mharc-grub-devel@gnu.org; Sat, 30 May 2015 03:08:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46992)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YyasO-0005ad-D3
	for grub-devel@gnu.org; Sat, 30 May 2015 03:08:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YyasL-0000Dk-4z
	for grub-devel@gnu.org; Sat, 30 May 2015 03:08:12 -0400
Received: from mail-la0-x233.google.com ([2a00:1450:4010:c03::233]:34178)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YyasK-0000De-Si
	for grub-devel@gnu.org; Sat, 30 May 2015 03:08:09 -0400
Received: by laat2 with SMTP id t2so70046996laa.1
	for <grub-devel@gnu.org>; Sat, 30 May 2015 00:08:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=9C/B8QqYM16woTjAaxt7+yWAmtwRvvzIt6nTl3xSj78=;
	b=lZ/ugkD5rZ+IWdqCL1zt/IWV2ye9Ivr/Ryh7GN1rjT2IXc4hFEXVsf9WZOOj0bt61/
	IH3EEdnIOpkZNgct2aaCYIPxVt57HOwF/2yaWEhsrUdf2+QgwtJGjtn7aZ1H5/QsZq+S
	mjyhrFGT3z2YUpBtnVFxKoHwTnIIfgOFlTku23HQ87HLR8RWWeY1CsSiRWSThY3P6WT8
	MsUqL0JND1fH9xNA3S2kn1QRXZfUzJK7u2WINyV7q0stVaLC+Getq0SltMIyj+OrJrNj
	/arfes2tQx9z0MtJRGd5UBfO8V0lb6fHaKhKOqAxE/7BpA96E3eB9Js/rLuwuEID5sIe
	zCdg==
X-Received: by 10.112.163.168 with SMTP id yj8mr11651648lbb.36.1432969687948; 
	Sat, 30 May 2015 00:08:07 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	c5sm2096774lac.15.2015.05.30.00.08.07
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 30 May 2015 00:08:07 -0700 (PDT)
Date: Sat, 30 May 2015 10:08:06 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
Subject: Re: [PATCH] Correct spelling of *scheduled*
Message-ID: <20150530100806.7fae1167@opensuse.site>
In-Reply-To: <CAO_2OxXdB8Ns7a70rq+8UQ67s4rvg7Ai4WWBn5Syjh87YcNNUA@mail.gmail.com>
References: <1432541604.4719.23.camel@users.sourceforge.net>
	<CAO_2OxXdB8Ns7a70rq+8UQ67s4rvg7Ai4WWBn5Syjh87YcNNUA@mail.gmail.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::233
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Paul Menzel <paulepanter@users.sourceforge.net>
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
X-List-Received-Date: Sat, 30 May 2015 07:08:13 -0000


applied both. Thanks!

=D0=92 Mon, 25 May 2015 10:59:52 -0500
"richardvoigt@gmail.com" <richardvoigt@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:

> In the same line of the comment, "miscellaneous" is also spelled
> incorrectly.
>=20
> On Mon, May 25, 2015 at 3:13 AM, Paul Menzel <
> paulepanter@users.sourceforge.net> wrote:
>=20
> > Date: Sun, 24 May 2015 23:27:46 +0200
> >
> > Run the command below
> >
> >         $ git grep -l schedulded | xargs sed -i 's/schedulded/scheduled=
/g'
> >
> > and revert the change in `ChangeLog-2015`.
> > ---
> >  gentpl.py             | 2 +-
> >  grub-core/disk/ahci.c | 2 +-
> >  2 files changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/gentpl.py b/gentpl.py
> > index f177883..b0ef79f 100644
> > --- a/gentpl.py
> > +++ b/gentpl.py
> > @@ -82,7 +82,7 @@ GROUPS["softdiv"] =3D GROUPS["arm"] + ["ia64_efi"]
> >  GROUPS["no_softdiv"]   =3D GRUB_PLATFORMS[:]
> >  for i in GROUPS["softdiv"]: GROUPS["no_softdiv"].remove(i)
> >
> > -# Miscelaneous groups schedulded to disappear in future
> > +# Miscelaneous groups scheduled to disappear in future
> >  GROUPS["i386_coreboot_multiboot_qemu"] =3D ["i386_coreboot",
> > "i386_multiboot", "i386_qemu"]
> >  GROUPS["nopc"] =3D GRUB_PLATFORMS[:]; GROUPS["nopc"].remove("i386_pc")
> >
> > diff --git a/grub-core/disk/ahci.c b/grub-core/disk/ahci.c
> > index 7f75724..4e8619c 100644
> > --- a/grub-core/disk/ahci.c
> > +++ b/grub-core/disk/ahci.c
> > @@ -1002,7 +1002,7 @@ grub_ahci_readwrite_real (struct grub_ahci_device
> > *dev,
> >    if (parms->write)
> >      grub_memcpy ((char *) grub_dma_get_virt (bufc), parms->buffer,
> > parms->size);
> >
> > -  grub_dprintf ("ahci", "AHCI command schedulded\n");
> > +  grub_dprintf ("ahci", "AHCI command scheduled\n");
> >    grub_dprintf ("ahci", "AHCI tfd =3D %x\n",
> >                 dev->hba->ports[dev->port].task_file_data);
> >    grub_dprintf ("ahci", "AHCI inten =3D %x\n",
> > --
> > 2.1.4
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >


