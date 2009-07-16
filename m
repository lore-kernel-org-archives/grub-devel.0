Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRHtk-0005qJ-Oo
	for mharc-grub-devel@gnu.org; Wed, 15 Jul 2009 23:44:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRHti-0005nP-Nu
	for grub-devel@gnu.org; Wed, 15 Jul 2009 23:44:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRHtf-0005hF-4X
	for grub-devel@gnu.org; Wed, 15 Jul 2009 23:44:42 -0400
Received: from [199.232.76.173] (port=40538 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRHte-0005h6-Q1
	for grub-devel@gnu.org; Wed, 15 Jul 2009 23:44:38 -0400
Received: from c60.cesmail.net ([216.154.195.49]:7271)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MRHte-0007uu-9N
	for grub-devel@gnu.org; Wed, 15 Jul 2009 23:44:38 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 15 Jul 2009 23:44:35 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 15 Jul 2009
	23:44:35 -0400
Message-ID: <20090715234435.qpip2e6g848o0k4w-cebfxv@webmail.spamcop.net>
Date: Wed, 15 Jul 2009 23:44:35 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20090715010017.17865.58915.stgit@mj.roinet.com>
	<20090715010055.17865.4764.stgit@mj.roinet.com>
	<1247672002.4177.19.camel@mj>
	<d7ead6de0907151541y29164a99g543ea5bba9c3dc1c@mail.gmail.com>
In-Reply-To: <d7ead6de0907151541y29164a99g543ea5bba9c3dc1c@mail.gmail.com>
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
Subject: Re: [PATCH 7/7] RFC: Use correct addresses, eliminate manual
	relocations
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
X-List-Received-Date: Thu, 16 Jul 2009 03:44:43 -0000

Quoting Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:

Sorry for the second reply.  I have some new data now.

> AFAIR during compilation process relocation entries are preserved and
> resolved only in the last step. Now thinking it should work even
> without .bss.

I wrongly assumed that I need it to eliminate the ABS macro, which is =20
quite intrusive.  It turns out ABS can be eliminated without any .bss =20
sections.  I have no idea why ABS appeared originally.  Maybe some =20
really old tools couldn't deal with the relocations.

> Anyway don't care much about compiling bootsectors under
> darwin.

We have to care, as we have a lot of preprocessor directives in the =20
bootsector sources, and they stand in the way of other changes.  We =20
should either maintain that code or discard it.

> Apple's CC generates longer opcodes which breaks bootsectors.

You mean Apple assembler.  And I know why it happens.  The Apple =20
assembler assumes unknown labels to be global and generates long =20
jumps.  I looked at the source and it looks like only labels starting =20
with "L" are considered local.

I prepended "L_" to all labels that are used for jumps, and now the =20
Apple assembler creates exactly the same boot.img as the native Linux =20
assembler.

> Untill someone finds a fix darwin users will have to use bootsectors
> compiled under linux. It's not a huge problem since very few
> developpers need to modify boot sector

I think I have a fix.  I'll post both patches for boot.S - one to =20
remove Apple preprocessor directives and the other to remove ABS.  If =20
both work for everyone (I'm worried about Cygwin), we can go ahead =20
with other files.

By the way, Apple cpp defines __APPLE__ and __APPLE_CC__, so we don't =20
need to define APPLE_CC.  But I hope to get rid of APPLE_CC in most =20
places before the rest is converted to __APPLE__.

--=20
Regards,
Pavel Roskin


