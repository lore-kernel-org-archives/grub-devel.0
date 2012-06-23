Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SiXuk-0004hM-1r
	for mharc-grub-devel@gnu.org; Sat, 23 Jun 2012 17:30:42 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42092)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1SiXuh-0004gr-2z
	for grub-devel@gnu.org; Sat, 23 Jun 2012 17:30:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1SiXue-0007lj-Vq
	for grub-devel@gnu.org; Sat, 23 Jun 2012 17:30:38 -0400
Received: from smtp.volny.cz ([62.44.29.27]:60281)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1SiXue-0007lK-LN
	for grub-devel@gnu.org; Sat, 23 Jun 2012 17:30:36 -0400
Received: from [192.168.6.160] (unknown [193.86.90.90])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by smtp.volny.cz (Postfix) with ESMTP id 8686AC01B3
	for <grub-devel@gnu.org>; Sat, 23 Jun 2012 23:30:34 +0200 (CEST)
Subject: Re: Release of 2.00~rc1
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4FE62E30.7080608@gmail.com>
References: <4FE62E30.7080608@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 23 Jun 2012 23:30:31 +0200
Message-ID: <1340487031.26777.20.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 62.44.29.27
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
X-List-Received-Date: Sat, 23 Jun 2012 21:30:40 -0000

Hi,
I tried compile source from link and I got this error:

...
gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W -I../include -I../include
-DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_MACHINE=3DI386_PC -DGRUB_TARGET_CPU_I386=
=3D1
-m32 -nostdinc -isystem /usr/lib/gcc/i486-linux-gnu/4.4.5/include
-DGRUB_FILE=3D\"loader/i386/linux.c\" -I. -I. -I.. -I.. -I../include
-I../include     -Os -Wall -W -Wshadow -Wold-style-definition
-Wpointer-arith -Wundef -Wextra -Waddress -Wattributes -Wcast-align
-Wchar-subscripts -Wcomment -Wdeprecated-declarations
-Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels
-Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k
-Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self
-Wint-to-pointer-cast -Winvalid-pch -Wmain -Wmissing-braces
-Wmissing-field-initializers -Wmissing-format-attribute
-Wmissing-noreturn -Wmultichar -Wnonnull -Woverflow -Wparentheses
-Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point
-Wshadow -Wsign-compare -Wstrict-aliasing -Wswitch -Wtrigraphs -Wundef
-Wunknown-pragmas -Wunused -Wunused-function -Wunused-label
-Wunused-parameter -Wunused-value  -Wunused-variable -Wvariadic-macros
-Wvolatile-register-var -Wwrite-strings -Wnested-externs
-Wstrict-prototypes -Wpointer-sign -g -Wredundant-decls
-Wmissing-prototypes -Wmissing-declarations -falign-jumps=3D1
-falign-loops=3D1 -falign-functions=3D1 -mno-mmx -mno-sse -mno-sse2
-mno-3dnow -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables -m32
-fno-stack-protector -mno-stack-arg-probe -Werror -DUSE_ASCII_FAILBACK=3D=
1
-DHAVE_UNIFONT_WIDTHSPEC=3D1  -mrtd -mregparm=3D3       -ffreestanding   =
-MT
loader/i386/linux_module-linux.o -MD -MP -MF
loader/i386/.deps-core/linux_module-linux.Tpo -c -o
loader/i386/linux_module-linux.o `test -f 'loader/i386/linux.c' || echo
'./'`loader/i386/linux.c
cc1: warnings being treated as errors
loader/i386/linux.c: In function 'grub_cmd_initrd':
loader/i386/linux.c:1149: error: dereferencing pointer 'lh' does break
strict-aliasing rules
loader/i386/linux.c:1148: error: dereferencing pointer 'lh' does break
strict-aliasing rules
loader/i386/linux.c:1147: error: dereferencing pointer 'lh' does break
strict-aliasing rules
loader/i386/linux.c:1084: error: dereferencing pointer 'lh' does break
strict-aliasing rules
loader/i386/linux.c:1082: error: dereferencing pointer 'lh' does break
strict-aliasing rules
loader/i386/linux.c:1079: note: initialized from here
make[3]: *** [loader/i386/linux_module-linux.o] Error 1
make[3]: Leaving directory `/home/starous/src/grub-2.00~rc1/grub-core'
make[2]: *** [all] Error 2
make[2]: Leaving directory `/home/starous/src/grub-2.00~rc1/grub-core'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/home/starous/src/grub-2.00~rc1'
make: *** [all] Error 2

(I am using DEBIAN Squeeze, gcc version: gcc (Debian 4.4.5-8) 4.4.5)

BR,
Ales


Vladimir '=CF=86-coder/phcoder' Serbinenko p=C3=AD=C5=A1e v So 23. 06. 20=
12 v 22:59
+0200:
> Hello, all. I'm proud to introduce 2.00~rc1 to you.
> It's available as
> ftp://alpha.gnu.org/gnu/grub/grub-2.00~rc1.tar.gz
> or
> ftp://alpha.gnu.org/gnu/grub/grub-2.00~rc1.tar.xz
> As far as I'm aware all issues have been either postponed or resolved
> correctly, so I'll release 2.00 on Monday. Give ~rc1 a spin over the
> weekend and report any issues.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



