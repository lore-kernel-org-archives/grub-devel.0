Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEo5k-0003Mi-Ts
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 14:34:04 -0400
Received: from [140.186.70.92] (port=58481 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEo5h-0002ws-GR
	for grub-devel@gnu.org; Wed, 19 May 2010 14:34:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEo50-0002yr-H0
	for grub-devel@gnu.org; Wed, 19 May 2010 14:33:19 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:50673)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEo50-0002yk-Bd
	for grub-devel@gnu.org; Wed, 19 May 2010 14:33:18 -0400
Received: by ewy8 with SMTP id 8so2195087ewy.8
	for <grub-devel@gnu.org>; Wed, 19 May 2010 11:33:16 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.80.140 with SMTP id t12mr3548076ebk.7.1274293996163; Wed, 
	19 May 2010 11:33:16 -0700 (PDT)
Received: by 10.213.28.76 with HTTP; Wed, 19 May 2010 11:33:15 -0700 (PDT)
X-Originating-IP: [93.203.38.66]
In-Reply-To: <4BF42759.1010503@gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<AANLkTinv0YLZWLLiv2uBS08qPpSTC4z_qhYY2fY-UFm7@mail.gmail.com>
	<4BF2DE4F.7070209@gmail.com>
	<AANLkTilWh112M9zv62M021h_b3vrQGwutWzRArCa83Qb@mail.gmail.com>
	<4BF2F68E.8090906@gmail.com>
	<AANLkTin9J7QOZKkJfRBwH8M6K_s6sAQ2QNBAX61NSuEj@mail.gmail.com>
	<AANLkTilE-pmPXwkzqasVLGIkVixUF1KmF2sVmk8k4t0I@mail.gmail.com>
	<4BF42759.1010503@gmail.com>
Date: Wed, 19 May 2010 20:33:15 +0200
Message-ID: <AANLkTilM_rdrTmH_NP-TZYGX2vrtnc4XSQ-zse_sKffd@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Are BSD partitions not supported?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 May 2010 18:34:03 -0000

2010/5/19 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Mailer. Now I attach it

Ah, thanks. Patches fine now. I get a compile error:

gcc  -nostdlib -static-libgcc  -m32 -Wl,-r,-d -o pre-regexp.o
regexp_mod-gnulib_regex.o regexp_mod-commands_regexp.o
nm -g --defined-only -P -p pre-regexp.o | sed 's/^\([^ ]*\).*/\1
regexp/' > def-regexp.lst
gcc -Icommands -I./commands -I./include -I. -I./include -Wall -W
-ffreestanding  -Os -DGRUB_MACHINE_PCBIOS=3D1 -DMACHINE=3DI386_PC -Wall -W
-Wshadow -Wpointer-arith -Wmissing-prototypes                -Wundef
-Wstrict-prototypes -g -falign-jumps=3D1 -falign-loops=3D1
-falign-functions=3D1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -m32
-fno-stack-protector -mno-stack-arg-probe -Werror -mrtd -mregparm=3D3
-DGRUB_FILE=3D\"commands/terminal.c\" -MD -c -o
terminal_mod-commands_terminal.o commands/terminal.c
cc1: warnings being treated as errors
commands/terminal.c: In function 'grub_cmd_terminal_input':
commands/terminal.c:204: warning: dereferencing type-punned pointer
will break strict-aliasing rules
commands/terminal.c:205: warning: dereferencing type-punned pointer
will break strict-aliasing rules
commands/terminal.c: In function 'grub_cmd_terminal_output':
commands/terminal.c:219: warning: dereferencing type-punned pointer
will break strict-aliasing rules
commands/terminal.c:220: warning: dereferencing type-punned pointer
will break strict-aliasing rules
gmake: *** [terminal_mod-commands_terminal.o] Error 1

Maybe because FreeBSD's system gcc is older?

$ gcc --version
gcc (GCC) 4.2.1 20070719  [FreeBSD]
Copyright (C) 2007 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

I can try to compile it with a newer gcc, but it'll take some time
to compile gcc first...

Thanks,
-cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

