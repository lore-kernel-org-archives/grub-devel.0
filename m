Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hNhDI-0003q0-4g
	for mharc-grub-devel@gnu.org; Mon, 06 May 2019 13:15:40 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33114)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hNhDF-0003o4-DD
	for grub-devel@gnu.org; Mon, 06 May 2019 13:15:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hNhDE-0002mV-AG
	for grub-devel@gnu.org; Mon, 06 May 2019 13:15:37 -0400
Received: from mail-it1-x141.google.com ([2607:f8b0:4864:20::141]:50369)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <neil@nmacleod.com>) id 1hNhDD-0002kz-TC
	for grub-devel@gnu.org; Mon, 06 May 2019 13:15:36 -0400
Received: by mail-it1-x141.google.com with SMTP id q14so21606903itk.0
	for <grub-devel@gnu.org>; Mon, 06 May 2019 10:15:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=nmacleod-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:from:date:message-id:subject:to;
	bh=NnwWZjbHqELoSf6t6tRaJ4Pf5w9f/stXFDgy3K/4cAc=;
	b=duh8q6HxTo5jlzs0BieXAigFXFpVelM29hPfmLkzRndyERBfqltK96OkDYptfRbG9e
	alBeoC1y+8DS3qRH/vMvmwkMDLCttOpcA4R3OXtTe8HrAXiQPK60Gt4LA6Xkc9VdPCoG
	JZksozAW7JjZjBII7/Dn9d7u6LO1IZGYFJzIloDkwwOugKEF3ljKSbmKEI6ZStR87yQG
	uQpLkvu4Y1g93EjtWkchzi1ZklUvu5FGEHWU0x16GB5JfD38YQi4SMBomIvMkRE2bXMD
	aTfkXXejmlCUhnfCdmRM98E5pYimzjPDu2Wyf/rPl4I5kCoU9pEP5udgdQ4sDQfvgIYE
	gLtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=NnwWZjbHqELoSf6t6tRaJ4Pf5w9f/stXFDgy3K/4cAc=;
	b=txsXpl4gxFjMNpWrHTfrkbp+Y4roFq3dveq67JbY/Ge45eakqlPKj3qXPU4TZEUwYB
	hVN41oBrEpeDKEZA4fj+F/+GCst2YY0KiLc08H6YpSb6SKs4K77GfGF8A7+DFP3KGfmx
	9p7NYM8PrJvHCneI+nGXFil496daVz1l+65Ww/AUK26AyEIQGBp0sGkCQg5TnkznO1rN
	j7S4B6FgO37kUzN6rarmmmf6YsEt30dvyvzqLIxcJvjVrpZ3CDhC/4uCYPlXIVmTxxcE
	S5w+XRPsZmF7LC940LXW0GjpISGZxP24LX9YiQNEYyzhrN+U+eqINiDGmYYV1scaWn2o
	iAqw==
X-Gm-Message-State: APjAAAUOQt4/UXIaCAuRoBx78nmNfjMY2AXdmw8TWrqbS8g8IJYC4y0P
	mTx31uVKeXfvpujKMNddRcUsGceypRuoSEzotdwS1+8nqr4=
X-Google-Smtp-Source: APXvYqwfXwullV4VmsYgqYiySotsdUzD0TTZl5WHLsCqfGCrJw2QVQ7yxZ55z6AIQHWPoOuSEstLZAN7Fgf6ip9HKQk=
X-Received: by 2002:a24:610b:: with SMTP id s11mr16799737itc.156.1557162933751;
	Mon, 06 May 2019 10:15:33 -0700 (PDT)
MIME-Version: 1.0
From: Neil MacLeod <neil@nmacleod.com>
Date: Mon, 6 May 2019 18:15:18 +0100
Message-ID: <CAFbqK8kGy1RuMOBMsqRRiOjX-eVYfru7WKyV27p+MqNpBAxWZQ@mail.gmail.com>
Subject: gcc9.1 and f2fs
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::141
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
X-List-Received-Date: Mon, 06 May 2019 17:15:38 -0000

With the latest grub HEAD (620857c4dccb8f0548cdb855f6b2f46ebea3919e)
I'm getting the following compilation error with gcc-9.1:

/home/ubuntu/projects/LibreELEC.tv/build.LibreELEC-Generic.x86_64-9.1-devel/toolchain/bin/x86_64-libreelec-linux-gnu-gcc
-DHAVE_CONFIG_H -I.  -Wall -W -DGRUB_UTIL=1 -D_FILE_OFFSET_BITS=64
-I./include -DGRUB_FILE=\"grub-core/fs/xfs.c\" -I. -I. -I. -I.
-I./include -I./include -I./grub-core/lib/libgcrypt-grub/src/
-I./grub-core/lib/minilzo -I./grub-core/lib/xzembed
-I./grub-core/lib/zstd -DMINILZO_HAVE_CONFIG_H -D_FILE_OFFSET_BITS=64
-fno-builtin-gettext -Wall -W -Wshadow -Wpointer-arith -Wundef
-Wchar-subscripts -Wcomment -Wdeprecated-declarations
-Wdisabled-optimization -Wdiv-by-zero -Wfloat-equal
-Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit
-Wimplicit-function-declaration -Wimplicit-int -Wmain -Wmissing-braces
-Wmissing-format-attribute -Wmultichar -Wparentheses -Wreturn-type
-Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs
-Wunknown-pragmas -Wunused -Wunused-function -Wunused-label
-Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-strings
-Wnested-externs -Wstrict-prototypes -Wcast-align  -Wextra
-Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast
-Winvalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla
-Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros
-Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs
-Wmissing-prototypes -Wmissing-declarations -Wformat=2 -Werror
-fno-builtin -Wno-undef
-I/home/ubuntu/projects/LibreELEC.tv/build.LibreELEC-Generic.x86_64-9.1-devel/toolchain/x86_64-libreelec-linux-gnu/sysroot/usr/include
-fomit-frame-pointer -D_FILE_OFFSET_BITS=64 -MT
grub-core/fs/libgrubmods_a-xfs.o -MD -MP -MF
grub-core/fs/.deps-util/libgrubmods_a-xfs.Tpo -c -o
grub-core/fs/libgrubmods_a-xfs.o `test -f 'grub-core/fs/xfs.c' || echo
'./'`grub-core/fs/xfs.c
grub-core/fs/f2fs.c: In function 'grub_f2fs_label':
grub-core/fs/f2fs.c:1248:60: error: taking address of packed member of
'struct grub_f2fs_superblock' may result in an unaligned pointer value
[-Werror=address-of-packed-member]
 1248 |     *label = (char *) grub_f2fs_utf16_to_utf8
(data->sblock.volume_name);
      |                                                ~~~~~~~~~~~~^~~~~~~~~~~~
cc1: all warnings being treated as errors
make[3]: *** [Makefile:6943: grub-core/fs/libgrubmods_a-f2fs.o] Error 1
make[3]: *** Waiting for unfinished jobs....

Does anyone have a patch?

Full build log: http://ix.io/1Iet

Many thanks!
Neil

