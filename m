Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S3AsV-00027U-Gb
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2012 13:37:23 -0500
Received: from eggs.gnu.org ([208.118.235.92]:46804)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3AsQ-00025Z-Lq
	for grub-devel@gnu.org; Thu, 01 Mar 2012 13:37:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3AsL-0008Of-36
	for grub-devel@gnu.org; Thu, 01 Mar 2012 13:37:18 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:39409)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3AsK-0008OU-Vr
	for grub-devel@gnu.org; Thu, 01 Mar 2012 13:37:13 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id EA645DDB; Thu,  1 Mar 2012 13:37:10 -0500 (EST)
Date: Thu, 1 Mar 2012 13:37:10 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Frozen
Message-ID: <20120301183710.GB22241@caffeine.csclub.uwaterloo.ca>
References: <4F4C4CE8.6010001@gmail.com>
	<20120228163932.GO13612@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120228163932.GO13612@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Thu, 01 Mar 2012 18:37:22 -0000

On Tue, Feb 28, 2012 at 11:39:32AM -0500, Lennart Sorensen wrote:
> I should do another powerpc build of trunk to make sure we got all the
> warnings now.

gcc-4.4 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -=
DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -DGRUB_FILE=3D\"normal/charset.c\" -I. -I=
=2E./../../grub-core -I.. -I../../.. -I../../../include -I../include   -I..=
/../../grub-core/lib/posix_wrap   -Os -Wall -W -Wshadow -Wold-style-declara=
tion -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Warr=
ay-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscr=
ipts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-de=
clarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-label=
s -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security=
 -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declarati=
on -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-=
loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-ini=
tializers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmultich=
ar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-ar=
ith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-co=
mpare -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wu=
ndef -Wuninitialized -Wunknown-pragmas -Wunused -Wunused-function -Wunused-=
label -Wunused-parameter -Wunused-value  -Wunused-variable -Wvariadic-macro=
s -Wvolatile-register-var -Wwrite-strings -Wmissing-parameter-type -Wnested=
-externs -Wstrict-prototypes -Wpointer-sign -g -Wredundant-decls -Wmissing-=
prototypes -Wmissing-declarations -fno-dwarf2-cfi-asm -fno-asynchronous-unw=
ind-tables -m32 -fno-stack-protector -Werror -DUSE_ASCII_FAILBACK=3D1 -DHAV=
E_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-builtin -Wno-redundant-=
decls   -c -o normal/normal_module-charset.o `test -f 'normal/charset.c' ||=
 echo '../../../grub-core/'`normal/charset.c
cc1: warnings being treated as errors
=2E./../../grub-core/normal/charset.c: In function 'grub_bidi_line_logical_=
to_visual':
=2E./../../grub-core/normal/charset.c:636: error: cannot optimize possibly =
infinite loops

--=20
Len Sorensen

