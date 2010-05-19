Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEooc-0003Ze-Ng
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 15:20:26 -0400
Received: from [140.186.70.92] (port=52104 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEooZ-0003XW-Lv
	for grub-devel@gnu.org; Wed, 19 May 2010 15:20:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEooX-0001MF-CS
	for grub-devel@gnu.org; Wed, 19 May 2010 15:20:22 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:47377)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEooX-0001M5-7b
	for grub-devel@gnu.org; Wed, 19 May 2010 15:20:21 -0400
Received: by ewy8 with SMTP id 8so2208017ewy.8
	for <grub-devel@gnu.org>; Wed, 19 May 2010 12:20:20 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.55.74 with SMTP id t10mr3585264ebg.78.1274296820032; Wed, 
	19 May 2010 12:20:20 -0700 (PDT)
Received: by 10.213.28.76 with HTTP; Wed, 19 May 2010 12:20:19 -0700 (PDT)
X-Originating-IP: [93.203.38.66]
In-Reply-To: <AANLkTimrr5RgEhnCplST-l-O0nKIWuly4f3X277F1qS7@mail.gmail.com>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<AANLkTilWh112M9zv62M021h_b3vrQGwutWzRArCa83Qb@mail.gmail.com>
	<4BF2F68E.8090906@gmail.com>
	<AANLkTin9J7QOZKkJfRBwH8M6K_s6sAQ2QNBAX61NSuEj@mail.gmail.com>
	<AANLkTilE-pmPXwkzqasVLGIkVixUF1KmF2sVmk8k4t0I@mail.gmail.com>
	<4BF42759.1010503@gmail.com>
	<AANLkTilM_rdrTmH_NP-TZYGX2vrtnc4XSQ-zse_sKffd@mail.gmail.com>
	<AANLkTik2lzjb6fSQtQxKLT74tZT29E8ED5xf3fwK6wyA@mail.gmail.com>
	<4BF43302.6080106@gmail.com>
	<AANLkTimrr5RgEhnCplST-l-O0nKIWuly4f3X277F1qS7@mail.gmail.com>
Date: Wed, 19 May 2010 21:20:19 +0200
Message-ID: <AANLkTilqbqCWEF3DF2rirHp7Ap_c0qZnBtlEU9M0NpkP@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Wed, 19 May 2010 19:20:25 -0000

2010/5/19 Navdeep Parhar <nparhar@gmail.com>:
>>> /usr/local/bin/gcc44 -o kernel.img kernel_img-kern_i386_pc_startup.o
>>> kernel_img-kern_i386_misc.o kernel_img-kern_main.o
>>> kernel_img-kern_device.o kernel_img-kern_disk.o kernel_img-kern_dl.o
>>> kernel_img-kern_file.o kernel_img-kern_fs.o kernel_img-kern_err.o
>>> kernel_img-kern_misc.o kernel_img-kern_mm.o kernel_img-kern_term.o
>>> kernel_img-kern_rescue_parser.o kernel_img-kern_rescue_reader.o
>>> kernel_img-kern_time.o kernel_img-kern_list.o
>>> kernel_img-kern_handler.o kernel_img-kern_command.o
>>> kernel_img-kern_corecmd.o kernel_img-kern___target_cpu__dl.o
>>> kernel_img-kern_i386_pc_init.o kernel_img-kern_i386_pc_mmap.o
>>> kernel_img-kern_parser.o kernel_img-kern_partition.o
>>> kernel_img-kern_i386_tsc.o kernel_img-kern_i386_pit.o
>>> kernel_img-kern_generic_rtc_get_time_ms.o
>>> kernel_img-kern_generic_millisleep.o kernel_img-kern_env.o
>>> kernel_img-term_i386_pc_console.o kernel_img-term_i386_vga_common.o
>>> kernel_img-symlist.o -nostdlib -static-libgcc =A0-m32
>>> -Wl,--build-id=3Dnone -lgcc =A0-nostdlib -Wl,-N =A0-Wl,-Ttext,0x8200 -m=
rtd
>>> -mregparm=3D3
>>> /usr/local/bin/ld: skipping incompatible
>>> /usr/local/lib/gcc44/gcc/x86_64-portbld-freebsd8.0/4.4.4/libgcc.a when
>>> searching for -lgcc
>>> /usr/local/bin/ld: skipping incompatible /usr/lib/libgcc.a when
>>> searching for -lgcc
>>> /usr/local/bin/ld: cannot find -lgcc
>>> collect2: ld returned 1 exit status
>>> gmake: *** [kernel.img] Error 1
>>>
>> Normally you need 32-bit libgcc. As a test build you can just remove
>> -lgcc but this isn't supported.
>
> Or try adding -L/usr/lib32 to your gcc command.

That's a good hint! Thank you.

> Navdeep

-cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

