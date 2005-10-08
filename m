Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EOEFq-00024Y-0C
	for mharc-grub-devel@gnu.org; Sat, 08 Oct 2005 08:56:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EOEFo-00023c-3u
	for grub-devel@gnu.org; Sat, 08 Oct 2005 08:56:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EOEFm-00022e-2X
	for grub-devel@gnu.org; Sat, 08 Oct 2005 08:56:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EOEFk-00022T-V6
	for grub-devel@gnu.org; Sat, 08 Oct 2005 08:56:41 -0400
Received: from [62.243.165.91] (helo=xayide.jones.dk)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EOEFl-0002mq-4f
	for grub-devel@gnu.org; Sat, 08 Oct 2005 08:56:41 -0400
Received: from localhost (localhost [127.0.0.1])
	by xayide.jones.dk (Postfix) with ESMTP id D83F611D157
	for <grub-devel@gnu.org>; Sat,  8 Oct 2005 14:56:37 +0200 (CEST)
Received: from xayide.jones.dk ([127.0.0.1])
	by localhost (xayide.jones.dk [127.0.0.1]) (amavisd-new, port 10024)
	with SMTP id 11877-03 for <grub-devel@gnu.org>;
	Sat, 8 Oct 2005 14:56:30 +0200 (CEST)
Received: from localhost.localdomain (unknown [192.168.102.231])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by xayide.jones.dk (Postfix) with ESMTP id 085C411D120
	for <grub-devel@gnu.org>; Sat,  8 Oct 2005 14:56:29 +0200 (CEST)
Received: from auryn.jones.dk (auryn.jones.dk [127.0.0.1])
	by localhost.localdomain (Postfix) with SMTP id 9F0923341B
	for <grub-devel@gnu.org>; Sat,  8 Oct 2005 14:56:34 +0200 (CEST)
Date: Sat, 8 Oct 2005 14:56:33 +0200
From: Jonas Smedegaard <dr@jones.dk>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Message-Id: <20051008145633.6227adf0.dr@jones.dk>
Organization: Spiff ApS
X-Mailer: Sylpheed version 2.0.1 (GTK+ 2.6.10; powerpc-unknown-linux-gnu)
X-Face: yvw#o~hz'%$; u|iUBohl)T/ow@lBXi/j&/v4H;
	'#{E\]pJHQsA0!FKs"='cNj!x=\]NiEsi
	PWi#:wS|bY F]0)w+?QXNQi={<6HVU5(98,?_#=d!$YOQ"9Vc%Ax-!?lWZUMj7y}m
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by amavisd-new-20030616-p10 (Debian) at jones.dk
Subject: grubof not installed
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
X-List-Received-Date: Sat, 08 Oct 2005 12:56:44 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Hi,

It seems the make install target forgets to install grub itself for
powerpc.

I have made a patch here that I believe is sane:
http://debian.jones.dk/auryn/pool/sid-jones/grub2/debian/patches/02_insta=
ll_grub_itself_too.patch


Regards,

 - Jonas

- --=20
* Jonas Smedegaard - idealist og Internet-arkitekt
* Tlf.: +45 40843136  Website: http://dr.jones.dk/

 - Enden er n=E6r: http://www.shibumi.org/eoti.htm
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQFDR8IBn7DbMsAkQLgRAl2CAKCg5yOvxh1NmDiFY20GeKLvt1BEZQCfYDJI
X5vWHCN82Oz6+NBQU/LRXNQ=3D
=3D4xEN
-----END PGP SIGNATURE-----


