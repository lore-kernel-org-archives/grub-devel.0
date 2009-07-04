Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MN6D7-0008LQ-PF
	for mharc-grub-devel@gnu.org; Sat, 04 Jul 2009 10:27:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MN6D5-0008LC-QE
	for grub-devel@gnu.org; Sat, 04 Jul 2009 10:27:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MN6D1-0008L0-U7
	for grub-devel@gnu.org; Sat, 04 Jul 2009 10:27:23 -0400
Received: from [199.232.76.173] (port=53328 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MN6D1-0008Kx-PF
	for grub-devel@gnu.org; Sat, 04 Jul 2009 10:27:19 -0400
Received: from c60.cesmail.net ([216.154.195.49]:28227)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MN6D1-0000vV-8U
	for grub-devel@gnu.org; Sat, 04 Jul 2009 10:27:19 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 04 Jul 2009 10:27:17 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 04 Jul 2009
	10:27:17 -0400
Message-ID: <20090704102717.npiut2ishkw4skcw-cebfxv@webmail.spamcop.net>
Date: Sat, 04 Jul 2009 10:27:17 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Bean <bean123ch@gmail.com>
References: <ca0f59980907031848w249e1f4o3c790c13648c3216@mail.gmail.com>
	<1246681603.2544.15.camel@mj>
	<ca0f59980907040004i2f31b201g4d932672c87a8f34@mail.gmail.com>
In-Reply-To: <ca0f59980907040004i2f31b201g4d932672c87a8f34@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: idea: library support for grub2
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
X-List-Received-Date: Sat, 04 Jul 2009 14:27:23 -0000

Quoting Bean <bean123ch@gmail.com>:

> The biggest part is kern/misc.c, all are library function, many
> function in startup can also be moved to library.

It doesn't matter by itself.  If the modules linked into the the =20
kernel image use most functions in that library, there will be little =20
of no saving.

> And with library,
> symlist.c is not needed as well, which saves another 3k.

Perhaps I misunderstand something in your proposal.  I don't see how =20
introducing a library would eliminate symlist.c.

We'll need a list of symbols for modules to use, whether those symbols =20
are in the kernel or in the library.  In fact, we'll need two lists =20
instead of one - one for the kernel and one for the library.

We could use hashes instead of symbol names to make the symlist =20
shorter (but hashes won't compress as well, so it's not a sure win).  =20
We can enumerate the symbols - that would compress better.  Or we can =20
resolve all kernel symbols in the modules and eliminate the symlist.  =20
But it's a completely separate issue.

> Actually, I'm also thinking about unifying the object format. We can
> write a program to convert from platform specific object file to an
> unified elf format, this would simplify the build process for system
> like osx, and the dynamic loader can be unified as well, which may
> save some code.

Yes, refactoring of the build system would be helpful.

--=20
Regards,
Pavel Roskin


