Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BYn4T-0005CJ-MX
	for mharc-grub-devel@gnu.org; Fri, 11 Jun 2004 10:31:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BYn4R-0005Bo-Vu
	for grub-devel@gnu.org; Fri, 11 Jun 2004 10:31:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BYn4P-0005AX-Tc
	for grub-devel@gnu.org; Fri, 11 Jun 2004 10:31:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BYn4P-0005AU-RU
	for grub-devel@gnu.org; Fri, 11 Jun 2004 10:31:49 -0400
Received: from [193.77.5.150] (helo=guardian.hermes.si)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BYn2q-0001h7-1a
	for grub-devel@gnu.org; Fri, 11 Jun 2004 10:30:12 -0400
Received: from primus.hermes.si (primus.hermes.si [193.77.5.98])
	by guardian.hermes.si (8.9.3/8.9.3) with ESMTP id QAA05801
	for <grub-devel@gnu.org>; Fri, 11 Jun 2004 16:30:10 +0200 (METDST)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by primus.hermes.si (Postfix) with ESMTP id 07A5973C6A
	for <grub-devel@gnu.org>; Fri, 11 Jun 2004 16:30:09 +0200 (CEST)
Received: from primus.hermes.si ([127.0.0.1])
	by localhost (primus.hermes.si [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 17631-09 for <grub-devel@gnu.org>;
	Fri, 11 Jun 2004 16:30:08 +0200 (CEST)
Received: from piramida.hermes.si (piramida.hermes.si [10.49.197.3])
	by primus.hermes.si (Postfix) with ESMTP id B709173C68
	for <grub-devel@gnu.org>; Fri, 11 Jun 2004 16:30:08 +0200 (CEST)
Received: by piramida.hermes.si with Internet Mail Service (5.5.2657.72)
	id <MT4R72TP>; Fri, 11 Jun 2004 16:30:09 +0200
Message-ID: <600B91D5E4B8D211A58C00902724252C01BC06C3@piramida.hermes.si>
From: David Balazic <david.balazic@hermes.si>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Fri, 11 Jun 2004 16:30:09 +0200
MIME-Version: 1.0
X-Mailer: Internet Mail Service (5.5.2657.72)
Content-Type: text/plain;
	charset="ISO-8859-2"
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by amavisd-new at hermes.si (internal)
Subject: RE: Grub 1 troubleshooting, linux boot delayed problem
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 11 Jun 2004 14:31:52 -0000

> Yoshinori K. Okuji[SMTP:okuji@enbug.org] wrote :
>=20
> Your question is irrevalent with this list. Read the manual and/or =
the=20
> web site for information on where to use.
What do you mean by "where to use" ?
I found nothing useful on the web site. I also read the manual and =
found
nothing
useful. I will read the source code as next, but I hoped someone can =
give
some hints
here first ...

> ... Why do people send questions to this list again and again? Is it =
so=20
> unclear?
Because there is no other resource listed on the GRUB home page. Or =
should I
post
to the bug-grub list ?

> Okuji
>=20
> On Friday 11 June 2004 10:48, David Balazic wrote:
> > Hi!
> >
> > I found no other place, so I'll ask here.
> >
> > I have a problem booting linux with grub ( v 0.9.something ).
> >
> > I use the commands ( in the grub shell that boots from my HD ):
> > root (hd0,0)
> > kernel /vmlinuz-2.6.xxx ro root=3Ddev/hda2
> > initrd /initrd-2.xxx
> > boot
> >
> > After entering the "boot" command, the screen is cleared and then
> > nothing happens for 93 seconds.
> > After that linux boot normally ( beginning with the message
> > "Uncompressing linux..." and so on ).
> > If I trim the kernel command line to only "kernel /vmlinuz-2.6.xxx
> > ro" , then the delay is 10 seconds.
> >
> > If I change the operating mode of the IDE adapter in BIOS to RAID,
> > then the delay is infinite ( I waited
> > 8 hours ). Note that GRUB still loads andit can browse and "cat"
> > files on the disk, so it is not a disk
> > access problem.
> >
> > Can someone tell me how to find out what GRUB is doing after the
> > "boot" command ?
> > I tried to run "debug on" first, but it makes no change at all.
> >
> > Maybe this is a linux kernel problem.
> >
> > Any help appreciated !
> >
> > Regards,
> > David Bala=BEic
> >
> > P.S.: It is a Fedora Core 2 system, the exact version numbers are
> > grub-0.94-5 , kernel-2.6.5-1.358
> >
> > P.P.S.: I know this is Red Hat related, but my question is general =
:
> > What is happening between
> > the GRUB "boot" command and linux printing "Uncompressing linux..." =
?
> > =
---------------------------------------------------------------------
> >------- -----------
> > http://noepatents.org/           Innovation, not litigation !
> > ---
> > David Balazic                      mailto:david.balazic@hermes.si
> > HERMES Softlab                 http://www.hermes-softlab.com
> > Zagrebska cesta 104            Phone: +386 2 450 8851
> > SI-2000 Maribor
> > Slovenija
> > =
---------------------------------------------------------------------
> >------- -----------
> > "Be excellent to each other." -
> > Bill S. Preston, Esq. & "Ted" Theodore Logan
> > =
---------------------------------------------------------------------
> >------- -----------
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>=20


