Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLrnh-00009G-7E
	for mharc-grub-devel@gnu.org; Wed, 01 Jul 2009 00:52:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLrne-00007u-LM
	for grub-devel@gnu.org; Wed, 01 Jul 2009 00:52:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLrnZ-00006C-6Q
	for grub-devel@gnu.org; Wed, 01 Jul 2009 00:52:02 -0400
Received: from [199.232.76.173] (port=38933 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLrnZ-000068-1G
	for grub-devel@gnu.org; Wed, 01 Jul 2009 00:51:57 -0400
Received: from c60.cesmail.net ([216.154.195.49]:29844)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MLrnY-0006Da-Bs
	for grub-devel@gnu.org; Wed, 01 Jul 2009 00:51:56 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 01 Jul 2009 00:51:54 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 01 Jul 2009
	00:51:54 -0400
Message-ID: <20090701005154.bax5rnpc9cc04g8w-cebfxv@webmail.spamcop.net>
Date: Wed, 01 Jul 2009 00:51:54 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20090701003502.25373.82948.stgit@mj.roinet.com>
	<ca0f59980906302044n7bdc8610uc9408b81d3d0a5b4@mail.gmail.com>
In-Reply-To: <ca0f59980906302044n7bdc8610uc9408b81d3d0a5b4@mail.gmail.com>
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
Subject: Re: [PATCH 1/3] Improve genmoddep.awk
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
X-List-Received-Date: Wed, 01 Jul 2009 04:52:03 -0000

Quoting Bean <bean123ch@gmail.com>:

> Perhaps you could also take a look at my previous patch
>
> [PATCH] Use symbol database to maintain module dependence
>
> It add a program grub-symdb to maintain symbol database and therefore
> eliminate def- and unf- files, it also allows incremental build.

grub-symdb would need to be compiled by a native C compiler.  =20
Otherwise, it won't work when cross-compiling the utilities.

It's not that it's a big deal per se, but it is will add complexity if =20
we try to use autoconf to look for it.

Adding grub-symdb to bin_UTILITIES would result in it being installed =20
along with the utilities that are actually used after the build.  I =20
think it's wrong.  Temporary build tools don't belong there.

I think awk is a better choice than native C, as it's assumed to be =20
available on the build system.  I could rewrite genmoddep.awk in shell =20
script, if we want to eliminate awk from the build.  But I'm not sure =20
every shell would handle the needed amount of environment variables to =20
emulate arrays.  And it would be almost certainly slower.

The awk script could be changed to run nm and to parse output of =20
different kinds on nm.  We could probably remove another Apple hack =20
from the makefiles by having awk do the parsing.

I think we could specify the dependencies manually and have the script =20
check them rather than generate them.  That would mean that no =20
dependencies will be created unknowingly.  Chances are it will allow =20
more incremental builds.

Going offtopic, another approach to avoid massive rebuilds for minor =20
changes would be to ban most typedefs, so that we can use forward =20
declarations for structures instead of including files that are =20
otherwise unneeded (fresh example: dl.h including elf.h just to use a =20
pointer to the structure).

--=20
Regards,
Pavel Roskin


