Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S3BTM-0003mI-Dh
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2012 14:15:28 -0500
Received: from eggs.gnu.org ([208.118.235.92]:38847)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3BTJ-0003lP-MH
	for grub-devel@gnu.org; Thu, 01 Mar 2012 14:15:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3BTD-0000JR-8Y
	for grub-devel@gnu.org; Thu, 01 Mar 2012 14:15:25 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:58616)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3BTD-0000JG-3e
	for grub-devel@gnu.org; Thu, 01 Mar 2012 14:15:19 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 9CB3BCD6; Thu,  1 Mar 2012 14:15:17 -0500 (EST)
Date: Thu, 1 Mar 2012 14:15:17 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Frozen
Message-ID: <20120301191517.GC22241@caffeine.csclub.uwaterloo.ca>
References: <4F4C4CE8.6010001@gmail.com>
	<20120228163932.GO13612@caffeine.csclub.uwaterloo.ca>
	<20120301183710.GB22241@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120301183710.GB22241@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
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
X-List-Received-Date: Thu, 01 Mar 2012 19:15:27 -0000

On Thu, Mar 01, 2012 at 01:37:10PM -0500, Lennart Sorensen wrote:
> gcc-4.4 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../.=
=2E/include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_E=
MU -DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -DGRUB_FILE=3D\"normal/charset.c\" -I=
=2E -I../../../grub-core -I.. -I../../.. -I../../../include -I../include   =
-I../../../grub-core/lib/posix_wrap   -Os -Wall -W -Wshadow -Wold-style-dec=
laration -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -=
Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-su=
bscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecate=
d-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-l=
abels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-secu=
rity -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-decla=
ration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wuns=
afe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field=
-initializers -Wmissing-format-attribute -Wmissing-noreturn -W
> mudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparen=
theses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point=
 -Wshadow -Wsign-compare -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs=
  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -Wunused -Wunused=
-function -Wunused-label -Wunused-parameter -Wunused-value  -Wunused-variab=
le -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-para=
meter-type -Wnested-externs -Wstrict-prototypes -Wpointer-sign -g -Wredunda=
nt-decls -Wmissing-prototypes -Wmissing-declarations -fno-dwarf2-cfi-asm -f=
no-asynchronous-unwind-tables -m32 -fno-stack-protector -Werror -DUSE_ASCII=
_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-buil=
tin -Wno-redundant-decls   -c -o normal/normal_module-charset.o `test -f 'n=
ormal/charset.c' || echo '../../../grub-core/'`normal/charset.c
> cc1: warnings being treated as errors
> ../../../grub-core/normal/charset.c: In function 'grub_bidi_line_logical_=
to_visual':
> ../../../grub-core/normal/charset.c:636: error: cannot optimize possibly =
infinite loops

Would using this instead work:

for (i =3D k - 1; i >=3D 0 && (unsigned) i > line_start - 1;

After all if i already had to be >=3D0 then casting it to unsigned has no
harm, whereas casting line_start to signed could potentially generate
a very negative number if line_start was very big.

The compiler approves.

--=20
Len Sorensen

