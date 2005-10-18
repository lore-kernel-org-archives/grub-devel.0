Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERu9b-0004MC-4t
	for mharc-grub-devel@gnu.org; Tue, 18 Oct 2005 12:17:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERu9Z-0004M3-Ru
	for grub-devel@gnu.org; Tue, 18 Oct 2005 12:17:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERu9Y-0004Lr-9K
	for grub-devel@gnu.org; Tue, 18 Oct 2005 12:17:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERu9Y-0004Lo-4d
	for grub-devel@gnu.org; Tue, 18 Oct 2005 12:17:28 -0400
Received: from [62.243.165.91] (helo=xayide.jones.dk)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1ERu9X-0007iV-Rr
	for grub-devel@gnu.org; Tue, 18 Oct 2005 12:17:28 -0400
Received: from localhost (localhost [127.0.0.1])
	by xayide.jones.dk (Postfix) with ESMTP id 9EF5511D175
	for <grub-devel@gnu.org>; Tue, 18 Oct 2005 18:17:22 +0200 (CEST)
Received: from xayide.jones.dk ([127.0.0.1])
	by localhost (xayide.jones.dk [127.0.0.1]) (amavisd-new, port 10024)
	with SMTP id 00668-03 for <grub-devel@gnu.org>;
	Tue, 18 Oct 2005 18:17:17 +0200 (CEST)
Received: from localhost.localdomain (unknown [192.168.102.231])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by xayide.jones.dk (Postfix) with ESMTP id 3768111D16F
	for <grub-devel@gnu.org>; Tue, 18 Oct 2005 18:17:17 +0200 (CEST)
Received: from auryn.jones.dk (auryn.jones.dk [127.0.0.1])
	by localhost.localdomain (Postfix) with SMTP id 2AB8E3399E
	for <grub-devel@gnu.org>; Tue, 18 Oct 2005 18:17:40 +0200 (CEST)
Date: Tue, 18 Oct 2005 18:17:38 +0200
From: Jonas Smedegaard <dr@jones.dk>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <20051018181738.3c7e11a6.dr@jones.dk>
In-Reply-To: <87ach6hkxv.fsf@student.han.nl>
References: <20051018133821.987E39000B@www.strato-webmail.de>
	<87ach6hkxv.fsf@student.han.nl>
Organization: Spiff ApS
X-Mailer: Sylpheed version 2.0.1 (GTK+ 2.6.10; powerpc-unknown-linux-gnu)
X-Face: yvw#o~hz'%$; u|iUBohl)T/ow@lBXi/j&/v4H;
	'#{E\]pJHQsA0!FKs"='cNj!x=\]NiEsi
	PWi#:wS|bY F]0)w+?QXNQi={<6HVU5(98,?_#=d!$YOQ"9Vc%Ax-!?lWZUMj7y}m
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by amavisd-new-20030616-p10 (Debian) at jones.dk
Subject: Re: USB kernel driver
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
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
X-List-Received-Date: Tue, 18 Oct 2005 16:17:30 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On Tue, 18 Oct 2005 18:03:08 +0200
Marco Gerards <metgerards@student.han.nl> wrote:

> jochen@mades.net writes:
>=20
> Hi,
>=20
> > can somebody tell me if it is possible to integrate an USB kernel
> > driver (f. ex. linux-2.6.0\drivers\usb) into GRUB2 to access USB
> > devices?
> >
> > If possible, it would be great if somebody could tell me what basic
> > steps I have to do.
>=20
> I don't think it is possible.  Linux has multitasking, interrupt
> handing, a drive framework including the required bus drives, etc.
>=20
> For GRUB we have to write our own drivers, I think.  And besides that,
> I don't think it is nice to maintain the glue code.

How about borrowing from etherboot?

NIC drivers were borrowed from there in the past - is that (gonna be)
the case with v2 as well?

Perhaps it would be relevant to share some of their work on getting USB
NICs to work as well?


 - Jonas

- --=20
* Jonas Smedegaard - idealist og Internet-arkitekt
* Tlf.: +45 40843136  Website: http://dr.jones.dk/

 - Enden er n=E6r: http://www.shibumi.org/eoti.htm
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQFDVSAin7DbMsAkQLgRAutLAJwP6TOt1IXko+Wwpbgq6JJkWQUcyQCeJbwt
c4JSgl+lZlSrIy7CEr7NWeE=3D
=3Dj+0y
-----END PGP SIGNATURE-----


