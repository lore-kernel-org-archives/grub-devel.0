Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XBTMm-00028w-PX
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2014 14:40:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59272)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XBTMg-00026l-Jz
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:40:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XBTMW-00032l-CI
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:40:10 -0400
Received: from mail-la0-x22b.google.com ([2a00:1450:4010:c03::22b]:39773)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XBTMV-00031M-Vc
	for grub-devel@gnu.org; Sun, 27 Jul 2014 14:40:00 -0400
Received: by mail-la0-f43.google.com with SMTP id hr17so4724945lab.16
	for <grub-devel@gnu.org>; Sun, 27 Jul 2014 11:39:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=cHn2b1XKiZvzFK1AUs0qP0RU8O+FQufdUerLPDxSyLk=;
	b=R7xLXKQcH+3hmQFYWF/f5F/GBDiYqmtbeUk5BCRDTHPUH5q9uht3AWs0vI9mCF4xQC
	FrIZPrpdTd0oe2qTvCZEwfknpvSo/i7RUDjrWEeTBFVxjfKlh6lNmVTXgSn7RKv8p01D
	v6uq/diHFC4FPfXAveGuBcN++iMFHa5L/iGWICmf5A/iLyI0YNXF1fWmuaVsZnTMqawZ
	JQsCulWLLe1dcxfm9qo3Jm4DG4qYRpILcTs2tiSCYvrJw9LREimYzcs8kEDkZDanI+14
	aQQcOXb3oB62q2WYwpVRq8Dli7M9TcLDlo9RDeWJmuPTDgnNTzLs5yGcTJCniCgUYtse
	5bww==
X-Received: by 10.112.124.148 with SMTP id mi20mr15179161lbb.73.1406486398086; 
	Sun, 27 Jul 2014 11:39:58 -0700 (PDT)
Received: from opensuse.site (ppp94-29-76-101.pppoe.spdop.ru. [94.29.76.101])
	by mx.google.com with ESMTPSA id
	s15sm27115962lbp.42.2014.07.27.11.39.57 for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 27 Jul 2014 11:39:57 -0700 (PDT)
Date: Sun, 27 Jul 2014 22:39:56 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: HOST_* flags are not used by gnulib
Message-ID: <20140727223956.2b1f2dad@opensuse.site>
In-Reply-To: <CAJ0EP42st=RN46maDptQrDU1E-X8kuq079BmKpWOpuwGFjv2pA@mail.gmail.com>
References: <20140403220112.3741074b@opensuse.site>
	<53CF6732.4030500@gmail.com>
	<CAJ0EP40S=pWoBqmuzbv5t3V_qDOarbchBBMSqwFp7YOB_p0z3Q@mail.gmail.com>
	<CAEaD8JM2BBM1_mbPSzEPLmzX2cP7NnGoOXfJtbp_K6D2psNQ0A@mail.gmail.com>
	<CAJ0EP42st=RN46maDptQrDU1E-X8kuq079BmKpWOpuwGFjv2pA@mail.gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22b
Cc: floppym@gentoo.org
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
X-List-Received-Date: Sun, 27 Jul 2014 18:40:16 -0000

=D0=92 Sun, 27 Jul 2014 14:24:07 -0400
Mike Gilbert <floppym@gentoo.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> On Sun, Jul 27, 2014 at 2:10 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> > On 27 Jul 2014 20:07, "Mike Gilbert" <floppym@gentoo.org> wrote:
> >>
> >> On Wed, Jul 23, 2014 at 3:41 AM, Vladimir '=CF=86-coder/phcoder' Serbi=
nenko
> >> <phcoder@gmail.com> wrote:
> >> > On 03.04.2014 20:01, Andrey Borzenkov wrote:
> >> >> I noticed that host flags are not propagated to gnulib. This does n=
ot
> >> >> feel right; in particular I noticed it because attempt to enable
> >> >> debugging for host tools (HOST_CFLAGS=3D-g) did not work for gnulib
> >> >> files.
> >> >>
> >> > It should be just CFLAGS (refer to INSTALL)
> >>
> >> Last I checked, CFLAGS ends up getting used for both host utilities
> >> and at least some of the target/boot code. That might be a bug in the
> >> build system.
> >>
> >>
> > CFLAGS is used as default for TARGET_CFLAGS. If it happens in another
> > context it's most likely a bug. Can you provide more details?
>=20
> Sure. If I configure with this script:
>=20
> #!/bin/sh
> CHOST=3Dx86_64-pc-linux-gnu
> CBUILD=3D$CHOST
> CTARGET=3Darmv7a-hardfloat-linux-gnueabi
> S=3D"${HOME}"/src/grub
>=20
> # This will cause a build failure if passed to armv7a compiler
> export CFLAGS=3D"-march=3Dx86-64"
> export TARGET_CFLAGS=3D"-Os"
>=20
> "${S}"/configure --build=3D"${CBUILD}" --host=3D"${CHOST}" --target=3D"${=
CTARGET}"
>=20
>=20
> I get this build failure:
>=20
> armv7a-hardfloat-linux-gnueabi-gcc -DHAVE_CONFIG_H -I.
> -I/home/floppym/src/grub/grub-core -I..  -Wall -W
> -I/home/floppym/src/grub/include -I../include  -DGRUB_MACHINE_UBOOT=3D1
> -DGRUB_MACHINE=3DARM_UBOOT -nostdinc -isystem
> /usr/lib/gcc/armv7a-hardfloat-linux-gnueabi/4.8.3/include
> -DGRUB_FILE=3D\"lib/disk.c\" -I. -I/home/floppym/src/grub/grub-core -I..
> -I/home/floppym/src/grub -I/home/floppym/src/grub/include -I../include
> -I/home/floppym/src/grub/grub-core/lib/libgcrypt-grub/src/     -Os
> -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts -Wcomment
> -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero
> -Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k
> -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wmain
> -Wmissing-braces -Wmissing-format-attribute -Wmultichar -Wparentheses
> -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wswitch
> -Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function
> -Wunused-label -Wunused-parameter -Wunused-value  -Wunused-variable
> -Wwrite-strings -Wnested-externs -Wstrict-prototypes -g
> -Wredundant-decls -Wmissing-prototypes -Wmissing-declarations
> -Wcast-align  -Wextra -Wattributes -Wendif-labels -Winit-self
> -Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers
> -Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing
> -Wvariadic-macros -Wvolatile-register-var -Wpointer-sign
> -Wmissing-prototypes -Wmissing-declarations -Wformat=3D2
> -freg-struct-return -fno-dwarf2-cfi-asm
> -fno-asynchronous-unwind-tables -mlong-calls -mthumb-interwork -Qn
> -fno-stack-protector -mno-unaligned-access -Wtrampolines -Werror
> -ffreestanding  -march=3Dx86-64 -MT lib/disk_module-disk.o -MD -MP -MF

This is Automake generated rule for dependency tracking. It adds
$(CFLAGS) indeed. Not sure how we can work around it.

./Makefile:	$(AM_V_CC)$(CC) $(DEFS) $(DEFAULT_INCLUDES) $(INCLUDES) $(grub_=
syslinux2cfg_CPPFLAGS) $(CPPFLAGS) $(grub_syslinux2cfg_CFLAGS) $(CFLAGS) -M=
T grub-core/kern/emu/grub_syslinux2cfg-hostfs.o -MD -MP -MF grub-core/kern/=
emu/$(DEPDIR)/grub_syslinux2cfg-hostfs.Tpo -c -o grub-core/kern/emu/grub_sy=
slinux2cfg-hostfs.o `test -f 'grub-core/kern/emu/hostfs.c' || echo '$(srcdi=
r)/'`grub-core/kern/emu/hostfs.c

For now I'm afraid the only workaround is "do not do it" - any stray
C(PP)FLAGS during make run will confuse it ... :(

> lib/.deps-core/disk_module-disk.Tpo -c -o lib/disk_module-disk.o `test
> -f 'lib/disk.c' || echo '/home/floppym/src/grub/grub-core/'`lib/disk.c
> armv7a-hardfloat-linux-gnueabi-gcc: error: unrecognized argument in
> option =E2=80=98-march=3Dx86-64=E2=80=99
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


