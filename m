Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qSujo-0005rf-VI
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2023 03:33:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qSujm-0005rQ-48
 for grub-devel@gnu.org; Mon, 07 Aug 2023 03:33:10 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qSujj-0000gV-Oq
 for grub-devel@gnu.org; Mon, 07 Aug 2023 03:33:09 -0400
Received: from [192.168.0.2] (ip5f5ae974.dynamic.kabel-deutschland.de
 [95.90.233.116])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 7A72E61E5FE01;
 Mon,  7 Aug 2023 09:32:50 +0200 (CEST)
Message-ID: <78db8e99-a303-4fb4-8218-ff3200e328e1@molgen.mpg.de>
Date: Mon, 7 Aug 2023 09:32:49 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Robbie Harwood <rharwood@redhat.com>
Subject: =?UTF-8?Q?grub-core/lib/gnulib/argp=2Eh=3A529=3A6=3A_error=3A_?=
 =?UTF-8?B?4oCYX0dMX0FUVFJJQlVURV9TUEVDX1BSSU5URl9TWVNURU3igJkgaXMgYW4gdW5y?=
 =?UTF-8?Q?ecognized_format_function_type_=5B-Werror=3Dformat=3D=5D?=
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx3.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Aug 2023 07:33:11 -0000

Dear GRUB folks,


On Debian sid/unstable with *gcc-12* 12.3.0-7, *gcc-13* 13.2.0-1, and 
*clang* 1:14.0-55.7, since commit 2b7902459803 (gnulib: Update gnulib 
version and drop most gnulib patches), I am unable to build GRUB for the 
platform *coreboot* [1]:

```
$ git clean -dfx && ./configure --with-platform=coreboot && make -j4 
default_payload.elf
[…]
*******************************************************
GRUB2 will be compiled with following components:
Platform: i386-coreboot
With devmapper support: No (need libdevmapper header)
With memory debugging: No
With disk cache statistics: No
With boot time statistics: No
efiemu runtime: Yes
grub-mkfont: Yes
grub-mount: No (need fuse or fuse3 libraries)
starfield theme: No (No DejaVu found)
With libzfs support: No (need zfs library)
Build-time grub-mkfont: Yes
With unifont from /usr/share/fonts/X11/misc/unifont.pcf.gz
With liblzma from -llzma (support for XZ-compressed mips images)
With stack smashing protector: No
*******************************************************

real	0m23,192s
user	0m15,074s
sys	0m6,481s
gcc -DHAVE_CONFIG_H -I.  -Wall -W -DGRUB_UTIL=1 -D_FILE_OFFSET_BITS=64 
-I./include -DGRUB_FILE=\"util/grub-mkstandalone.c\" -I. -I. -I. -I. 
-I./include -I./include -I./grub-core/lib/libgcrypt-grub/src/ 
-I./grub-core/lib/gnulib -I./grub-core/lib/gnulib 
-D_FILE_OFFSET_BITS=64 -std=gnu99 -fno-common  -Wall -W -Wshadow 
-Wpointer-arith -Wundef -Wchar-subscripts -Wcomment 
-Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero 
-Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k 
-Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wmain 
-Wmissing-braces -Wmissing-format-attribute -Wmultichar -Wparentheses 
-Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wswitch 
-Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label 
-Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-strings 
-Wnested-externs -Wstrict-prototypes -Wcast-align  -Wextra -Wattributes 
-Wendif-labels -Winit-self -Wint-to-pointer-cast -Winvalid-pch 
-Wmissing-field-initializers -Wnonnull -Woverflow -Wvla 
-Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros 
-Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs 
-Wmissing-prototypes -Wmissing-declarations -Wformat=2 -Werror 
-Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-parameter 
-Wno-redundant-decls -Wno-unreachable-code -Wno-conversion   -MT 
util/grub_mkstandalone-grub-mkstandalone.o -MD -MP -MF 
util/.deps-util/grub_mkstandalone-grub-mkstandalone.Tpo -c -o 
util/grub_mkstandalone-grub-mkstandalone.o `test -f 
'util/grub-mkstandalone.c' || echo './'`util/grub-mkstandalone.c
In file included from util/grub-mkstandalone.c:29:
./grub-core/lib/gnulib/argp.h:529:6: error: 
‘_GL_ATTRIBUTE_SPEC_PRINTF_SYSTEM’ is an unrecognized format function 
type [-Werror=format=]
   529 |      ;
       |      ^
./grub-core/lib/gnulib/argp.h:537:6: error: 
‘_GL_ATTRIBUTE_SPEC_PRINTF_SYSTEM’ is an unrecognized format function 
type [-Werror=format=]
   537 |      ;
       |      ^
./grub-core/lib/gnulib/argp.h:555:6: error: 
‘_GL_ATTRIBUTE_SPEC_PRINTF_SYSTEM’ is an unrecognized format function 
type [-Werror=format=]
   555 |      ;
       |      ^
./grub-core/lib/gnulib/argp.h:564:6: error: 
‘_GL_ATTRIBUTE_SPEC_PRINTF_SYSTEM’ is an unrecognized format function 
type [-Werror=format=]
   564 |      ;
       |      ^
cc1: all warnings being treated as errors
make: *** [Makefile:10872: util/grub_mkstandalone-grub-mkstandalone.o] 
Fehler 1
```

Building the default platform first

     git clean -dfx && ./bootstrap && ./configure && make

then the build for the platform *coreboot* succeeds:

     make clean && ./configure --with-platform=coreboot && make


Kind regards,

Paul

