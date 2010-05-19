Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEoQ0-0006lh-Cd
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 14:55:00 -0400
Received: from [140.186.70.92] (port=47539 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEoPw-0006jg-UC
	for grub-devel@gnu.org; Wed, 19 May 2010 14:54:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <nparhar@gmail.com>) id 1OEoPu-0006Ot-UZ
	for grub-devel@gnu.org; Wed, 19 May 2010 14:54:56 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:35163)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <nparhar@gmail.com>) id 1OEoPu-0006Om-QT
	for grub-devel@gnu.org; Wed, 19 May 2010 14:54:54 -0400
Received: by vws12 with SMTP id 12so2151653vws.0
	for <grub-devel@gnu.org>; Wed, 19 May 2010 11:54:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=kyIupv0lxqjgwl5OoSaTc1ipdlraY69RZO7rLJ+Z4XY=;
	b=JEJ2Zn4eyzfEiqWbt7XgggZ953GLL6mtYP8WVmNkDCq7WpgyXDX1Wus/7UriDmEJCr
	YTAapbpMhENy2n/FkMrop0TzmExz+xVdSu61q4hXGaIUf6ZgCXzT72bZCdaVenqchOqc
	cuzap5eAuwPEKXFQci0BUJyDHhZ0q03yhkAf8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=m5bT1+7+FzVo/pfMSNECMYsnRpoO/eLe2ZcneiXbDM9jMqxVYS40AvAnDxgBR5N1eb
	AROaUF6BtJHJO99Ieh8JPsVpp77NqMKFgevOAgW/+mYE8Xr/Oa50PBsSUKGhREzY25i/
	R41D2/gI3vDyQSeaG8tIdrabacBMv8hs4eiL4=
MIME-Version: 1.0
Received: by 10.229.217.144 with SMTP id hm16mr1127068qcb.113.1274295293483; 
	Wed, 19 May 2010 11:54:53 -0700 (PDT)
Received: by 10.229.86.85 with HTTP; Wed, 19 May 2010 11:54:53 -0700 (PDT)
In-Reply-To: <4BF43302.6080106@gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<4BF2DE4F.7070209@gmail.com>
	<AANLkTilWh112M9zv62M021h_b3vrQGwutWzRArCa83Qb@mail.gmail.com>
	<4BF2F68E.8090906@gmail.com>
	<AANLkTin9J7QOZKkJfRBwH8M6K_s6sAQ2QNBAX61NSuEj@mail.gmail.com>
	<AANLkTilE-pmPXwkzqasVLGIkVixUF1KmF2sVmk8k4t0I@mail.gmail.com>
	<4BF42759.1010503@gmail.com>
	<AANLkTilM_rdrTmH_NP-TZYGX2vrtnc4XSQ-zse_sKffd@mail.gmail.com>
	<AANLkTik2lzjb6fSQtQxKLT74tZT29E8ED5xf3fwK6wyA@mail.gmail.com>
	<4BF43302.6080106@gmail.com>
Date: Wed, 19 May 2010 11:54:53 -0700
Message-ID: <AANLkTimrr5RgEhnCplST-l-O0nKIWuly4f3X277F1qS7@mail.gmail.com>
From: Navdeep Parhar <nparhar@gmail.com>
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
X-List-Received-Date: Wed, 19 May 2010 18:54:58 -0000

2010/5/19 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> C. P. Ghost wrote:
>> 2010/5/19 C. P. Ghost <cpghost@cordula.ws>:
>>
>>> 2010/5/19 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>>>
>>>> Mailer. Now I attach it
>>>>
>>> Ah, thanks. Patches fine now. I get a compile error:
>>>
>>> gcc =A0-nostdlib -static-libgcc =A0-m32 -Wl,-r,-d -o pre-regexp.o
>>> regexp_mod-gnulib_regex.o regexp_mod-commands_regexp.o
>>> nm -g --defined-only -P -p pre-regexp.o | sed 's/^\([^ ]*\).*/\1
>>> regexp/' > def-regexp.lst
>>> gcc -Icommands -I./commands -I./include -I. -I./include -Wall -W
>>> -ffreestanding =A0-Os -DGRUB_MACHINE_PCBIOS=3D1 -DMACHINE=3DI386_PC -Wa=
ll -W
>>> -Wshadow -Wpointer-arith -Wmissing-prototypes =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0-Wundef
>>> -Wstrict-prototypes -g -falign-jumps=3D1 -falign-loops=3D1
>>> -falign-functions=3D1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -m32
>>> -fno-stack-protector -mno-stack-arg-probe -Werror -mrtd -mregparm=3D3
>>> -DGRUB_FILE=3D\"commands/terminal.c\" -MD -c -o
>>> terminal_mod-commands_terminal.o commands/terminal.c
>>> cc1: warnings being treated as errors
>>> commands/terminal.c: In function 'grub_cmd_terminal_input':
>>> commands/terminal.c:204: warning: dereferencing type-punned pointer
>>> will break strict-aliasing rules
>>> commands/terminal.c:205: warning: dereferencing type-punned pointer
>>> will break strict-aliasing rules
>>> commands/terminal.c: In function 'grub_cmd_terminal_output':
>>> commands/terminal.c:219: warning: dereferencing type-punned pointer
>>> will break strict-aliasing rules
>>> commands/terminal.c:220: warning: dereferencing type-punned pointer
>>> will break strict-aliasing rules
>>> gmake: *** [terminal_mod-commands_terminal.o] Error 1
>>>
>>> Maybe because FreeBSD's system gcc is older?
>>>
>>> $ gcc --version
>>> gcc (GCC) 4.2.1 20070719 =A0[FreeBSD]
>>> Copyright (C) 2007 Free Software Foundation, Inc.
>>> This is free software; see the source for copying conditions. =A0There =
is NO
>>> warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURP=
OSE.
>>>
>>> I can try to compile it with a newer gcc, but it'll take some time
>>> to compile gcc first...
>>>
>>
>> Silly me, I had a gcc44 here already:
>>
>> phenom# /usr/local/bin/gcc44 --version
>> gcc44 (GCC) 4.4.4 20100427 (prerelease)
>> Copyright (C) 2010 Free Software Foundation, Inc.
>> This is free software; see the source for copying conditions. =A0There i=
s NO
>> warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPO=
SE.
>>
>> Using that, I get this:
>>
>> /usr/local/bin/gcc44 -o kernel.img kernel_img-kern_i386_pc_startup.o
>> kernel_img-kern_i386_misc.o kernel_img-kern_main.o
>> kernel_img-kern_device.o kernel_img-kern_disk.o kernel_img-kern_dl.o
>> kernel_img-kern_file.o kernel_img-kern_fs.o kernel_img-kern_err.o
>> kernel_img-kern_misc.o kernel_img-kern_mm.o kernel_img-kern_term.o
>> kernel_img-kern_rescue_parser.o kernel_img-kern_rescue_reader.o
>> kernel_img-kern_time.o kernel_img-kern_list.o
>> kernel_img-kern_handler.o kernel_img-kern_command.o
>> kernel_img-kern_corecmd.o kernel_img-kern___target_cpu__dl.o
>> kernel_img-kern_i386_pc_init.o kernel_img-kern_i386_pc_mmap.o
>> kernel_img-kern_parser.o kernel_img-kern_partition.o
>> kernel_img-kern_i386_tsc.o kernel_img-kern_i386_pit.o
>> kernel_img-kern_generic_rtc_get_time_ms.o
>> kernel_img-kern_generic_millisleep.o kernel_img-kern_env.o
>> kernel_img-term_i386_pc_console.o kernel_img-term_i386_vga_common.o
>> kernel_img-symlist.o -nostdlib -static-libgcc =A0-m32
>> -Wl,--build-id=3Dnone -lgcc =A0-nostdlib -Wl,-N =A0-Wl,-Ttext,0x8200 -mr=
td
>> -mregparm=3D3
>> /usr/local/bin/ld: skipping incompatible
>> /usr/local/lib/gcc44/gcc/x86_64-portbld-freebsd8.0/4.4.4/libgcc.a when
>> searching for -lgcc
>> /usr/local/bin/ld: skipping incompatible /usr/lib/libgcc.a when
>> searching for -lgcc
>> /usr/local/bin/ld: cannot find -lgcc
>> collect2: ld returned 1 exit status
>> gmake: *** [kernel.img] Error 1
>>
> Normally you need 32-bit libgcc. As a test build you can just remove
> -lgcc but this isn't supported.

Or try adding -L/usr/lib32 to your gcc command.

Navdeep

