Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ga6cb-0004y5-RB
	for mharc-grub-devel@gnu.org; Wed, 18 Oct 2006 04:17:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ga6ca-0004ra-04
	for grub-devel@gnu.org; Wed, 18 Oct 2006 04:17:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ga6cX-0004lg-QG
	for grub-devel@gnu.org; Wed, 18 Oct 2006 04:17:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ga6cX-0004lK-LE
	for grub-devel@gnu.org; Wed, 18 Oct 2006 04:17:49 -0400
Received: from [80.24.127.245] (helo=manazas.ensanjose.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1Ga6cX-0007tt-BP
	for grub-devel@gnu.org; Wed, 18 Oct 2006 04:17:49 -0400
Received: from localhost (manazas.ensanjose.net [127.0.0.1])
	by manazas.ensanjose.net (Postfix) with ESMTP id A3A8CD3245
	for <grub-devel@gnu.org>; Wed, 18 Oct 2006 10:17:44 +0200 (CEST)
Received: from manazas.ensanjose.net ([127.0.0.1])
	by localhost (manazas.ensanjose.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 14343-03 for <grub-devel@gnu.org>;
	Wed, 18 Oct 2006 10:17:44 +0200 (CEST)
Received: by manazas.ensanjose.net (Postfix, from userid 33)
	id 59A96D3247; Wed, 18 Oct 2006 10:17:44 +0200 (CEST)
Received: from 193.144.12.226 (SquirrelMail authenticated user adrian15)
	by correo.ensanjose.net with HTTP;
	Wed, 18 Oct 2006 10:17:44 +0200 (CEST)
Message-ID: <56151.193.144.12.226.1161159464.squirrel@correo.ensanjose.net>
Date: Wed, 18 Oct 2006 10:17:44 +0200 (CEST)
From: =?iso-8859-1?Q?Adri=E1n?= <adrian15@raulete.net>
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: search command and usb boot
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
X-List-Received-Date: Wed, 18 Oct 2006 08:17:52 -0000

Objective : To find where the grub2 files are so that I can reinstall or
re-setup grub2 to the mbr.

How to find files? With search command.

1st problem: Search command tyies to find things on: fd0, fd1, cd and
maybe nd. (In a hipotetical super grub2 disk it will find the grub2.cfg
(or whatever file that identifies the grub2 boot) on the cd)

2nd problem: When booting from an usb the usb disk becomes hd0 that means
that grub2 will be ready to reinstall itself to the usb.

Posible solutions:

-except switch: The devices passed to this switch are not searched.
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
search -except=3Dfd0,fd1,nd,cd /boot/grub/grub2.cfg
for usb:
search -except=3Dfd0,fd1,nd,cd,hd0 /boot/grub/grub2.cfg

-hdonly switch :
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
 Only hd* devices are searched.
-usb swith: Equal to hdonly switch but hd0 is not searched.

search -hdonly /boot/grub/grub2.cfg
search -usb /boot/grub/grub2.cfg

-only switch:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
Only the devices passed to this switch are searched.

Booting from cdrom or floppy:
search -only=3Dhd0,hd1,hd2,hd3 /boot/grub/grub2.cfg
Booting from usb:
search -only=3Dhd1,hd2,hd3 /boot/grub/grub2.cfg

I have to think which it is the more indicated for me... but which one of
the forms do you like the most?

Maybe we should address the problem about grub2 files being the same at
the rescue disk and the installed disk... in another way? Propose your
solution.


adrian15


