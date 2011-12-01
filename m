Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RW8Ih-000691-0n
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2011 10:11:51 -0500
Received: from eggs.gnu.org ([140.186.70.92]:59993)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RW8IY-000651-Gg
	for grub-devel@gnu.org; Thu, 01 Dec 2011 10:11:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RW8IU-0002sI-Iw
	for grub-devel@gnu.org; Thu, 01 Dec 2011 10:11:42 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:49083
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RW8IU-0002s6-Cm
	for grub-devel@gnu.org; Thu, 01 Dec 2011 10:11:38 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id E3902C20; Thu,  1 Dec 2011 10:11:36 -0500 (EST)
Date: Thu, 1 Dec 2011 10:11:36 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Ubuntu - GNU GRUB - question
Message-ID: <20111201151136.GX6033@caffeine.csclub.uwaterloo.ca>
References: <1322680956.64425.YahooMailNeo@web113315.mail.gq1.yahoo.com>
	<1322681061.54872.YahooMailNeo@web113301.mail.gq1.yahoo.com>
	<1322682315.99288.YahooMailNeo@web113310.mail.gq1.yahoo.com>
	<1322682820.26536.YahooMailNeo@web113319.mail.gq1.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1322682820.26536.YahooMailNeo@web113319.mail.gq1.yahoo.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Dec 2011 15:11:49 -0000

On Wed, Nov 30, 2011 at 11:53:40AM -0800, Einat Bauman wrote:
> Hi,
>=20
> My name is Einat, and I am applications engineer in the Silicon Valley.=
 I have Ubuntu - GNU GRUB error, that I would be very very happy, if you =
may help me with. I am using GNU GRUB 0.97 in OS Ubuntu 10.04 LTS, and I =
got an error when I was in a process of building a boot loader stage 1. T=
he =E2=80=9C./configure=E2=80=9D=20
> command failed with the error: =E2=80=9CC compiler cannot create execut=
ables
> =E2=80=9D. The config.log file content indicate that =E2=80=9C/usr/bin/=
ld: cannot find -lgcc
> =E2=80=9D and that =E2=80=9Cconfigure: failed program was:
> | /* confdefs.h.  */=E2=80=9D
>=20
> I installed multiple tools / SW including:
> - GCC 4:4.4.3-1ubuntu1 (GNC Complier).
> - Automake 1:1.11.1-1 (tool for generating GNUS standards compliant mak=
efiles).
> - binutils 2.20.1-3 ubuntu7.1 (GNU Assembler, Linker and binary Utiliti=
es).
> - aoutoconf 2.65-3 ubuntu1 (automatic configure script builder).
> - texinfo 4.13a.dfsg.1-5ubuntu1 (documentation system for an on-line in=
formation and printed output).=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0  =20
> =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 I issued the f=
ollowing steps:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ftp:=
//alpha.gnu.org/gnu/grub/grub-0.97.tar.gz (grab the GRUB 0.97 from the we=
b)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 zcat=
 grub-0.97.tar.gz | tar xv
> (unbundle GRUB)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 cd g=
rub-0.97=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ./co=
nfigure
>=20
>=20
> ***************Command line in Ubuntu OS: *****************************=
**
> einatbauman@einatbauman-laptop:~/grub-0.97$ ./configure=20
> checking for a BSD-compatible install... /usr/bin/install -c=20
> checking whether build environment is sane... yes=20
> checking for gawk... gawk=20
> checking whether make sets $(MAKE)... yes=20
> checking build system type... x86_64-unknown-linux-gnu=20
> checking host system type... x86_64-unknown-linux-gnu=20
> checking whether to enable maintainer-specific portions of Makefiles...=
 no=20
> checking for gcc... gcc=20
> checking for gcc... (cached) gcc=20
> checking for C compiler default output file name... configure: error: C=
 compiler cannot create executables=20
> See `config.log' for more details.=20
> ************************config.log file content: **********************=
***
> ********************
>=20
> This file contains any messages produced by compilers while=20
> running configure, to aid debugging if configure makes a mistake.=20
>=20
> It was created by GRUB configure 0.97, which was=20
> generated by GNU Autoconf 2.59.  Invocation command line was=20

Maybe you shouldn't compile it as 64bit.  Try sticking 'linux32' in
front of your compile command.

But yes that is one ancient grub version.

Of course reading config.log to find out why it failed would be more
helpful if you want to fix it.

--=20
Len Sorensen

