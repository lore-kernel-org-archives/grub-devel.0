Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XBT7Z-0000aE-L8
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2014 14:24:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57157)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XBT7P-0000a2-9E
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:24:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XBT7D-0000KM-76
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:24:23 -0400
Received: from dev.gentoo.org ([2001:470:ea4a:1:214:c2ff:fe64:b2d3]:40049
	helo=smtp.gentoo.org) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1XBT7C-0000Iy-Tj
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:24:11 -0400
Received: from mail-ie0-f175.google.com (mail-ie0-f175.google.com
	[209.85.223.175])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 4CB1134000F
	for <grub-devel@gnu.org>; Sun, 27 Jul 2014 18:24:09 +0000 (UTC)
Received: by mail-ie0-f175.google.com with SMTP id x19so5558030ier.6
	for <grub-devel@gnu.org>; Sun, 27 Jul 2014 11:24:07 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.43.48.8 with SMTP id uu8mr38967093icb.10.1406485447393; Sun,
	27 Jul 2014 11:24:07 -0700 (PDT)
Received: by 10.64.142.17 with HTTP; Sun, 27 Jul 2014 11:24:07 -0700 (PDT)
In-Reply-To: <CAEaD8JM2BBM1_mbPSzEPLmzX2cP7NnGoOXfJtbp_K6D2psNQ0A@mail.gmail.com>
References: <20140403220112.3741074b@opensuse.site>
	<53CF6732.4030500@gmail.com>
	<CAJ0EP40S=pWoBqmuzbv5t3V_qDOarbchBBMSqwFp7YOB_p0z3Q@mail.gmail.com>
	<CAEaD8JM2BBM1_mbPSzEPLmzX2cP7NnGoOXfJtbp_K6D2psNQ0A@mail.gmail.com>
Date: Sun, 27 Jul 2014 14:24:07 -0400
Message-ID: <CAJ0EP42st=RN46maDptQrDU1E-X8kuq079BmKpWOpuwGFjv2pA@mail.gmail.com>
Subject: Re: HOST_* flags are not used by gnulib
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 2001:470:ea4a:1:214:c2ff:fe64:b2d3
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
X-List-Received-Date: Sun, 27 Jul 2014 18:24:32 -0000

On Sun, Jul 27, 2014 at 2:10 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> On 27 Jul 2014 20:07, "Mike Gilbert" <floppym@gentoo.org> wrote:
>>
>> On Wed, Jul 23, 2014 at 3:41 AM, Vladimir '=CF=86-coder/phcoder' Serbine=
nko
>> <phcoder@gmail.com> wrote:
>> > On 03.04.2014 20:01, Andrey Borzenkov wrote:
>> >> I noticed that host flags are not propagated to gnulib. This does not
>> >> feel right; in particular I noticed it because attempt to enable
>> >> debugging for host tools (HOST_CFLAGS=3D-g) did not work for gnulib
>> >> files.
>> >>
>> > It should be just CFLAGS (refer to INSTALL)
>>
>> Last I checked, CFLAGS ends up getting used for both host utilities
>> and at least some of the target/boot code. That might be a bug in the
>> build system.
>>
>>
> CFLAGS is used as default for TARGET_CFLAGS. If it happens in another
> context it's most likely a bug. Can you provide more details?

Sure. If I configure with this script:

#!/bin/sh
CHOST=3Dx86_64-pc-linux-gnu
CBUILD=3D$CHOST
CTARGET=3Darmv7a-hardfloat-linux-gnueabi
S=3D"${HOME}"/src/grub

# This will cause a build failure if passed to armv7a compiler
export CFLAGS=3D"-march=3Dx86-64"
export TARGET_CFLAGS=3D"-Os"

"${S}"/configure --build=3D"${CBUILD}" --host=3D"${CHOST}" --target=3D"${CT=
ARGET}"


I get this build failure:

armv7a-hardfloat-linux-gnueabi-gcc -DHAVE_CONFIG_H -I.
-I/home/floppym/src/grub/grub-core -I..  -Wall -W
-I/home/floppym/src/grub/include -I../include  -DGRUB_MACHINE_UBOOT=3D1
-DGRUB_MACHINE=3DARM_UBOOT -nostdinc -isystem
/usr/lib/gcc/armv7a-hardfloat-linux-gnueabi/4.8.3/include
-DGRUB_FILE=3D\"lib/disk.c\" -I. -I/home/floppym/src/grub/grub-core -I..
-I/home/floppym/src/grub -I/home/floppym/src/grub/include -I../include
-I/home/floppym/src/grub/grub-core/lib/libgcrypt-grub/src/     -Os
-Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts -Wcomment
-Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero
-Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k
-Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wmain
-Wmissing-braces -Wmissing-format-attribute -Wmultichar -Wparentheses
-Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wswitch
-Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function
-Wunused-label -Wunused-parameter -Wunused-value  -Wunused-variable
-Wwrite-strings -Wnested-externs -Wstrict-prototypes -g
-Wredundant-decls -Wmissing-prototypes -Wmissing-declarations
-Wcast-align  -Wextra -Wattributes -Wendif-labels -Winit-self
-Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers
-Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing
-Wvariadic-macros -Wvolatile-register-var -Wpointer-sign
-Wmissing-prototypes -Wmissing-declarations -Wformat=3D2
-freg-struct-return -fno-dwarf2-cfi-asm
-fno-asynchronous-unwind-tables -mlong-calls -mthumb-interwork -Qn
-fno-stack-protector -mno-unaligned-access -Wtrampolines -Werror
-ffreestanding  -march=3Dx86-64 -MT lib/disk_module-disk.o -MD -MP -MF
lib/.deps-core/disk_module-disk.Tpo -c -o lib/disk_module-disk.o `test
-f 'lib/disk.c' || echo '/home/floppym/src/grub/grub-core/'`lib/disk.c
armv7a-hardfloat-linux-gnueabi-gcc: error: unrecognized argument in
option =E2=80=98-march=3Dx86-64=E2=80=99

