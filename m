Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BYm6t-0008FP-6q
	for mharc-grub-devel@gnu.org; Fri, 11 Jun 2004 09:30:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BYm6s-0008E8-2L
	for grub-devel@gnu.org; Fri, 11 Jun 2004 09:30:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BYm6p-0008DE-O9
	for grub-devel@gnu.org; Fri, 11 Jun 2004 09:30:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BYm6p-0008Ct-7m
	for grub-devel@gnu.org; Fri, 11 Jun 2004 09:30:15 -0400
Received: from [193.77.5.150] (helo=guardian.hermes.si)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BYm63-0003Cs-U3
	for grub-devel@gnu.org; Fri, 11 Jun 2004 09:29:28 -0400
Received: from primus.hermes.si (primus.hermes.si [193.77.5.98])
	by guardian.hermes.si (8.9.3/8.9.3) with ESMTP id PAA29813
	for <grub-devel@gnu.org>; Fri, 11 Jun 2004 15:29:25 +0200 (METDST)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by primus.hermes.si (Postfix) with ESMTP id CBE8673C6B
	for <grub-devel@gnu.org>; Fri, 11 Jun 2004 15:29:23 +0200 (CEST)
Received: from primus.hermes.si ([127.0.0.1])
	by localhost (primus.hermes.si [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 15167-07 for <grub-devel@gnu.org>;
	Fri, 11 Jun 2004 15:29:23 +0200 (CEST)
Received: from piramida.hermes.si (piramida.hermes.si [10.49.197.3])
	by primus.hermes.si (Postfix) with ESMTP id 9986973C6A
	for <grub-devel@gnu.org>; Fri, 11 Jun 2004 15:29:23 +0200 (CEST)
Received: by piramida.hermes.si with Internet Mail Service (5.5.2657.72)
	id <MT4R72LY>; Fri, 11 Jun 2004 15:29:24 +0200
Message-ID: <600B91D5E4B8D211A58C00902724252C01BC06C0@piramida.hermes.si>
From: David Balazic <david.balazic@hermes.si>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Fri, 11 Jun 2004 15:29:23 +0200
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
X-List-Received-Date: Fri, 11 Jun 2004 13:30:18 -0000

> P@draigBrady.com wrote :
> David Balazic wrote:
> > Hi!
> >=20
> > I found no other place, so I'll ask here.
> >=20
> > I have a problem booting linux with grub ( v 0.9.something ).
> >=20
> > I use the commands ( in the grub shell that boots from my HD ):
> > root (hd0,0)
> > kernel /vmlinuz-2.6.xxx ro root=3Ddev/hda2
> > initrd /initrd-2.xxx
> > boot
> >=20
> > After entering the "boot" command, the screen is cleared and then
> nothing
> > happens for 93 seconds.
> > After that linux boot normally
>=20
> grub spends ages probing the actual physical devices to use
>=20
What probing ?
I specified (hd0) and it also worked ( can access and read files form =
disk
).
Why would it probe, especially after it already loaded everything.

> if you don't specify a device map. Try doing this first:
>=20
> device (hd0) /dev/hda
>=20
Will try.

> You may also have to specify a geometry?
>=20
> P=E1draig.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>=20


