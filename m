Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSaIG-0004Gw-Lx
	for mharc-grub-devel@gnu.org; Wed, 06 Jan 2010 13:07:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSaIE-0004FL-Vu
	for grub-devel@gnu.org; Wed, 06 Jan 2010 13:07:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSaIA-0004AK-NV
	for grub-devel@gnu.org; Wed, 06 Jan 2010 13:07:38 -0500
Received: from [199.232.76.173] (port=57819 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSaIA-0004A9-I5
	for grub-devel@gnu.org; Wed, 06 Jan 2010 13:07:34 -0500
Received: from iona.labri.fr ([147.210.8.143]:54262)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <gregoire.sutre@labri.fr>) id 1NSaIA-0006yj-6F
	for grub-devel@gnu.org; Wed, 06 Jan 2010 13:07:34 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by iona.labri.fr (Postfix) with ESMTP id 0364836B83
	for <grub-devel@gnu.org>; Wed,  6 Jan 2010 19:07:30 +0100 (CET)
X-Virus-Scanned: amavisd-new at labri.fr
Received: from iona.labri.fr ([127.0.0.1])
	by localhost (iona.labri.fr [127.0.0.1]) (amavisd-new, port 10027)
	with LMTP id ioEh+OU52Itx for <grub-devel@gnu.org>;
	Wed,  6 Jan 2010 19:07:29 +0100 (CET)
Received: from [192.168.1.50] (c2433-1-88-160-112-182.fbx.proxad.net
	[88.160.112.182])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by iona.labri.fr (Postfix) with ESMTP id CA86136B81
	for <grub-devel@gnu.org>; Wed,  6 Jan 2010 19:07:29 +0100 (CET)
Message-ID: <4B44D161.8040702@labri.fr>
Date: Wed, 06 Jan 2010 19:07:29 +0100
From: =?ISO-8859-1?Q?Gr=E9goire_Sutre?= <gregoire.sutre@labri.fr>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090707)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Invalid symbol table on NetBSD boot
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 06 Jan 2010 18:07:39 -0000

Hi,

When booting a NetBSD 5.0 (i386 or amd64) kernel with knetbsd (as per
docs/grub.cfg), the first message displayed by the NetBSD kernel is:

[ Kernel symbol table invalid! ]

and after boot, the device /dev/ksyms is not configured.  The same
problem occurs with multiboot instead of knetbsd (for i386 only, as the
NetBSD kernel does not support multiboot on amd64).

However, the system after boot seems to work fine.  This issue
apparently only affects the in-kernel debugger.

A similar problem is mentioned in the archives of the mailing list [1].=20
  I tried to adapt the patch given in [1] to the current trunk, but with=20
no luck.  And the patch focuses on multiboot, so I guess it would not=20
solve the problem with knetbsd.  This stuff is way above my head=20
anyway...  But I'd happy to help by testing :-)

Thanks for your help,

Gr=E9goire

[1] http://lists.gnu.org/archive/html/grub-devel/2008-09/msg00194.html



