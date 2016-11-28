Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBOY6-0005zZ-3J
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2016 11:12:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51531)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cBOXy-0005vE-JT
	for grub-devel@gnu.org; Mon, 28 Nov 2016 11:12:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cBOXt-0007BD-NC
	for grub-devel@gnu.org; Mon, 28 Nov 2016 11:12:50 -0500
Received: from mail-oi0-x22d.google.com ([2607:f8b0:4003:c06::22d]:35112)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1cBOXt-00079V-EM
	for grub-devel@gnu.org; Mon, 28 Nov 2016 11:12:45 -0500
Received: by mail-oi0-x22d.google.com with SMTP id b126so155338405oia.2
	for <grub-devel@gnu.org>; Mon, 28 Nov 2016 08:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=4HVw4v94yvOM+LppqRtPvFVe+ApN0kt5A86woTrnHPg=;
	b=llqJDs4fnwbeQ9fXWkQDPc3EFzxCaDDOWFl7RhSjo5StbmTk3p/srUmdXQ+Mhilr4w
	6A072AYW7AcLYz9T3a6Uuc98o8VaYR+gk6fYLc68Hp9NF4X9MxzV7Gb/oddnkRqRpAFf
	B8R/IWhT9G29SDap8cWUZu2QlGJtiBvGfMA/k8xriV8E1ObRErB9XLy3ChPrcoYQO55E
	WszAGB0T8J92UEpgsshTrvwaYpvEYxBsR+h3G4S2wxq6yjhnEu5fhFnV6yZMhzVbpmbr
	/Pte9QWQgq02da1AtrG4KV/7xmmZ5qEzAVlY+8IzO+JY1buPi/yrfzpl/XI1mnhRKHu7
	bRgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=4HVw4v94yvOM+LppqRtPvFVe+ApN0kt5A86woTrnHPg=;
	b=kuluXkLvYi+im3RlccUKUFTakue3R1YqeGmvw2VO8gOez+wF35Wc7Gb0YK6s2+Nt3v
	55tLuLhRI+7kZQgiebIbagvTstYDtYeRb+k5h3PKGvkC6OXILSUBiWLf4Yj8yUBy9zgw
	bUthqHt5QMEMymnJe8YsXPC694vPY7TC2V02aBLE/s1K5Q3u+Zwp7YVqrqe1CeTEkugf
	KDJFqSdsrOum9Pc1X81xXVeV2FAAnyQbZng5MbyxSW5I+wdJhfT1IudYljF4n90fFyxH
	3+gL/sv+vP675geb5fD/CJyYptfYJ2Vvnes6IdUiGarMMZBiZEwC9yF+xd+RLDvQgAGx
	oLOw==
X-Gm-Message-State: AKaTC00wgn2j2FUJVki1vcr07gcPl9jHhfLNw2Qhh0zyDX1eEIL3ND6CM0n6HBeGWYqamqDTsBfLVib1nV1YJQ==
X-Received: by 10.202.59.138 with SMTP id i132mr10637671oia.182.1480349552924; 
	Mon, 28 Nov 2016 08:12:32 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.135.163 with HTTP; Mon, 28 Nov 2016 08:12:32 -0800 (PST)
X-Originating-IP: [2001:470:40ba:21:3ac4:8ae4:383f:9873]
In-Reply-To: <1480178885.8833.147.camel@users.sourceforge.net>
References: <1480178885.8833.147.camel@users.sourceforge.net>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Mon, 28 Nov 2016 09:12:32 -0700
Message-ID: <CAANLjFr7TNX7ORkZMBn6-XDzFxZ7gLuNGS2Bu+fQSMZwHEd6ig@mail.gmail.com>
Subject: Re: Fails to build with GCC from Debian Sid/unstable: `/usr/bin/ld:
	-r and -pie may not be used together`
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::22d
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
X-List-Received-Date: Mon, 28 Nov 2016 16:12:56 -0000

I just did

CC=3D"/usr/bin/gcc -no-pie" ./configure

and got around the issue. This is from memory so it may not be 100% correct=
.
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1


On Sat, Nov 26, 2016 at 9:48 AM, Paul Menzel
<paulepanter@users.sourceforge.net> wrote:
> Dear GRUB folks,
>
>
> Using Debian Sid/unstable with GCC 6.2, which has PIE enabled by
> default *in Debian* since some time [1], building GRUB for the platform
> *coreboot* fails.
>
> ```
> $ gcc --version
> gcc (Debian 6.2.1-5) 6.2.1 20161124
> [=E2=80=A6]
> $ ld --version
> GNU ld (GNU Binutils for Debian) 2.27.51.20161124
> [=E2=80=A6]
> $ git log --oneline | head -1
> 0d23457 efi: Move fdt helper into own file
> $ ./autogen.sh
> [=E2=80=A6]
> $ mkdir build
> $ cd build
> $ ../configure --with-platform=3Dcoreboot
> [=E2=80=A6]
> $ make -j
> [=E2=80=A6]
> gcc -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W  -DGRUB_MACHINE_=
COREBOOT=3D1 -DGRUB_MACHINE=3DI386_COREBOOT -m32 -nostdinc -isystem /usr/li=
b/gcc/i686-linux-gnu/6/include -I../../include -I../include -DGRUB_FILE=3D\=
"bus/usb/serial/common.c\" -I. -I../../grub-core -I.. -I../.. -I../../inclu=
de -I../include -I../../grub-core/lib/libgcrypt-grub/src/    -D_FILE_OFFSET=
_BITS=3D64 -Os -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts =
-Wcomment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -=
Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit =
-Wimplicit-function-declaration -Wimplicit-int -Wmain -Wmissing-braces -Wmi=
ssing-format-attribute -Wmultichar -Wparentheses -Wreturn-type -Wsequence-p=
oint -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pragmas -Wunuse=
d -Wunused-function -Wunused-label -Wunused-parameter -Wunused-value  -Wunu=
sed-variable -Wwrite-strings -Wnested-externs -Wstrict-prototypes -g -Wredu=
ndant-decls -Wmissing-prototypes -Wmissing-declarations  -Wextra -Wattribut=
es -Wendif-labels -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wmissing=
-field-initializers -Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstri=
ct-aliasing -Wvariadic-macros -Wvolatile-register-var -Wpointer-sign -Wmiss=
ing-include-dirs -Wmissing-prototypes -Wmissing-declarations -Wformat=3D2 -=
march=3Di386 -m32 -mrtd -mregparm=3D3 -falign-jumps=3D1 -falign-loops=3D1 -=
falign-functions=3D1 -freg-struct-return -mno-mmx -mno-sse -mno-sse2 -mno-s=
se3 -mno-3dnow -msoft-float -fno-dwarf2-cfi-asm -mno-stack-arg-probe -fno-a=
synchronous-unwind-tables -fno-unwind-tables -Qn -fno-PIE -fno-pie -fno-sta=
ck-protector -Wtrampolines -Werror   -ffreestanding   -MT bus/usb/serial/us=
bserial_common_module-common.o -MD -MP -MF bus/usb/serial/.deps-core/usbser=
ial_common_module-common.Tpo -c -o bus/usb/serial/usbserial_common_module-c=
ommon.o `test -f 'bus/usb/serial/common.c' || echo '../../grub-core/'`bus/u=
sb/serial/common.c
> /usr/bin/ld: -r and -pie may not be used together
> collect2: error: ld returned 1 exit status
> Makefile:27010: die Regel f=C3=BCr Ziel =E2=80=9Etrig.module=E2=80=9C sch=
eiterte
> make[3]: *** [trig.module] Fehler 1
> make[3]: *** Es wird auf noch nicht beendete Prozesse gewartet...
> [=E2=80=A6]
> ```
>
> Should PIE be disabled explicitly?
>
>
> Thanks,
>
> Paul
>
>
> [1] https://bugs.debian.org/835148
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

