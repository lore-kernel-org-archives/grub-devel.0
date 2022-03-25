Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nXe7a-0004dh-FU
	for mharc-grub-devel@gnu.org; Fri, 25 Mar 2022 03:12:30 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50712)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nXe7S-0004Xl-9l
 for grub-devel@gnu.org; Fri, 25 Mar 2022 03:12:28 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:43999 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nXe7Q-0001C3-8k
 for grub-devel@gnu.org; Fri, 25 Mar 2022 03:12:21 -0400
Received: from [192.168.0.3] (ip5f5aef76.dynamic.kabel-deutschland.de
 [95.90.239.118])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 97B6861E64846
 for <grub-devel@gnu.org>; Fri, 25 Mar 2022 08:12:16 +0100 (CET)
Message-ID: <2627a8bf-45b0-f474-82b2-8b921f8ac24a@molgen.mpg.de>
Date: Fri, 25 Mar 2022 08:12:16 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.7.0
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: grub-devel@gnu.org
Subject: clang build fails with `../grub-core/lib/gnulib/regex.h:682:20:
 error: variable length array used [-Werror,-Wvla]`
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 25 Mar 2022 07:12:29 -0000

Dear GRUB folks,


On Debian sid/unstable clang 13.0.1 fails to build GRUB due to a problem 
in Gnulib:

```
$ git log --oneline -1 --no-decorate
7c316e183 term/efi/console: Do not set cursor until the first text output
$ ./configure --with-platform=coreboot CC=clang && make
[…]
clang -DHAVE_CONFIG_H -I. -I..  -Wall -W  -DGRUB_MACHINE_COREBOOT=1 
-DGRUB_MACHINE=I386_COREBOOT -m32 -msoft-float -Xclang -msoft-float 
-Xclang -no-implicit-float -nostdinc -isystem 
/usr/lib/llvm-13/lib/clang/13.0.1/include -I../include -I../include 
-DGRUB_FILE=\"commands/regexp.c\" -I. -I. -I.. -I.. -I../include 
-I../include -I../grub-core/lib/libgcrypt-grub/src/ 
-I../grub-core/lib/posix_wrap -I../grub-core/lib/gnulib 
-I../grub-core/lib/gnulib  -D_FILE_OFFSET_BITS=64 -std=gnu99 -fno-common 
-Os -m32 -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts 
-Wcomment -Wdeprecated-declarations -Wdisabled-optimization 
-Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -Wformat-security 
-Wformat-y2k -Wimplicit -Wimplicit-function-declaration -Wimplicit-int 
-Wmain -Wmissing-braces -Wmissing-format-attribute -Wmultichar 
-Wparentheses -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare 
-Wswitch -Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function 
-Wunused-label -Wunused-parameter -Wunused-value  -Wunused-variable 
-Wwrite-strings -Wnested-externs -Wstrict-prototypes -g 
-Wredundant-decls -Wmissing-prototypes -Wmissing-declarations  -Wextra 
-Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast 
-Winvalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla 
-Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros 
-Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs 
-Wmissing-prototypes -Wmissing-declarations -Wformat=2 -march=i386 
-falign-functions=1 -freg-struct-return -mno-mmx -mno-sse -mno-sse2 
-mno-sse3 -mno-3dnow -fno-dwarf2-cfi-asm -mno-stack-arg-probe 
-fno-asynchronous-unwind-tables -fno-unwind-tables -fno-ident -Qn 
-Qunused-arguments -fno-stack-protector -Werror   -ffreestanding 
-fno-builtin -Wno-undef -Wno-sign-compare -Wno-unused 
-Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-code 
-Wno-conversion   -MT commands/regexp_module-regexp.o -MD -MP -MF 
commands/.deps-core/regexp_module-regexp.Tpo -c -o 
commands/regexp_module-regexp.o `test -f 'commands/regexp.c' || echo 
'./'`commands/regexp.c
In file included from commands/regexp.c:28:
../grub-core/lib/gnulib/regex.h:682:20: error: variable length array 
used [-Werror,-Wvla]
                                         _REGEX_NELTS (__nmatch)],
                                                       ^~~~~~~~
../grub-core/lib/gnulib/regex.h:528:27: note: expanded from macro 
'_REGEX_NELTS'
#  define _REGEX_NELTS(n) n
                           ^
1 error generated.
make[3]: *** [Makefile:41321: commands/regexp_module-regexp.o] Fehler 1
```

I tried to use latest Gnulib (not the one defined in `bootstrap.conf`), 
but the error remains.

How to deal with that, if I am unsure how to fix it? Report it to the 
Gnulib folks?


Kind regards,

Paul

