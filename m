Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YwxRL-0003f4-Gm
	for mharc-grub-devel@gnu.org; Mon, 25 May 2015 14:49:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54088)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YwxRI-0003cN-GG
	for grub-devel@gnu.org; Mon, 25 May 2015 14:49:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YwxRH-0004FJ-1W
	for grub-devel@gnu.org; Mon, 25 May 2015 14:49:28 -0400
Received: from mail-wi0-x22e.google.com ([2a00:1450:400c:c05::22e]:34313)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YwxRG-0004FB-G9
	for grub-devel@gnu.org; Mon, 25 May 2015 14:49:26 -0400
Received: by wicmc15 with SMTP id mc15so46528730wic.1
	for <grub-devel@gnu.org>; Mon, 25 May 2015 11:49:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=RVYuri7MztHageMsbrn/eMHdeYqVe3fc1CvlkOoptAM=;
	b=WqN0Kitaunjz7HQodT/4NczX1l55J3XeJFuJdlfLWiKHtzRzUyVWbqhytTYtWzVkle
	c73B+7uW/3c9zc5qQLmx18neyjP+dE/meivXcPp9+Urq00mnE/EDw20fz49StAWHhchk
	g4fIHj7LaiYMYCp7kYZHcNpqvekesfZxu0xD9DI2L4C/AO1sMFQe30RdVfqSeBeR3l1y
	OVX21fQk66X2/xruI/F+L+l0jQsB7k5bpU3uf5K5DGjgLkfHzy9H1BNK3NDRdutX5LUI
	Fa5xa05pTg/rzFTJlF6Eg2aKVZVas9pyOVB4FupJnbqF/q+rzEua0eVBvms6qnSA6RUX
	CHGA==
MIME-Version: 1.0
X-Received: by 10.194.59.79 with SMTP id x15mr24718515wjq.81.1432579765135;
	Mon, 25 May 2015 11:49:25 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 25 May 2015 11:49:24 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 25 May 2015 11:49:24 -0700 (PDT)
In-Reply-To: <20150524215153.2d3ec877@opensuse.site>
References: <1432451020.3711.13.camel@users.sourceforge.net>
	<20150524131559.5cd2fe94@opensuse.site>
	<1432470628.2492.1.camel@users.sourceforge.net>
	<20150524212339.6bb1cac0@opensuse.site>
	<1432492437.3663.2.camel@users.sourceforge.net>
	<20150524215153.2d3ec877@opensuse.site>
Date: Mon, 25 May 2015 20:49:24 +0200
Message-ID: <CAEaD8JNG8fPe1=FEz8khXyN0MFDTg8=YNfX6Um-wQ9CTYmBr7w@mail.gmail.com>
Subject: Re: disk/ahci: Unaligned pointer with old commit as coreboot payload
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b8737ae036f180516ec78a8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22e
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
X-List-Received-Date: Mon, 25 May 2015 18:49:30 -0000

--047d7b8737ae036f180516ec78a8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Those are not even compiled on coreboot. Unaligned pointer is bad free or
memory corruption
Le 24 mai 2015 20:52, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9crit=
 :

> =D0=92 Sun, 24 May 2015 20:33:57 +0200
> Paul Menzel <paulepanter@users.sourceforge.net> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>
> > Dear Andrei,
> >
> >
> > Am Sonntag, den 24.05.2015, 21:23 +0300 schrieb Andrei Borzenkov:
> > > =D0=92 Sun, 24 May 2015 14:30:28 +0200 Paul Menzel =D0=BF=D0=B8=D1=88=
=D0=B5=D1=82:
> >
> > > > Am Sonntag, den 24.05.2015, 13:15 +0300 schrieb Andrei Borzenkov:
> > > > > =D0=92 Sun, 24 May 2015 09:03:40 +0200 Paul Menzel =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
> > > > >
> > > > > > further trying to bisect the AHCI regression on, that the GRUB
> payload
> > > > > > does not detect the AHCI drive [1], I tried to build GRUB from
> commits
> > > > > > changing `grub-core/disk/ahci.c`, I built commit dc2a6c8b
> (Improve AHCI
> > > > > > detection and command issuing.), but it it fails to boot with
> > > > > >
> > > > > >         Unaligned pointer =E2=80=A6
> > > > > >         Aborted.
> > > > > >
> > > > > > The same happens, when I just checkout that revision for
> `ahci.c` and
> > > > > > leave the rest as is.
> > > > > >
> > > > > >         $ git checkout dc2a6c8b0e3dfe3bce78dbe0febcd9d4d9038411
> -- grub-core/disk/ahci.c
> > > > > >         $ ./autogen.sh
> > > > > >         $ ./configure --with-plattform=3Dcoreboot
> > > > > >         $ make -j
> > > > > >         $ make default_payload.elf
> > > > > >
> > > > > > I=E2=80=99ll attach that version of `ahci.c` to this message. D=
o you see
> what
> > > > > > could be causing that unaligned pointer?
> > > > > >
> > > > >
> > > > > It is not clear - do you mean that this specific revision has thi=
s
> > > > > problem and others not? Or that this problem happens since this
> > > > > revision?
> > > >
> > > > It=E2=80=99s happening whenever `ahci.c` from commit dc2a6c8b is us=
ed (with
> > > > commit dc2a6c8b and master).
> > >
> > > It does not really answer my question - do you get this unaligned
> access
> > > with current master?
> >
> > Sorry for the misunderstand. I do *not* get this unaligned access with
> > current master. `ahci.c` was rewritten after commit dc2a6c8b.
> >
>
> In this case my primary suspects would be several PCI accesses that had
> been removed in subsequent commits:
>
> +#ifdef GRUB_MACHINE_QEMU
> +  addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
> +  grub_pci_write_word (addr, 0x107);
> +#endif
> +
>    addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_ADDRESS_REG5);
> +
> +#ifdef GRUB_MACHINE_QEMU
> +  grub_pci_write (addr, 0xf4000000);
> +#endif
>
> Those added lines are not present anymore.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--047d7b8737ae036f180516ec78a8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Those are not even compiled on coreboot. Unaligned pointer i=
s bad free or memory corruption</p>
<div class=3D"gmail_quote">Le=C2=A024 mai 2015 20:52, &quot;Andrei Borzenko=
v&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&=
gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex">=D0=92 Sun, 24 May 2015 20:33:57 +0200<br>
Paul Menzel &lt;<a href=3D"mailto:paulepanter@users.sourceforge.net">paulep=
anter@users.sourceforge.net</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; Dear Andrei,<br>
&gt;<br>
&gt;<br>
&gt; Am Sonntag, den 24.05.2015, 21:23 +0300 schrieb Andrei Borzenkov:<br>
&gt; &gt; =D0=92 Sun, 24 May 2015 14:30:28 +0200 Paul Menzel =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt; &gt; &gt; Am Sonntag, den 24.05.2015, 13:15 +0300 schrieb Andrei Borze=
nkov:<br>
&gt; &gt; &gt; &gt; =D0=92 Sun, 24 May 2015 09:03:40 +0200 Paul Menzel =D0=
=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; further trying to bisect the AHCI regression on, t=
hat the GRUB payload<br>
&gt; &gt; &gt; &gt; &gt; does not detect the AHCI drive [1], I tried to bui=
ld GRUB from commits<br>
&gt; &gt; &gt; &gt; &gt; changing `grub-core/disk/ahci.c`, I built commit d=
c2a6c8b (Improve AHCI<br>
&gt; &gt; &gt; &gt; &gt; detection and command issuing.), but it it fails t=
o boot with<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Unaligned pointer=
 =E2=80=A6<br>
&gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Aborted.<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; The same happens, when I just checkout that revisi=
on for `ahci.c` and<br>
&gt; &gt; &gt; &gt; &gt; leave the rest as is.<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$ git checkout dc=
2a6c8b0e3dfe3bce78dbe0febcd9d4d9038411 -- grub-core/disk/ahci.c<br>
&gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$ ./autogen.sh<br=
>
&gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$ ./configure --w=
ith-plattform=3Dcoreboot<br>
&gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$ make -j<br>
&gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$ make default_pa=
yload.elf<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; I=E2=80=99ll attach that version of `ahci.c` to th=
is message. Do you see what<br>
&gt; &gt; &gt; &gt; &gt; could be causing that unaligned pointer?<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; It is not clear - do you mean that this specific revisi=
on has this<br>
&gt; &gt; &gt; &gt; problem and others not? Or that this problem happens si=
nce this<br>
&gt; &gt; &gt; &gt; revision?<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; It=E2=80=99s happening whenever `ahci.c` from commit dc2a6c8=
b is used (with<br>
&gt; &gt; &gt; commit dc2a6c8b and master).<br>
&gt; &gt;<br>
&gt; &gt; It does not really answer my question - do you get this unaligned=
 access<br>
&gt; &gt; with current master?<br>
&gt;<br>
&gt; Sorry for the misunderstand. I do *not* get this unaligned access with=
<br>
&gt; current master. `ahci.c` was rewritten after commit dc2a6c8b.<br>
&gt;<br>
<br>
In this case my primary suspects would be several PCI accesses that had<br>
been removed in subsequent commits:<br>
<br>
+#ifdef GRUB_MACHINE_QEMU<br>
+=C2=A0 addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);<br>
+=C2=A0 grub_pci_write_word (addr, 0x107);<br>
+#endif<br>
+<br>
=C2=A0 =C2=A0addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_ADDRESS_REG5=
);<br>
+<br>
+#ifdef GRUB_MACHINE_QEMU<br>
+=C2=A0 grub_pci_write (addr, 0xf4000000);<br>
+#endif<br>
<br>
Those added lines are not present anymore.<br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div>

--047d7b8737ae036f180516ec78a8--

