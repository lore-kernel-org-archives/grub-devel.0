Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMzIk-00069J-Qf
	for mharc-grub-devel@gnu.org; Sat, 04 Jul 2009 03:04:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMzIj-00067E-Bf
	for grub-devel@gnu.org; Sat, 04 Jul 2009 03:04:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMzIe-00061b-Tc
	for grub-devel@gnu.org; Sat, 04 Jul 2009 03:04:44 -0400
Received: from [199.232.76.173] (port=50785 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMzIe-00061N-QB
	for grub-devel@gnu.org; Sat, 04 Jul 2009 03:04:40 -0400
Received: from mx20.gnu.org ([199.232.41.8]:43298)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1MMzIe-0005jL-1z
	for grub-devel@gnu.org; Sat, 04 Jul 2009 03:04:40 -0400
Received: from wa-out-1112.google.com ([209.85.146.182])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MMzId-0004fw-Dn
	for grub-devel@gnu.org; Sat, 04 Jul 2009 03:04:39 -0400
Received: by wa-out-1112.google.com with SMTP id n7so379858wag.26
	for <grub-devel@gnu.org>; Sat, 04 Jul 2009 00:04:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=NQbBTIh5mbGW7rDf4E+35BgH0V7LT6yVfyZ1uMK/ptY=;
	b=xajME4X/MHUojUNXv9L3PJjGZs1SiKUsRCAjy8EQyJupg/gOLe5d6BsiJuR77S4rs2
	Vnwlf6+QFqTNflQX76MSD5RbJTbPGf+Pzq2Qq5eDeH/Ks6KaUxr4Llop2tYByMb8kwBc
	+L7gkUQAHnGe5ZfRqovvkX/2Q+1Cfreel7rLk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=B2QG959iUkpiJZid8La09tH0qUiOfr6qWnlWdN7ImE9fm4kdy/9ViDBBbxQ0dcDWqr
	9T1X8KL2MhNgbBn+4NPWeGwIoskbfxM5xuja5r5JuQ6UnAdsqw9Z5f6TvGqGmiUCbgF+
	5bPKqLpzbNEeIrNDdk1vvE9tKxCDu9iF19NzA=
MIME-Version: 1.0
Received: by 10.114.120.8 with SMTP id s8mr3334309wac.219.1246691076266; Sat, 
	04 Jul 2009 00:04:36 -0700 (PDT)
In-Reply-To: <1246681603.2544.15.camel@mj>
References: <ca0f59980907031848w249e1f4o3c790c13648c3216@mail.gmail.com>
	<1246681603.2544.15.camel@mj>
Date: Sat, 4 Jul 2009 15:04:33 +0800
Message-ID: <ca0f59980907040004i2f31b201g4d932672c87a8f34@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: idea: library support for grub2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 04 Jul 2009 07:04:45 -0000

On Sat, Jul 4, 2009 at 12:26 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Sat, 2009-07-04 at 09:48 +0800, Bean wrote:
>> Hi,
>>
>> Library is an archive file that contains unlinked object files. We can
>> use library function both statically or dynamically. In the former
>> case, we link the objects together to form an executable image, in the
>> later case, we load the object at runtime and resolve symbols, much
>> like the modules.
>>
>> With library, the size of kernel can be reduced dramatically. Now, the
>> kernel only contains platform specific function. To build a kernel
>> image, we link the kernel and other required module, then link any
>> unresolved function from the library, this way, only the function that
>> are actually used is in the kernel.
>
> What matters is the size of the linked and compressed kernel image
> (core.img) and not the bare kernel (kernel.img). =A0Yes, we can have some
> savings, but I don't expect anything dramatic.

Hi,

The current size:
   text	   data	    bss	    dec	    hex	filename
   4036	      0	      0	   4036	    fc4	kernel_img-kern_misc.o
   3520	      0	      0	   3520	    dc0	kernel_img-kern_i386_pc_startup.o
   3440	   1504	      0	   4944	   1350	kernel_img-symlist.o
   3056	      0	   2064	   5120	   1400	kernel_img-kern_dl.o
   2900	      0	  24544	  27444	   6b34	kernel_img-kern_disk.o
   1384	     64	     40	   1488	    5d0	kernel_img-kern_fs.o
   1204	      4	     64	   1272	    4f8	kernel_img-kern_env.o
   1104	      0	     16	   1120	    460	kernel_img-kern_mm.o
   1052	      0	      0	   1052	    41c	kernel_img-kern_corecmd.o
    964	    320	      0	   1284	    504	kernel_img-kern_parser.o
    872	      0	    272	   1144	    478	kernel_img-kern_i386_pc_init.o
    748	     36	     64	    848	    350	kernel_img-kern_term.o
    572	      0	     16	    588	    24c	kernel_img-kern_partition.o
    556	      0	      0	    556	    22c	kernel_img-kern_file.o
    536	      0	      0	    536	    218	kernel_img-kern_device.o
    524	      0	      0	    524	    20c	kernel_img-kern_main.o
    432	      0	      0	    432	    1b0	kernel_img-kern_i386_dl.o
    384	      0	      0	    384	    180	kernel_img-kern_list.o
    336	      0	   2640	   2976	    ba0	kernel_img-kern_err.o
    288	      4	      0	    292	    124	kernel_img-term_i386_vga_common.o
    276	     20	    256	    552	    228	kernel_img-kern_rescue_reader.o
    264	     20	      0	    284	    11c	kernel_img-kern_rescue_parser.o
    208	      0	     32	    240	     f0	kernel_img-kern_i386_tsc.o
    192	      0	      0	    192	     c0	kernel_img-kern_i386_pc_mmap.o
    156	      0	      0	    156	     9c	kernel_img-kern_handler.o
    144	      0	      0	    144	     90	kernel_img-kern_command.o
     96	     16	      0	    112	     70	kernel_img-kern_reader.o
     92	     96	      0	    188	     bc	kernel_img-term_i386_pc_console.o
     56	      0	      0	     56	     38	kernel_img-kern_i386_pit.o
     52	      0	      0	     52	     34	kernel_img-kern_generic_millisleep.=
o
     32	      0	      0	     32=09
20	kernel_img-kern_generic_rtc_get_time_ms.o
     24	      0	     16	     40	     28	kernel_img-kern_time.o

The biggest part is kern/misc.c, all are library function, many
function in startup can also be moved to library. And with library,
symlist.c is not needed as well, which saves another 3k.

>
> We would only gain size reduction for the code that is in the kernel,
> but is not used by any module linked into the kernel image. =A0I don't
> think there will be a lot of such code. =A0Whatever modules we link, the
> image will need to output formatted strings, handle filesystems,
> partitions, disks.
>
>> As native library format of the building os could vary, we should use
>> a format that's specific to grub, perhaps something similar to cpio.
>
> The price will be a greatly increased complexity of the build system. =A0=
I
> think it would be better to simplify it first.

Actually, I'm also thinking about unifying the object format. We can
write a program to convert from platform specific object file to an
unified elf format, this would simplify the build process for system
like osx, and the dynamic loader can be unified as well, which may
save some code.

--=20
Bean


