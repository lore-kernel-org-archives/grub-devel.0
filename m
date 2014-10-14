Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xe04A-000635-0H
	for mharc-grub-devel@gnu.org; Tue, 14 Oct 2014 07:14:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39570)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Xe042-00062u-RI
	for grub-devel@gnu.org; Tue, 14 Oct 2014 07:14:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Xe03w-0005IM-Oe
	for grub-devel@gnu.org; Tue, 14 Oct 2014 07:14:50 -0400
Received: from mail-wg0-x22c.google.com ([2a00:1450:400c:c00::22c]:51547)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Xe03w-0005I0-GS
	for grub-devel@gnu.org; Tue, 14 Oct 2014 07:14:44 -0400
Received: by mail-wg0-f44.google.com with SMTP id y10so10642834wgg.27
	for <grub-devel@gnu.org>; Tue, 14 Oct 2014 04:14:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-transfer-encoding;
	bh=REYEABqcniCXwYFAuCyUnyrYdFnlJZ7QqK6yi3SI0wU=;
	b=UdeDm68dT/gZ/TQCfoDNcT1qq15ZRWhsplLhqpfJvTHa4KnaIxKwulLEgSwTVKup1h
	nPz3X4HhxUKEW/5G/4AhD4DG8l0lLyYigH9EydMBWyNXm594viI+AesYMIZ7PgIWIFaJ
	uy7UENWdqTPuYdmUxaeJE7OVLEHZAenSN7u2g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-transfer-encoding;
	bh=REYEABqcniCXwYFAuCyUnyrYdFnlJZ7QqK6yi3SI0wU=;
	b=VkVq6IfdA/TXF9c7BXROLU4/gmAFroGwqbWkqrFCBDGif88Uuo7YNX51UODvei25me
	jZML/nyjkZwNQQoKRxbwm6mfBn8naTRFbX1Xq3KZANbWpiGPMSOPSDEZB8/MyDOA/0SK
	T3EOp+KAvocVryhPrZQ4DSeL21W5r69g/+FUM9vqxQHCcVWrdyxLtgl0T6u1jmNl41D+
	96kkSVgKJlHWyRDPRCGLbpQW4OAyYJ8jkCXaM6j80te3kGrhE6gytKZL2UfhV8R7sNrL
	nGVrwYJhUNtomZwyvBkvVQI+UywEszuWt5+jeHdBqVQyOF8Amg50GqoSQ2sOj1H6Q2Mt
	5oTA==
X-Gm-Message-State: ALoCoQkZvAewJ5crD/1Y/n1xy6mW4LAUQELtSSdGGyTTZL8igGfDIc8MhXY+kIvf5RJBsEEf7eyV
X-Received: by 10.180.93.37 with SMTP id cr5mr4860508wib.76.1413285281006;
	Tue, 14 Oct 2014 04:14:41 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.218.110]) by mx.google.com with ESMTPSA id
	bc5sm17871796wjb.14.2014.10.14.04.14.39 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 14 Oct 2014 04:14:40 -0700 (PDT)
Date: Tue, 14 Oct 2014 14:14:43 +0300
From: Beeblebrox <zaphod@berentweb.com>
To: grub-devel <grub-devel@gnu.org>
Subject: grub-core compile error on FreeBSD
Message-ID: <20141014141443.10bac3ac@rsbsd.rsb>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22c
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
X-List-Received-Date: Tue, 14 Oct 2014 11:14:57 -0000

Git repo is at latest head. compile fails due to "missing field 'components=
' initializer":

gmake[2]: Entering directory '/asp/git/grub/grub-core'
gmake  all-am
gmake[3]: Entering directory '/asp/git/grub/grub-core'
cc -DHAVE_CONFIG_H -I. -I..  -Wall -W -I../include -I../include  -DGRUB_MAC=
HINE_PCBIOS=3D1 -DGRUB_MACHINE=3DI386_PC -m32 -nostdinc -isystem /usr/lib/i=
nclude -DGRUB_FILE=3D\"loader/i386/pc/linux.c\" -I. -I. -I.. -I.. -I../incl=
ude -I../include -I../grub-core/lib/libgcrypt-grub/src/     -Os -Wall -W -W=
shadow -Wpointer-arith -Wundef -Wchar-subscripts -Wcomment -Wdeprecated-dec=
larations -Wdisabled-optimization -Wdiv-by-zero -Wfloat-equal -Wformat-extr=
a-args -Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-declar=
ation -Wimplicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -Wm=
ultichar -Wparentheses -Wreturn-type -Wsequence-point -Wshadow -Wsign-compa=
re
-Wswitch -Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function -Wunused-=
label -Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-strings =
-Wnested-externs -Wstrict-prototypes -g -Wredundant-decls -Wmissing-prototy=
pes -Wmissing-declarations
 -Wextra -Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast -Win=
valid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla -Wpointer=
-to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-register-var -W=
pointer-sign -Wmissing-include-dirs -Wmissing-prototypes -Wmissing-declarat=
ions -Wformat=3D2 -march=3Di386 -m32 -freg-struct-return -mno-mmx -mno-sse =
-mno-sse2 -mno-3dnow -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables -f=
no-stack-protector -Werror     -ffreestanding   -MT loader/i386/pc/linux16_=
module-linux.o -MD -MP -MF loader/i386/pc/.deps-core/linux16_module-linux.T=
po -c -o loader/i386/pc/linux16_module-linux.o `test -f 'loader/i386/pc/lin=
ux.c' || echo './'`loader/i386/pc/linux.c
loader/i386/pc/linux.c:391:54: error: missing field 'components' initializer
      [-Werror,-Wmissing-field-initializers]
  struct grub_linux_initrd_context initrd_ctx =3D { 0, };
                                                     ^
1 error generated.
Makefile:33097: recipe for target 'loader/i386/pc/linux16_module-linux.o' f=
ailed
gmake[3]: *** [loader/i386/pc/linux16_module-linux.o] Error 1
gmake[3]: Leaving directory '/asp/git/grub/grub-core'
Makefile:22888: recipe for target 'all' failed
gmake[2]: *** [all] Error 2
gmake[2]: Leaving directory '/asp/git/grub/grub-core'
Makefile:11537: recipe for target 'all-recursive' failed
gmake[1]: *** [all-recursive] Error 1
gmake[1]: Leaving directory '/asp/git/grub'
Makefile:3933: recipe for target 'all' failed
gmake: *** [all] Error 2

