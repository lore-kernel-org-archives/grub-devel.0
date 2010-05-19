Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEogi-0000ha-G2
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 15:12:16 -0400
Received: from [140.186.70.92] (port=47230 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEogf-0000hR-HX
	for grub-devel@gnu.org; Wed, 19 May 2010 15:12:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEogd-00008P-I7
	for grub-devel@gnu.org; Wed, 19 May 2010 15:12:13 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:51860)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OEogd-00008K-DE
	for grub-devel@gnu.org; Wed, 19 May 2010 15:12:11 -0400
Received: by ewy8 with SMTP id 8so2205613ewy.8
	for <grub-devel@gnu.org>; Wed, 19 May 2010 12:12:10 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.42.140 with SMTP id s12mr3785195ebe.22.1274296330233; Wed, 
	19 May 2010 12:12:10 -0700 (PDT)
Received: by 10.213.28.76 with HTTP; Wed, 19 May 2010 12:12:10 -0700 (PDT)
X-Originating-IP: [93.203.38.66]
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
Date: Wed, 19 May 2010 21:12:10 +0200
Message-ID: <AANLkTikfVzzQnIUyOKr6SqAuanrDSB_uoHV-3aWLBz8e@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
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
X-List-Received-Date: Wed, 19 May 2010 19:12:15 -0000

2010/5/19 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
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
>> kernel_img-symlist.o -nostdlib -static-libgcc =C2=A0-m32
>> -Wl,--build-id=3Dnone -lgcc =C2=A0-nostdlib -Wl,-N =C2=A0-Wl,-Ttext,0x82=
00 -mrtd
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

Ah, okay. If I remove -lgcc manually, everything compiles.

This is what I get now (after reformatting the partition with newfs):

phenom# grub-install --root-directory=3D/mnt --modules=3Dufs2 /dev/md5555
/usr/local/sbin/grub-setup: warn: Your embedding area is unusually
small.  core.img won't fit in it..
/usr/local/sbin/grub-setup: warn: Embedding is not possible.  GRUB can
only be installed in this setup by using blocklists.  However,
blocklists are UNRELIABLE and their use is discouraged..
/usr/local/sbin/grub-setup: error: if you really want blocklists, use --for=
ce.

Using --force:

phenom# grub-install --force --root-directory=3D/mnt --modules=3Dufs2 /dev/=
md5555
/usr/local/sbin/grub-setup: warn: Your embedding area is unusually
small.  core.img won't fit in it..
/usr/local/sbin/grub-setup: warn: Embedding is not possible.  GRUB can
only be installed in this setup by using blocklists.  However,
blocklists are UNRELIABLE and their use is discouraged..
Installation finished. No error reported.

If I boot now with qemu:

% qemu -hda bsddisk.img
GRUB loading...
Welcome to GRUB!

error: no such partition.
Entering rescue mode...
grub rescue> _

I compressed the image again: here it is now:

http://www.cordula.ws/tempdir/bsddisk_2.7z

-cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

