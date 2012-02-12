Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RwdQS-0005PW-Dh
	for mharc-grub-devel@gnu.org; Sun, 12 Feb 2012 12:41:24 -0500
Received: from eggs.gnu.org ([140.186.70.92]:44339)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RwdQO-0005IF-W3
	for grub-devel@gnu.org; Sun, 12 Feb 2012 12:41:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RwdQN-000504-OJ
	for grub-devel@gnu.org; Sun, 12 Feb 2012 12:41:20 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:53081)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RwdQN-0004zx-JP
	for grub-devel@gnu.org; Sun, 12 Feb 2012 12:41:19 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id DBA38C1A; Sun, 12 Feb 2012 12:41:18 -0500 (EST)
Date: Sun, 12 Feb 2012 12:41:18 -0500
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120212174118.GR27742@caffeine.csclub.uwaterloo.ca>
References: <20120210191421.GJ27742@caffeine.csclub.uwaterloo.ca>
	<4F356F2C.1000308@gmail.com>
	<20120210202507.GK27742@caffeine.csclub.uwaterloo.ca>
	<4F358041.5090600@gmail.com>
	<20120210204301.GN27742@caffeine.csclub.uwaterloo.ca>
	<20120210231425.GO27742@caffeine.csclub.uwaterloo.ca>
	<4F35AA81.4010706@gmail.com>
	<20120212000258.GP27742@caffeine.csclub.uwaterloo.ca>
	<4F370FA5.3020707@gmail.com>
	<20120212173512.GQ27742@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120212173512.GQ27742@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sun, 12 Feb 2012 17:41:22 -0000

On Sun, Feb 12, 2012 at 12:35:12PM -0500, Lennart Sorensen wrote:
> I think you got it.
>=20
> Doing a clean build to be sure.

Oops.  Greping for warning: isn't enough.  Have to look for error: too.

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/kern/emu/hostdisk.c\" -I. -I../.. -I. -I../.. -=
I../../include -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib  =
              -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-=
style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -=
Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclob=
bered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations =
-Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-e=
qual -Wformat-contains-nul -Wformat-extra-args -Wformat-security -Wformat-y=
2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplic=
it-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimi=
zations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initializers -=
Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnul=
l -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpoint=
er-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wsta=
ck-protector -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-lim=
its -Wundef -Wuninitialized -Wunknown-pragmas -Wunreachable-code -Wunused -=
Wunused-function -Wunused-label -Wunused-parameter -Wunused-result -Wunused=
-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite=
-strings -Wmissing-declarations -Wmissing-parameter-type  -Wmissing-prototy=
pes -Wnested-externs -Wstrict-prototypes -Wpointer-sign -Werror  -Wno-undef=
 -Wno-sign-compare -Wno-unused -Wno-unused-parameter -Wno-redundant-decls -=
Wno-unreachable-code -Wno-conversion -Wno-old-style-definition             =
   -c -o grub-core/kern/emu/libgrubkern_a-hostdisk.o `test -f 'grub-core/ke=
rn/emu/hostdisk.c' || echo '../../'`grub-core/kern/emu/hostdisk.c
cc1: warnings being treated as errors
=2E./../grub-core/kern/emu/hostdisk.c: In function 'open_device':
=2E./../include/grub/list.h:45: error: dereferencing pointer 'linux_partiti=
on_cache_list.66' does break strict-aliasing rules
=2E./../grub-core/kern/emu/hostdisk.c:717: note: initialized from here

I am trying to make sure I patched properly since with --disable-werror it
seems to build. but I thought it would still generate the same warnings.
I think the patch is applied properly.

--=20
Len Sorensen

