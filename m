Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1flDTJ-0000ds-DP
	for mharc-grub-devel@gnu.org; Thu, 02 Aug 2018 09:16:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38664)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <gzp@papp.hu>)
	id 1flBO8-0007nh-IE
	for grub-devel@gnu.org; Thu, 02 Aug 2018 07:03:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gzp@papp.hu>) id 1flBO3-00080c-N2
	for grub-devel@gnu.org; Thu, 02 Aug 2018 07:03:24 -0400
Received: from odpn1.odpn.net ([212.40.96.53]:38158)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <gzp@papp.hu>) id 1flBO3-0007yh-FP
	for grub-devel@gnu.org; Thu, 02 Aug 2018 07:03:19 -0400
Received: from odpn1.odpn.net [212.40.96.53]
	by odpn1.odpn.net for grub-devel@gnu.org
	id 1flBO0-0006VP-RA; Thu, 02 Aug 2018 13:03:16 +0200
From: "Gabor Z. Papp" <gzp@papp.hu>
To: grub-devel@gnu.org
Subject: grub-2.02-164-gc79ebcd grub-core/lib/i386/relocator64.S
Organization: Who, me?
User-Agent: Gnus/5.130007 (Ma Gnus v0.7)
Date: Thu, 02 Aug 2018 13:03:16 +0200
Message-ID: <x6effht4i3@gzp>
MIME-Version: 1.0
Content-Type: text/plain
X-Authenticated: odpn1 odpn1.odpn.net e31ad0d0a9cedc9f056b4904cfffac56
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x [fuzzy]
X-Received-From: 212.40.96.53
X-Mailman-Approved-At: Thu, 02 Aug 2018 09:16:52 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Aug 2018 11:03:25 -0000

lo lo,

I'm trying to compile grub-2.02-164-gc79ebcd on i686 linux, and
getting the following error message:

grub-core/lib/i386/relocator64.S: Assembler messages:
grub-core/lib/i386/relocator64.S:66: Error: unknown pseudo-op: `.code64'
grub-core/lib/i386/relocator64.S:74: Error: bad register name `%rax'
grub-core/lib/i386/relocator64.S:98: Error: bad register name `%rax'
grub-core/lib/i386/relocator64.S:132: Error: bad register name `%rip)'
make[3]: *** [Makefile:29636: lib/i386/relocator_module-relocator64.o] Error 1

[kernel]
Linux gzpLinux 4.14.14-gzpLinux #1 SMP Tue Jan 30 18:08:30 CET 2018 i686 GNU/Linux

[glibc]
GNU C Library (GNU libc) stable release version 2.24, by Roland McGrath et al.
Compiled by GNU CC version 4.9.4.
        Native POSIX Threads Library by Ulrich Drepper et al

[gcc]
gcc (GCC) 4.9.4

[binutils]
GNU ld (GNU Binutils) 2.27

[autoconf]
autoconf (GNU Autoconf) 2.69

[automake]
automake (GNU automake) 1.14.1

[libtool]
libtool (GNU libtool) 2.4.6

