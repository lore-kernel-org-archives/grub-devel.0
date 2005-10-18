Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERuWO-0002Se-CM
	for mharc-grub-devel@gnu.org; Tue, 18 Oct 2005 12:41:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERuWM-0002SI-R3
	for grub-devel@gnu.org; Tue, 18 Oct 2005 12:41:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERuWK-0002Rn-4e
	for grub-devel@gnu.org; Tue, 18 Oct 2005 12:41:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERuWK-0002Rk-0x
	for grub-devel@gnu.org; Tue, 18 Oct 2005 12:41:00 -0400
Received: from [62.243.165.91] (helo=xayide.jones.dk)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1ERuWG-0000yr-Sm
	for grub-devel@gnu.org; Tue, 18 Oct 2005 12:40:59 -0400
Received: from localhost (localhost [127.0.0.1])
	by xayide.jones.dk (Postfix) with ESMTP id F1A2711D169
	for <grub-devel@gnu.org>; Tue, 18 Oct 2005 18:40:44 +0200 (CEST)
Received: from xayide.jones.dk ([127.0.0.1])
	by localhost (xayide.jones.dk [127.0.0.1]) (amavisd-new, port 10024)
	with SMTP id 01825-09 for <grub-devel@gnu.org>;
	Tue, 18 Oct 2005 18:40:34 +0200 (CEST)
Received: from localhost.localdomain (unknown [192.168.102.231])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by xayide.jones.dk (Postfix) with ESMTP id 3FE1511B96E
	for <grub-devel@gnu.org>; Tue, 18 Oct 2005 18:40:34 +0200 (CEST)
Received: from auryn.jones.dk (auryn.jones.dk [127.0.0.1])
	by localhost.localdomain (Postfix) with SMTP id 0254B3399E
	for <grub-devel@gnu.org>; Tue, 18 Oct 2005 18:40:56 +0200 (CEST)
Date: Tue, 18 Oct 2005 18:40:55 +0200
From: Jonas Smedegaard <dr@jones.dk>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <20051018184055.76b2d0f9.dr@jones.dk>
In-Reply-To: <8764ruhjw6.fsf@student.han.nl>
References: <20051018133821.987E39000B@www.strato-webmail.de>
	<87ach6hkxv.fsf@student.han.nl>
	<20051018181738.3c7e11a6.dr@jones.dk>
	<8764ruhjw6.fsf@student.han.nl>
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
X-List-Received-Date: Tue, 18 Oct 2005 16:41:03 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On Tue, 18 Oct 2005 18:25:45 +0200
Marco Gerards <metgerards@student.han.nl> wrote:

> Jonas Smedegaard <dr@jones.dk> writes:
>=20
> > How about borrowing from etherboot?
> >
> > NIC drivers were borrowed from there in the past - is that (gonna
> > be) the case with v2 as well?
> >
> > Perhaps it would be relevant to share some of their work on getting
> > USB NICs to work as well?
>=20
> Etherboot has USB drivers?  Etherboot is easier because it has to
> function in about the same circumstances as GRUB does.  So that would
> be possible.

Arrh - had a quick look just before but looking again it shows that USB
is only mentioned in a header file of a wireless driver. No support for
USB busses :-(


> I wonder how portable the etherboot drivers are to architectures like
> the PPC and sparc.

Oh yes - that's right :-)


 - Jonas


- --=20
* Jonas Smedegaard - idealist og Internet-arkitekt
* Tlf.: +45 40843136  Website: http://dr.jones.dk/

 - Enden er n=E6r: http://www.shibumi.org/eoti.htm
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQFDVSWXn7DbMsAkQLgRAlE1AJ4n/SW/xFJRJkUBChDkv7OgqH8XYQCggLVG
deLqPtqtrTM/puF+YUeTyyM=3D
=3D2NdX
-----END PGP SIGNATURE-----


