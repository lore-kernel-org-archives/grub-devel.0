Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEoCG-0005Y8-V7
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 14:40:49 -0400
Received: from [140.186.70.92] (port=35110 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEoCD-0005Wy-C8
	for grub-devel@gnu.org; Wed, 19 May 2010 14:40:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEoC9-0004Hu-HR
	for grub-devel@gnu.org; Wed, 19 May 2010 14:40:44 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:54894)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEoC9-0004Hj-8g
	for grub-devel@gnu.org; Wed, 19 May 2010 14:40:41 -0400
Received: by ewy8 with SMTP id 8so2196998ewy.8
	for <grub-devel@gnu.org>; Wed, 19 May 2010 11:40:40 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.74.142 with SMTP id u14mr3840560ebj.72.1274294438495; Wed, 
	19 May 2010 11:40:38 -0700 (PDT)
Received: by 10.213.28.76 with HTTP; Wed, 19 May 2010 11:40:37 -0700 (PDT)
X-Originating-IP: [93.203.38.66]
In-Reply-To: <AANLkTilM_rdrTmH_NP-TZYGX2vrtnc4XSQ-zse_sKffd@mail.gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<AANLkTinv0YLZWLLiv2uBS08qPpSTC4z_qhYY2fY-UFm7@mail.gmail.com>
	<4BF2DE4F.7070209@gmail.com>
	<AANLkTilWh112M9zv62M021h_b3vrQGwutWzRArCa83Qb@mail.gmail.com>
	<4BF2F68E.8090906@gmail.com>
	<AANLkTin9J7QOZKkJfRBwH8M6K_s6sAQ2QNBAX61NSuEj@mail.gmail.com>
	<AANLkTilE-pmPXwkzqasVLGIkVixUF1KmF2sVmk8k4t0I@mail.gmail.com>
	<4BF42759.1010503@gmail.com>
	<AANLkTilM_rdrTmH_NP-TZYGX2vrtnc4XSQ-zse_sKffd@mail.gmail.com>
Date: Wed, 19 May 2010 20:40:37 +0200
Message-ID: <AANLkTik2lzjb6fSQtQxKLT74tZT29E8ED5xf3fwK6wyA@mail.gmail.com>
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
X-List-Received-Date: Wed, 19 May 2010 18:40:47 -0000

2010/5/19 C. P. Ghost <cpghost@cordula.ws>:
> 2010/5/19 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>> Mailer. Now I attach it
>
> Ah, thanks. Patches fine now. I get a compile error:
>
> gcc =A0-nostdlib -static-libgcc =A0-m32 -Wl,-r,-d -o pre-regexp.o
> regexp_mod-gnulib_regex.o regexp_mod-commands_regexp.o
> nm -g --defined-only -P -p pre-regexp.o | sed 's/^\([^ ]*\).*/\1
> regexp/' > def-regexp.lst
> gcc -Icommands -I./commands -I./include -I. -I./include -Wall -W
> -ffreestanding =A0-Os -DGRUB_MACHINE_PCBIOS=3D1 -DMACHINE=3DI386_PC -Wall=
 -W
> -Wshadow -Wpointer-arith -Wmissing-prototypes =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0-Wundef
> -Wstrict-prototypes -g -falign-jumps=3D1 -falign-loops=3D1
> -falign-functions=3D1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -m32
> -fno-stack-protector -mno-stack-arg-probe -Werror -mrtd -mregparm=3D3
> -DGRUB_FILE=3D\"commands/terminal.c\" -MD -c -o
> terminal_mod-commands_terminal.o commands/terminal.c
> cc1: warnings being treated as errors
> commands/terminal.c: In function 'grub_cmd_terminal_input':
> commands/terminal.c:204: warning: dereferencing type-punned pointer
> will break strict-aliasing rules
> commands/terminal.c:205: warning: dereferencing type-punned pointer
> will break strict-aliasing rules
> commands/terminal.c: In function 'grub_cmd_terminal_output':
> commands/terminal.c:219: warning: dereferencing type-punned pointer
> will break strict-aliasing rules
> commands/terminal.c:220: warning: dereferencing type-punned pointer
> will break strict-aliasing rules
> gmake: *** [terminal_mod-commands_terminal.o] Error 1
>
> Maybe because FreeBSD's system gcc is older?
>
> $ gcc --version
> gcc (GCC) 4.2.1 20070719 =A0[FreeBSD]
> Copyright (C) 2007 Free Software Foundation, Inc.
> This is free software; see the source for copying conditions. =A0There is=
 NO
> warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOS=
E.
>
> I can try to compile it with a newer gcc, but it'll take some time
> to compile gcc first...

Silly me, I had a gcc44 here already:

phenom# /usr/local/bin/gcc44 --version
gcc44 (GCC) 4.4.4 20100427 (prerelease)
Copyright (C) 2010 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Using that, I get this:

/usr/local/bin/gcc44 -o kernel.img kernel_img-kern_i386_pc_startup.o
kernel_img-kern_i386_misc.o kernel_img-kern_main.o
kernel_img-kern_device.o kernel_img-kern_disk.o kernel_img-kern_dl.o
kernel_img-kern_file.o kernel_img-kern_fs.o kernel_img-kern_err.o
kernel_img-kern_misc.o kernel_img-kern_mm.o kernel_img-kern_term.o
kernel_img-kern_rescue_parser.o kernel_img-kern_rescue_reader.o
kernel_img-kern_time.o kernel_img-kern_list.o
kernel_img-kern_handler.o kernel_img-kern_command.o
kernel_img-kern_corecmd.o kernel_img-kern___target_cpu__dl.o
kernel_img-kern_i386_pc_init.o kernel_img-kern_i386_pc_mmap.o
kernel_img-kern_parser.o kernel_img-kern_partition.o
kernel_img-kern_i386_tsc.o kernel_img-kern_i386_pit.o
kernel_img-kern_generic_rtc_get_time_ms.o
kernel_img-kern_generic_millisleep.o kernel_img-kern_env.o
kernel_img-term_i386_pc_console.o kernel_img-term_i386_vga_common.o
kernel_img-symlist.o -nostdlib -static-libgcc  -m32
-Wl,--build-id=3Dnone -lgcc  -nostdlib -Wl,-N  -Wl,-Ttext,0x8200 -mrtd
-mregparm=3D3
/usr/local/bin/ld: skipping incompatible
/usr/local/lib/gcc44/gcc/x86_64-portbld-freebsd8.0/4.4.4/libgcc.a when
searching for -lgcc
/usr/local/bin/ld: skipping incompatible /usr/lib/libgcc.a when
searching for -lgcc
/usr/local/bin/ld: cannot find -lgcc
collect2: ld returned 1 exit status
gmake: *** [kernel.img] Error 1

This is with binutils-2.20.1_1 in /usr/local:

$ /usr/local/bin/ld --version
GNU ld (GNU Binutils) 2.20.1.20100303
Copyright 2009 Free Software Foundation, Inc.
This program is free software; you may redistribute it under the terms of
the GNU General Public License version 3 or (at your option) a later versio=
n.
This program has absolutely no warranty.

> Thanks,
> -cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

