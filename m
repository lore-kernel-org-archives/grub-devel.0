Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EOCGL-0001sv-FR
	for mharc-grub-devel@gnu.org; Sat, 08 Oct 2005 06:49:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EOC79-0008BK-7l
	for grub-devel@gnu.org; Sat, 08 Oct 2005 06:39:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EOBzo-0005ve-RG
	for grub-devel@gnu.org; Sat, 08 Oct 2005 06:32:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EOBzG-0005ev-E3
	for grub-devel@gnu.org; Sat, 08 Oct 2005 06:31:30 -0400
Received: from [62.243.165.91] (helo=xayide.jones.dk)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EOBzF-0002Cl-9A
	for grub-devel@gnu.org; Sat, 08 Oct 2005 06:31:30 -0400
Received: from localhost (localhost [127.0.0.1])
	by xayide.jones.dk (Postfix) with ESMTP id A074E11D160
	for <grub-devel@gnu.org>; Sat,  8 Oct 2005 12:31:29 +0200 (CEST)
Received: from xayide.jones.dk ([127.0.0.1])
	by localhost (xayide.jones.dk [127.0.0.1]) (amavisd-new, port 10024)
	with SMTP id 25165-07 for <grub-devel@gnu.org>;
	Sat, 8 Oct 2005 12:31:20 +0200 (CEST)
Received: from localhost.localdomain (unknown [192.168.102.231])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by xayide.jones.dk (Postfix) with ESMTP id 3DC9D11D15D
	for <grub-devel@gnu.org>; Sat,  8 Oct 2005 12:31:20 +0200 (CEST)
Received: from auryn.jones.dk (auryn.jones.dk [127.0.0.1])
	by localhost.localdomain (Postfix) with SMTP id 779B7B9240
	for <grub-devel@gnu.org>; Sat,  8 Oct 2005 12:31:35 +0200 (CEST)
Date: Sat, 8 Oct 2005 12:31:35 +0200
From: Jonas Smedegaard <dr@jones.dk>
To: grub-devel@gnu.org
Message-Id: <20051008123135.29b91d63.dr@jones.dk>
Organization: Spiff ApS
X-Mailer: Sylpheed version 2.0.1 (GTK+ 2.6.10; powerpc-unknown-linux-gnu)
X-Face: yvw#o~hz'%$; u|iUBohl)T/ow@lBXi/j&/v4H;
	'#{E\]pJHQsA0!FKs"='cNj!x=\]NiEsi
	PWi#:wS|bY F]0)w+?QXNQi={<6HVU5(98,?_#=d!$YOQ"9Vc%Ax-!?lWZUMj7y}m
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by amavisd-new-20030616-p10 (Debian) at jones.dk
Subject: affs "misspelled" as xfs in recent CVS commit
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
X-List-Received-Date: Sat, 08 Oct 2005 10:48:45 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Hi,

Grabbed a snapshot of GRUB2 today to test build for Debian on PowerPC,
and discovered what seems to be simple error when enabling the affs
code for powerpc: the affs entries in conf/powerpc*.rmk mentions xfs
instead of affs.

The code compiles fine (with some warnings) if adjusted. I haven't
tried booting the code yet, though (and have no need for AFFS)...


 - Jonas

- --=20
* Jonas Smedegaard - idealist og Internet-arkitekt
* Tlf.: +45 40843136  Website: http://dr.jones.dk/

 - Enden er n=E6r: http://www.shibumi.org/eoti.htm
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQFDR6AHn7DbMsAkQLgRAp+MAJ9nxvfNZZzdfHNeGzbmN5tZ6ZfyUwCfaO/M
qSB0M8Sm94VEM+vE1YRPlJ4=3D
=3DVPCv
-----END PGP SIGNATURE-----


