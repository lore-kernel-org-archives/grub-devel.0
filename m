Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xe4WH-0000Ar-Lt
	for mharc-grub-devel@gnu.org; Tue, 14 Oct 2014 12:00:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42223)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Xe4W8-0008Lf-7j
	for grub-devel@gnu.org; Tue, 14 Oct 2014 12:00:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Xe4W0-00011q-HZ
	for grub-devel@gnu.org; Tue, 14 Oct 2014 12:00:08 -0400
Received: from mail-wi0-x232.google.com ([2a00:1450:400c:c05::232]:61136)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Xe4W0-00011e-Ad
	for grub-devel@gnu.org; Tue, 14 Oct 2014 12:00:00 -0400
Received: by mail-wi0-f178.google.com with SMTP id h11so7282338wiw.5
	for <grub-devel@gnu.org>; Tue, 14 Oct 2014 08:59:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type:content-transfer-encoding;
	bh=HDu2HeEf6YhxIpZABz91Po0AQc4veTwN/xdHbFxD9XQ=;
	b=iEF2vyFFRsxq6o0saxqgjMlEAbirsQbjF5ByT8VM/G5iVLkq9Bgldlz6ncdGrIcQyL
	XqH5Irxw+n5lR335CIEt7wREAndqTEvkqbe1tDPDFCR3cQj9WmeQK7Gumu7MVOnM5FZo
	vSpk3FGc3Qw2qS80y0nMjVXiyKZcYp5acn+fg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=HDu2HeEf6YhxIpZABz91Po0AQc4veTwN/xdHbFxD9XQ=;
	b=JJgRSyzNpe/ZD0WQKU0riAuWkdWv7JcAZ0WOwDs3FUJH4ZXTFORX+EaNzLvujmDokT
	kqWe50b1A/AR64UeHG+mGMXuKcJ7PE9lZzrYl4YDy9khioi9wkcsKuRgmrrSgkYbtdBj
	mMQnO/YMTmylgfye6WnrFqqaEWngwiu94oL8YeUtriwQwoe7p2fD8cxKBXO69PrJsQ0y
	mZTlDRwRUsF3aPW7mYLjWrfksSqU/O3iexksf7ri0tBIC4VoG4ws0EYldGGvpMY+pXo5
	4ultpvJqg+HdjCqyowmNY6gextgJfxmsacs2mhoxm9HfxNqpNLMNO+5RP0oLxR7bQPad
	LmQA==
X-Gm-Message-State: ALoCoQmm8ybW2XHxI5muXSnsFplNLv4G0lNQ5oyh0B5vJp/WSnaFdyty5vDf9IXfvwZG9OdNcKfi
X-Received: by 10.180.36.38 with SMTP id n6mr6221332wij.27.1413302398658;
	Tue, 14 Oct 2014 08:59:58 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.218.110]) by mx.google.com with ESMTPSA id
	bg10sm20631405wjc.47.2014.10.14.08.59.56 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 14 Oct 2014 08:59:57 -0700 (PDT)
Date: Tue, 14 Oct 2014 18:59:59 +0300
From: Beeblebrox <zaphod@berentweb.com>
To: grub-devel <grub-devel@gnu.org>
Subject: Re: grub-core compile error on FreeBSD
Message-ID: <20141014185959.050db631@rsbsd.rsb>
In-Reply-To: <20141014141443.10bac3ac@rsbsd.rsb>
References: <20141014141443.10bac3ac@rsbsd.rsb>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::232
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
X-List-Received-Date: Tue, 14 Oct 2014 16:00:14 -0000

> And your compiler and version is ... ?

What I posted previously was from (clang version 3.4.1)

When I use gcc (gcc version 4.8.3) by invoking "USE_GCC=3Dany", the error i=
s:

gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W -I../include -I../include  -DGRUB_MA=
CHINE_PCBIOS=3D1 -DGRUB_MACHINE=3DI386_PC -m32 -DGRUB_FILE=3D\"net/http.c\"=
 -I. -I. -I.. -I.. -I../include -I../include -I../grub-core/lib/libgcrypt-g=
rub/src/     -Os -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscript=
s -Wcomment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero=
 -Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplici=
t -Wimplicit-function-declaration -Wimplicit-int -Wmain -Wmissing-braces -W=
missing-format-attribute -Wmultichar -Wparentheses -Wreturn-type -Wsequence=
-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pragmas -Wunu=
sed -Wunused-function -Wunused-label -Wunused-parameter -Wunused-value  -Wu=
nused-variable -Wwrite-strings -Wnested-externs -Wstrict-prototypes -g -Wre=
dundant-decls -Wmissing-prototypes -Wmissing-declarations  -Wextra -Wattrib=
utes -Wendif-labels -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wmissi=
ng-field-initializers -Wnonnull -Woverflow -Wvla -Wpointer-to-int-cast
-Wstrict-aliasing -Wvariadic-macros -Wvolatile-register-var -Wpointer-sign =
-Wmissing-prototypes -Wmissing-declarations -Wformat=3D2 -march=3Di386 -m32=
 -mrtd -mregparm=3D3 -falign-jumps=3D1 -falign-loops=3D1 -falign-functions=
=3D1 -freg-struct-return -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -fno-dwarf2=
-cfi-asm -fno-asynchronous-unwind-tables -Qn -fno-stack-protector -Wtrampol=
ines -Werror     -ffreestanding   -MT
net/http_module-http.o -MD -MP -MF net/.deps-core/http_module-http.Tpo -c -=
o net/http_module-http.o `test -f 'net/http.c' || echo './'`net/http.c
In file included from ../include/grub/misc.h:24:0,
                 from net/http.c:19:
../include/grub/types.h:22:20: fatal error: config.h: No such file or direc=
tory
 #include <config.h>
                    ^
compilation terminated.
Makefile:30997: recipe for target 'net/http_module-http.o' failed
gmake[3]: *** [net/http_module-http.o] Error 1
gmake[3]: Leaving directory '/asp/git/grub/grub-core'
Makefile:22888: recipe for target 'all' failed
gmake[2]: *** [all] Error 2
gmake[2]: Leaving directory '/asp/git/grub/grub-core'
Makefile:11537: recipe for target 'all-recursive' failed
gmake[1]: *** [all-recursive] Error 1
gmake[1]: Leaving directory '/asp/git/grub'
Makefile:3933: recipe for target 'all' failed
gmake: *** [all] Error 2

--=20
FreeBSD_amd64_11-Current_RadeonKMS

