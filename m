Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJigH-0003zK-Q9
	for mharc-grub-devel@gnu.org; Fri, 18 Jul 2008 01:39:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJigG-0003yX-50
	for grub-devel@gnu.org; Fri, 18 Jul 2008 01:39:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJigD-0003xO-Tr
	for grub-devel@gnu.org; Fri, 18 Jul 2008 01:38:59 -0400
Received: from [199.232.76.173] (port=35140 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJigD-0003xI-NA
	for grub-devel@gnu.org; Fri, 18 Jul 2008 01:38:57 -0400
Received: from c60.cesmail.net ([216.154.195.49]:32542)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KJigD-0005Q1-B4
	for grub-devel@gnu.org; Fri, 18 Jul 2008 01:38:57 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 18 Jul 2008 01:38:56 -0400
Received: from pool-71-185-134-138.phlapa.east.verizon.net
	(pool-71-185-134-138.phlapa.east.verizon.net [71.185.134.138]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 18 Jul 2008
	01:38:55 -0400
Message-ID: <20080718013855.f0poewmohkwckcog-cebfxv@webmail.spamcop.net>
Date: Fri, 18 Jul 2008 01:38:55 -0400
From: Pavel Roskin <proski@gnu.org>
To: Bean <bean123ch@gmail.com>, The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Warnings in kern/dl.c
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
X-List-Received-Date: Fri, 18 Jul 2008 05:39:00 -0000

Hello, Bean!

I think this change from the x86_64 EFI patch should be reverted:

         * kern/dl.c (GRUB_CPU_SIZEOF_VOID_P): Changed to
          GRUB_TARGET_SIZEOF_VOID_P.

It causes warnings when compiling grub-emu on x64_64 for i386:

kern/dl.c: In function 'grub_dl_resolve_symbols':
kern/dl.c:357: warning: cast from pointer to integer of different size
kern/dl.c:368: warning: cast from pointer to integer of different size
kern/dl.c:370: warning: cast to pointer from integer of different size
kern/dl.c:376: warning: cast from pointer to integer of different size
kern/dl.c:378: warning: cast to pointer from integer of different size
kern/dl.c:382: warning: cast to pointer from integer of different size
kern/dl.c:384: warning: cast to pointer from integer of different size
kern/dl.c:389: warning: cast from pointer to integer of different size

I'm really close to eliminating all warnings, and such additions are =20
not making me happy.

The warnings could be suppressed somehow, but I don't think it's the =20
right thing to do.  64-bit grub-emu cannot load 32-bit modules (and =20
vice versa).  64-bit grub-emu could load 64-bit modules in principle, =20
although we don't compile them.   We could compile special grub-emu =20
modules, but I would not spend any serious effort on it.

Anyway, I would prefer that we compile support for loading 64-bit =20
modules and possibly catch some useful warnings relevant to 64-bit =20
platforms (even if our target is 32-bit).  It's better than to =20
"implement" cross-architecture loading of modules that would not work =20
anyway by filling the code with casts.  It's better than to tolerate =20
several warnings.  Either increases the risk that a real warning would =20
be missed.

--=20
Regards,
Pavel Roskin


