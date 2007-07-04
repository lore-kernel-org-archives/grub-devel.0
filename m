Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I5wnP-0007nb-ER
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2007 00:48:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I5wnN-0007mg-8F
	for grub-devel@gnu.org; Wed, 04 Jul 2007 00:48:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I5wnK-0007kt-BP
	for grub-devel@gnu.org; Wed, 04 Jul 2007 00:48:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I5wnK-0007ki-6R
	for grub-devel@gnu.org; Wed, 04 Jul 2007 00:48:50 -0400
Received: from mail.blastwave.org ([147.87.98.10])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <dclarke@blastwave.org>) id 1I5wnJ-0002gi-9G
	for grub-devel@gnu.org; Wed, 04 Jul 2007 00:48:49 -0400
Received: from localhost (localhost [127.0.0.1])
	by mail.blastwave.org (Postfix) with ESMTP id 53CD9F929
	for <grub-devel@gnu.org>; Wed,  4 Jul 2007 06:48:47 +0200 (MEST)
X-Virus-Scanned: amavisd-new at blastwave.org
Received: from mail.blastwave.org ([127.0.0.1])
	by localhost (enterprise.blastwave.org [127.0.0.1]) (amavisd-new,
	port 10024) with LMTP id YdxWWgTyPRz7 for <grub-devel@gnu.org>;
	Wed,  4 Jul 2007 06:48:42 +0200 (MEST)
Received: by mail.blastwave.org (Postfix, from userid 80)
	id 72DAAF8B7; Wed,  4 Jul 2007 06:48:42 +0200 (MEST)
Received: from 72.39.216.186 (SquirrelMail authenticated user dclarke)
	by mail.blastwave.org with HTTP; Wed, 4 Jul 2007 00:48:42 -0400 (EDT)
Message-ID: <35739.72.39.216.186.1183524522.squirrel@mail.blastwave.org>
Date: Wed, 4 Jul 2007 00:48:42 -0400 (EDT)
From: "Dennis Clarke" <dclarke@blastwave.org>
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.8
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: Solaris 9
Subject: can not get GRUB2 to work via serial ttya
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
X-List-Received-Date: Wed, 04 Jul 2007 04:48:54 -0000



----------------------------- Original Message --------------------------=
---
Subject: can not get GRUB2 to work via serial ttya
From:    "Dennis Clarke" <dclarke@blastwave.org>
Date:    Wed, July 4, 2007 00:28
To:      grub-devel@gnu.org
-------------------------------------------------------------------------=
---


I have a DEC VT100 term connected to the ttya port of my test x86 unit.
I can use GRUB legacy ( booted via pxeboot ) to load my core.img thus :

  http://www.blastwave.org/dclarke/grub2/03_Jul_2007/vt100.jpg

That was loaded from the first ext2 filesystem on a USB Kingston thumb dr=
ive.

GRUB2 then boots and I see it on my monitor on the same machine :

http://www.blastwave.org/dclarke/grub2/03_Jul_2007/grub2_002.jpg

Note that the grub.cfg seems to be ignored because nothign is listed
in the menu.

I specified both serial and terminal in the grub.cfg but this seems to
have no effect.

The modules loaded are thus :
http://www.blastwave.org/dclarke/grub2/03_Jul_2007/grub2_001.jpg

Note that despite having the UFS module I can not recognize the UFS
filesystem on the hard disk :

http://www.blastwave.org/dclarke/grub2/03_Jul_2007/grub2_000.jpg

Solaris Nevada is installed on that local hard disk but GRUB2 seems unabl=
e
to see this.

What is required to read that UFS filesystem correctly?  The GRUB legacy
bootloader provided with Solaris Nevada seems very able to read UFS
filesystems but GRUB2 currently does not.  Or is the partition table
format a potential issue here?

One problem at a time I suppose .. what is the trick to get the serial tt=
ya
port to work as opoposed to needing a monitor connected ?

Dennis


