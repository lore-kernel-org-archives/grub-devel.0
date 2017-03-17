Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1colt8-0004t8-Go
	for mharc-grub-devel@gnu.org; Fri, 17 Mar 2017 03:01:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41425)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1colt5-0004sX-Pz
	for grub-devel@gnu.org; Fri, 17 Mar 2017 03:01:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1colt4-0006k0-5M
	for grub-devel@gnu.org; Fri, 17 Mar 2017 03:01:23 -0400
Received: from mail-qk0-x231.google.com ([2607:f8b0:400d:c09::231]:35291)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1colt4-0006ir-0K
	for grub-devel@gnu.org; Fri, 17 Mar 2017 03:01:22 -0400
Received: by mail-qk0-x231.google.com with SMTP id v127so57717874qkb.2
	for <grub-devel@gnu.org>; Fri, 17 Mar 2017 00:01:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=56vOpUHbdyGnVLGWdXHE+a/HHycNTT/kqrWz+1qJDAg=;
	b=a4gJdlClscutB+dekq8OyMgGWgJ56UnNzZloKs9jTmpE52sxo8VCZaW6FY5KxePeHL
	P+qVpDxQB5xrpKzyov9j3f7G4NluHoZgkzNulTGZNR/FqnQMASiXH9++rgDr6LzNEFy1
	hy60r0iqDILmRemOUeUD57karIBuW6lY67Fg9d7jw3utQ9UmLb0viWnCxYQ3G4nnt6zO
	CNJ4VfOlofIJ1f3LFwOkLM9cv8oen1uZzcNRxkt6eJf4zLDCKf/sDcp34S9ZEFWn43xE
	yQtrsxecW5EH+7LQlW9eD0ShheVxkoXL/kbXtNgd8lGSsb+upmTH+yhVxYNsqkMZT3sT
	1iaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=56vOpUHbdyGnVLGWdXHE+a/HHycNTT/kqrWz+1qJDAg=;
	b=pYOzzSXMtRB6425sLGqTCyuDyLyCVe39b7doxpsJb/ePLl5adkVDih76poiB6XgWdP
	/dDTKidsPFxkfUWaQasVQnUaJ+KrTV80EuKLaqr4EWpLAFgdW1+C9JDrlcFqSnQupHsT
	G5OXicAjR1crVPiFsm72Dnesc8IY7njieF4+ycK77de6X/ZGjk6Qp7b65+m9Zjxb4lca
	6IQUnaEToEayT7b38SWxE718tpIpvnqZr4Ud3JZNp2ejQyPMpRI6c1wxFUjwZuNDujF2
	Mq6y+D2QFEYR+7Nc4g9oQtgKr+GBGu9V20rB+0p5zp7slCLtslyY4wSafMuhwL2EExZ7
	Zvow==
X-Gm-Message-State: AFeK/H0LFO5SlBblvCMJXQ69cQjHPMJVdKTvHSV6YtGqezRbFLQHvvxQLZSwRcGNs1/3OAyk+fikwRjkkB5dDg==
X-Received: by 10.55.11.10 with SMTP id 10mr12424553qkl.100.1489734080587;
	Fri, 17 Mar 2017 00:01:20 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.41.131 with HTTP; Fri, 17 Mar 2017 00:01:20 -0700 (PDT)
In-Reply-To: <CAOifn+0eynq2=sE_Y3m7C4qhbYvLUhi=sB9YK6ThNzBV8AZvhA@mail.gmail.com>
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<46048ffe-91ee-0768-d629-f7093d8ab930@gmail.com>
	<CAOifn+0eynq2=sE_Y3m7C4qhbYvLUhi=sB9YK6ThNzBV8AZvhA@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Fri, 17 Mar 2017 10:01:20 +0300
Message-ID: <CAA91j0W0bPaZew3iV+Nz8zc0tSHJ8Q5_JDeN9ftXYo_bMZW+HQ@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c09::231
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
X-List-Received-Date: Fri, 17 Mar 2017 07:01:25 -0000

On Fri, Mar 17, 2017 at 9:19 AM, Gailu Singh <gailu96@gmail.com> wrote:
>>>What address it prints?
>
> I followed suggested steps and I see following print
>
> fs/cbfs.c:347: head=3D0xffffffff
>

Then you need to contact coreboot developers and discuss it. GRUB
looks at predefined location at address of cbfs. If this location
contains wrong address, there is nothing we can do here. We need
information how to discover cbfs using other means.

>
>
> On Fri, Mar 17, 2017 at 8:57 AM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
>>
>> 16.03.2017 22:43, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> >>> Try insmod cbfs
>> >
>> >>
>> > Trieed, it does not help. BTW cbfs is already included in my grub elf
>> > image
>> > so I don't think I need to do insmod.
>> >
>> > ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O i386-coreboot -=
o
>> > default_payload.elf --modules=3D'ls ahci pata ehci uhci ohci usb_keybo=
ard
>> > usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs=
'
>> > --install-modules=3D'linux search configfile normal cbtime cbls memrw =
iorw
>> > minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi
>> > chain
>> > test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu af=
fs
>> > afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs
>> > minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc
>> > procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs
>> > password_pbkdf2 ' --fonts=3D --themes=3D --locales=3D -d grub-core/
>> > /boot/grub/grub.cfg=3D./coreboot.cfg
>> >
>> > This must be something else. AFAIK memdisk itself resides in CBFS,
>> > Strangely ls comman shows memdisk but not cbfsdisk
>> >
>>
>> This implies that cbfs address fails validation. Do not include cbfs in
>> image, boot and run
>>
>> set debug=3Dcbfs
>> insmod cbfs
>>
>> What address it prints?
>>
>> >
>> > On Fri, Mar 17, 2017 at 12:52 AM, Vladimir 'phcoder' Serbinenko <
>> > phcoder@gmail.com> wrote:
>> >
>> >>
>> >>
>> >> On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:
>> >>
>> >>> Hi Experts,
>> >>>
>> >>> I am using grub2 with coreboot and configured with
>> >>> --with-platform=3Dcoreboot.
>> >>>
>> >>>
>> >>> I am able to load grub2 from coreboot. However when I run ls command=
,
>> >>> I
>> >>> do not see cbfsdisk. ls only shows
>> >>>
>> >>> (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)
>> >>>
>> >>> I have added file in the cbfs as follows and need to access it but
>> >>> when I
>> >>> try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not found.
>> >>>
>> >>> build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n
>> >>> myfile
>> >>> -t raw
>> >>>
>> >>> Any idea how to access myfile on cbfsdisk?
>> >>>
>> >> Try insmod cbfs
>> >>
>> >>>
>> >>> Thanks.
>> >>> _______________________________________________
>> >>> Grub-devel mailing list
>> >>> Grub-devel@gnu.org
>> >>> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>>
>> >>
>> >> _______________________________________________
>> >> Grub-devel mailing list
>> >> Grub-devel@gnu.org
>> >> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>
>> >>
>> >
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

