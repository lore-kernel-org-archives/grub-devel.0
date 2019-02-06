Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1grKqE-00040G-M9
	for mharc-grub-devel@gnu.org; Wed, 06 Feb 2019 05:54:06 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1grKqB-0003xz-Vk
	for grub-devel@gnu.org; Wed, 06 Feb 2019 05:54:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1grKq9-0000JR-W8
	for grub-devel@gnu.org; Wed, 06 Feb 2019 05:54:03 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:45004)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1grKq9-0000Dy-1B
	for grub-devel@gnu.org; Wed, 06 Feb 2019 05:54:01 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40008 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1889477AbfBFKxz (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 6 Feb 2019 11:53:55 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 6 Feb 2019 11:53:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org
Subject: Re: clang 7.0.1 build fails with `error: argument unused during
	compilation: '-Qn'`
Message-ID: <20190206105353.p27a2hvx6cixtel4@tomti.i.net-space.pl>
References: <ec659890-5d3d-3b5e-8a00-27ee9188bea5@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <ec659890-5d3d-3b5e-8a00-27ee9188bea5@molgen.mpg.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 06 Feb 2019 10:54:05 -0000

Hi Paul,

On Tue, Feb 05, 2019 at 05:45:50PM +0100, Paul Menzel wrote:
> Dear GRUB folks,
>
> Building GRUB from the master branch fails with clang 7.0.1 fails
> with the error below. The error is not shown with clang 6.0.1.
>
> ```
> $ ./autogen.sh
> $ ./configure CC=3Dclang
> $ make -j`nproc`
> [=E2=80=A6]
> clang -DHAVE_CONFIG_H -I. -I..  -Wall -W  -DGRUB_MACHINE_PCBIOS=3D1 -DGRU=
B_MACHINE=3DI386_PC -m32 -msoft-float -Xclang -msoft-float -Xclang -no-impl=
icit-float -nostdinc -isystem /usr/lib/clang/7.0.1/include -I../include -I.=
=2E/include -DGRUB_FILE=3D\"bus/cs5536.c\" -I. -I. -I.. -I.. -I../include -=
I../include -I../grub-core/lib/libgcrypt-grub/src/    -D_FILE_OFFSET_BITS=
=3D64 -Os -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts -Wcom=
ment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wfloa=
t-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit -Wimp=
licit-function-declaration -Wimplicit-int -Wmain -Wmissing-braces -Wmissing=
-format-attribute -Wmultichar -Wparentheses -Wreturn-type -Wsequence-point =
-Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pragmas -Wunused -Wu=
nused-function -Wunused-label -Wunused-parameter -Wunused-value  -Wunused-v=
ariable -Wwrite-strings -Wnested-externs -Wstrict-prototypes -g -Wredundant=
-decls -Wmissing-prototypes -Wmissing-declarations  -Wextra -Wattributes -W=
endif-labels -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wmissing-fiel=
d-initializers -Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-al=
iasing -Wvariadic-macros -Wvolatile-register-var -Wpointer-sign -Wmissing-i=
nclude-dirs -Wmissing-prototypes -Wmissing-declarations -Wformat=3D2 -march=
=3Di386 -m32 -malign-jumps=3D1 -malign-loops=3D1 -malign-functions=3D1 -fre=
g-struct-return -mno-mmx -mno-sse -mno-sse2 -mno-sse3 -mno-3dnow -fno-dwarf=
2-cfi-asm -mno-stack-arg-probe -fno-asynchronous-unwind-tables -fno-unwind-=
tables -Qn -fno-stack-protector -Werror   -ffreestanding   -MT bus/cs5536_m=
odule-cs5536.o -MD -MP -MF bus/.deps-core/cs5536_module-cs5536.Tpo -c -o bu=
s/cs5536_module-cs5536.o `test -f 'bus/cs5536.c' || echo './'`bus/cs5536.c
> clang-7grep 'MARKER' gcry_twofish.marker.new > gcry_twofish.marker; rm -f=
 gcry_twofish.marker.new
> : error: argument unused during compilation: '-Qn' [-Werror,-Wunused-comm=
and-line-argument]
> make[3]: *** [Makefile:28232: trig.module] Error 1

I am not sure what the problem is. May I ask you to take closer look and fi=
x it?

Daniel

