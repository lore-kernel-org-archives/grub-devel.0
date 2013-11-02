Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VcW6W-0001nI-JC
	for mharc-grub-devel@gnu.org; Sat, 02 Nov 2013 03:58:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40954)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VcW6P-0001lq-0a
	for grub-devel@gnu.org; Sat, 02 Nov 2013 03:58:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VcW6J-0004zq-A0
	for grub-devel@gnu.org; Sat, 02 Nov 2013 03:58:36 -0400
Received: from mail-qa0-x22e.google.com ([2607:f8b0:400d:c00::22e]:47077)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VcW6J-0004zm-4z
	for grub-devel@gnu.org; Sat, 02 Nov 2013 03:58:31 -0400
Received: by mail-qa0-f46.google.com with SMTP id j15so1109306qaq.19
	for <grub-devel@gnu.org>; Sat, 02 Nov 2013 00:58:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=u6NZ/IGyTyiVVhOXHU0nZjMmdWbwEga07GiSF1xEK50=;
	b=iIb6sG8xhcElx3NY7CB/CZfOhYEUZT34KrEKY+abNwBStW7EoCAo6WJWtIi3iVVkmd
	0vchhgRMT5AcpoqgEQt86jBywj/Lp5zLBhWqHYXg/oW8VORkWQKIhxQiAwANTf2j2j41
	IWJGS/xdgnHngVojX41S7WyTVv662Bg+gU1YE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:cc:content-type;
	bh=u6NZ/IGyTyiVVhOXHU0nZjMmdWbwEga07GiSF1xEK50=;
	b=bWcjDiGTHeIs/2MZDL6eo26JRgiIBR7mgshfOozb4ZKjZQCkiI5cNhug+Gvo+YBrqc
	MrVyJnrKERPyeK43EcMHuZwD+6kcQUtZIaGRzGTJCXXGKtxVXUFDmpDBf8B+ngTq+h77
	qJbN+z9ozvGrpyJO7GkbNRAQZxYMfhgx4ASGyrufdKFTsJ07ACA0GhG7FBT6sIS16qAC
	aCQ+5WGWrQ+YnkmdWcx0N9LXUTMINUUrsYlFS1AkY4HlRUcWnBAgjV77asqfAIBMD6lU
	hVopUZ1tgHNvbqSCj+4+YuiycF4lThT69Enn4L2b7cSq5ZEm3US1mQhhsNdM9zRxHp4X
	8IQQ==
X-Gm-Message-State: ALoCoQkD0l++bqfGjaC7SIJmb7SXwNJN56PzTGS1sJ23iTqajYr83xFLMm9OiDiH5rmp0Cl0R4WZ
MIME-Version: 1.0
X-Received: by 10.49.131.39 with SMTP id oj7mr8934351qeb.40.1383379110219;
	Sat, 02 Nov 2013 00:58:30 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.224.42.79 with HTTP; Sat, 2 Nov 2013 00:58:30 -0700 (PDT)
X-Originating-IP: [94.123.69.185]
In-Reply-To: <CAPSTskv+fcbo6_LgFmH1rJoYnx9nFw3kNEsjcau=9rDNAkL1vw@mail.gmail.com>
References: <CAPSTskuvM_-jYXgr=Biu4VRApHmsaaAjeMo5ZR-XMdN4Qrge8Q@mail.gmail.com>
	<20131031213211.4e91c3d1@opensuse.site>
	<CAPSTskv+fcbo6_LgFmH1rJoYnx9nFw3kNEsjcau=9rDNAkL1vw@mail.gmail.com>
Date: Sat, 2 Nov 2013 09:58:30 +0200
X-Google-Sender-Auth: 34Fx2xFGuwM_rQwzXj_UVqwWdjw
Message-ID: <CAPSTsktA8+KKtuxdT7gLh7qRdDJdG4wfRjeMSkj_Jgkyt03yFw@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22e
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 02 Nov 2013 07:58:43 -0000

Per your suggestion, I ran:
$ ./autogen.sh --disable-werror
$ ./configure --disable-werror
$ gmake  => breaks with below. (also tried with $ gmake -Wno-error).
Where to go from here?

gmake  all-am
gmake[3]: Entering directory `/asp/git/grub/grub-core'
gcc -DHAVE_CONFIG_H -I. -I..   -Wall -W -I../include -I../include
-DGRUB_MACHINE_PCBIOS=1 -DGRUB_MACHINE=I386_PC
-DGRUB_TARGET_CPU_I386=1 -m32 -nostdinc -isystem /usr/include
-DGRUB_FILE=\"gnulib/regex.c\" -I. -I. -I.. -I.. -I../include
-I../include -I../grub-core/lib/libgcrypt-grub/include
-I../grub-core/lib/libgcrypt-grub/src/  -I../grub-core/lib/posix_wrap
-I../grub-core/gnulib -I../grub-core/gnulib
-I/usr/local/include  -Os -Wall -W -Wshadow -Wold-style-definition
-Wpointer-arith -Wundef -Wextra -Wattributes -Wcast-align
-Wchar-subscripts -Wcomment -Wdeprecated-declarations
-Wdisabled-optimization -Wdiv-by-zero -Wendif-labels -Wfloat-equal
-Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit
-Wimplicit-function-declaration -Wimplicit-int -Winit-self
-Wint-to-pointer-cast -Winvalid-pch -Wmain -Wmissing-braces
-Wmissing-field-initializers -Wmissing-format-attribute -Wmultichar
-Wnonnull -Woverflow -Wparentheses -Wpointer-arith
-Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow
-Wsign-compare -Wstrict-aliasing -Wswitch -Wtrigraphs -Wundef
-Wunknown-pragmas -Wunused -Wunused-function -Wunused-label
-Wunused-parameter -Wunused-value  -Wunused-variable -Wvariadic-macros
-Wvolatile-register-var -Wwrite-strings -Wnested-externs
-Wstrict-prototypes -Wpointer-sign -g -Wredundant-decls
-Wmissing-prototypes -Wmissing-declarations -falign-jumps=1
-falign-loops=1 -falign-functions=1 -mno-mmx -mno-sse -mno-sse2
-mno-3dnow -m32 -fno-stack-protector -mno-stack-arg-probe
-Wtrampolines  -mrtd -mregparm=3 -freg-struct-return
-Dfloat=__grub_poison -Ddouble=__grub_poison -fno-builtin -fno-builtin
-Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-parameter
-Wno-redundant-decls -Wno-unreachable-code -Wno-conversion
-Wno-old-style-definition -Wno-unsafe-loop-optimizations
  -MT gnulib/libgnulib_a-regex.o -MD -MP -MF
gnulib/.deps-core/libgnulib_a-regex.Tpo -c -o
gnulib/libgnulib_a-regex.o `test -f 'gnulib/regex.c' || echo
'./'`gnulib/regex.c
In file included from /usr/include/sys/_types.h:33,
                 from /usr/include/stdarg.h:35,
                 from ../include/grub/misc.h:23,
                 from ../grub-core/lib/posix_wrap/sys/types.h:22,
                 from ../grub-core/gnulib/regex.h:24,
                 from gnulib/regex.c:67:
/usr/include/machine/_types.h:65: error: expected '=', ',', ';', 'asm'
or '__attribute__' before '__double_t'
/usr/include/machine/_types.h:66: error: expected '=', ',', ';', 'asm'
or '__attribute__' before '__float_t'
gmake[3]: *** [gnulib/libgnulib_a-regex.o] Error 1
gmake[3]: Leaving directory `/asp/git/grub/grub-core'
gmake[2]: *** [all] Error 2
gmake[2]: Leaving directory `/asp/git/grub/grub-core'
gmake[1]: *** [all-recursive] Error 1
gmake[1]: Leaving directory `/asp/git/grub'
gmake: *** [all] Error 2

