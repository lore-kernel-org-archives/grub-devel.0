Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4ZBB-0005zO-82
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2012 09:46:25 -0500
Received: from eggs.gnu.org ([208.118.235.92]:57685)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4ZB8-0005zI-R4
	for grub-devel@gnu.org; Mon, 05 Mar 2012 09:46:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4ZAy-0002FL-Nz
	for grub-devel@gnu.org; Mon, 05 Mar 2012 09:46:22 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:34729)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4ZAy-0002F5-JR
	for grub-devel@gnu.org; Mon, 05 Mar 2012 09:46:12 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 9486DC1D; Mon,  5 Mar 2012 09:46:10 -0500 (EST)
Date: Mon, 5 Mar 2012 09:46:10 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Frozen
Message-ID: <20120305144610.GB14853@caffeine.csclub.uwaterloo.ca>
References: <4F4C4CE8.6010001@gmail.com>
	<20120228163932.GO13612@caffeine.csclub.uwaterloo.ca>
	<20120301183710.GB22241@caffeine.csclub.uwaterloo.ca>
	<20120301191517.GC22241@caffeine.csclub.uwaterloo.ca>
	<4F535D59.2080704@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <4F535D59.2080704@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Mon, 05 Mar 2012 14:46:24 -0000

On Sun, Mar 04, 2012 at 01:17:29PM +0100, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
> On 01.03.2012 20:15, Lennart Sorensen wrote:
> >On Thu, Mar 01, 2012 at 01:37:10PM -0500, Lennart Sorensen wrote:
> >>gcc-4.4 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../..=
/../include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_E=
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
-initializers -Wmissing-format-attribute -Wmissing-noreturn
> -W
> >>mudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wpar=
entheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-poi=
nt -Wshadow -Wsign-compare -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigrap=
hs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -Wunused -Wunus=
ed-function -Wunused-label -Wunused-parameter -Wunused-value  -Wunused-vari=
able -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-pa=
rameter-type -Wnested-externs -Wstrict-prototypes -Wpointer-sign -g -Wredun=
dant-decls -Wmissing-prototypes -Wmissing-declarations -fno-dwarf2-cfi-asm =
-fno-asynchronous-unwind-tables -m32 -fno-stack-protector -Werror -DUSE_ASC=
II_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-bu=
iltin -Wno-redundant-decls   -c -o normal/normal_module-charset.o `test -f =
'normal/charset.c' || echo '../../../grub-core/'`normal/charset.c
> >>cc1: warnings being treated as errors
> >>../../../grub-core/normal/charset.c: In function 'grub_bidi_line_logica=
l_to_visual':
> >>../../../grub-core/normal/charset.c:636: error: cannot optimize possibl=
y infinite loops
> >Would using this instead work:
> >
> >for (i =3D k - 1; i>=3D 0&&  (unsigned) i>  line_start - 1;
> >
> >After all if i already had to be>=3D0 then casting it to unsigned has no
> >harm, whereas casting line_start to signed could potentially generate
> >a very negative number if line_start was very big.
> You forget the case line_start =3D 0. Please try:
> -        for (i =3D k - 1; i > (signed) line_start - 1 && i >=3D 0;
> +        for (i =3D k - 1; i >=3D 0 && (unsigned) i >=3D line_start;

The compiler objects.  Back to the "error: cannot optimize possibly
infinite loops" again.

The compiler approves of:

for (i =3D k - 1; i >=3D 0 && (unsigned) i + 1 > line_start;

I guess that's because i >=3D0 and i < 2147483647 (since it was signed),
and i+1 hence can't overflow.

--=20
Len Sorensen

