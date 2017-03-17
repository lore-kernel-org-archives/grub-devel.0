Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1colEe-0007yJ-HX
	for mharc-grub-devel@gnu.org; Fri, 17 Mar 2017 02:19:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58512)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1colEb-0007y5-IT
	for grub-devel@gnu.org; Fri, 17 Mar 2017 02:19:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1colEa-0000Ga-86
	for grub-devel@gnu.org; Fri, 17 Mar 2017 02:19:33 -0400
Received: from mail-ua0-x22e.google.com ([2607:f8b0:400c:c08::22e]:34872)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1colEa-0000GT-1T
	for grub-devel@gnu.org; Fri, 17 Mar 2017 02:19:32 -0400
Received: by mail-ua0-x22e.google.com with SMTP id q7so38851702uaf.2
	for <grub-devel@gnu.org>; Thu, 16 Mar 2017 23:19:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=gmDpWezE5vuWVz1iDl3v+fkjzDXQCqwaAP0yKU6wgNs=;
	b=urlSKaed6hzisAeTaFMlsyV9w2KovORBF1U7QU+vacjqX8S0mdTXFynLB3Q5XOhnkx
	22P3/aqZO0UzqeMrEYWVmyh9CexcLG2lkHpqXCx6XdQ9ogbRhRLaLFuFGMst4koXQ7Zy
	y8trRUD4w1sb0jS5Kr4aW5Fpj6NVQNGHxfvgqcKmUYXKvGUnn9uWyzQmRfUWqBWP8C7Z
	58tsEn7IzuDjZ7p09bbRg2WkqiIDOX++sT+aXT6VbREFmXfMAZ2aa03LjLQWoG+OHS+T
	ew/Mvt87V4T6yJhBCVd2yMkFFqaDV0N/c8DSgiMmCtA36j0Yggp/9QcBz4nDU0ce3qGD
	wheQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=gmDpWezE5vuWVz1iDl3v+fkjzDXQCqwaAP0yKU6wgNs=;
	b=DvHHDEVz7yWdIZy4NoFmSYiUQK5RHAxGJHVi6SF5DIEafnGRQvRvOB5Gff85qxnErp
	lKkjLQvNCLynmi8gBFeWt73nT+zgcAd1TAne/TyQB/6res6PWvz5RDOBNb9FUKxnSrrk
	1f0tlAfDoOqWAE7wJhpq9I/iht+z7ioPmInvskoa9WljyXtLlet8CbHjF39Ujer3ygCY
	p5Bh242kqDS3povh/OE0P9lMC0ILBIUj6DrBPXMhFfRmcjnfsSY89RfehCsNYFAtlJOv
	RygNe0H/uGF7BrjxZjGoEyZrxUnal8uQf/kYm+eGtGYwBhYxmu4Uq/LuDMGmpS723K7A
	7FFQ==
X-Gm-Message-State: AFeK/H3FUiq71LhvPTzIS4QTbqUGfEAN4IV+QgE+rpfIF3sAhi/17OtV4gCYeGqx4UGHxGg9/quIO7MMdQdSMQ==
X-Received: by 10.159.39.167 with SMTP id b36mr5871731uab.86.1489731571204;
	Thu, 16 Mar 2017 23:19:31 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Thu, 16 Mar 2017 23:19:30 -0700 (PDT)
In-Reply-To: <46048ffe-91ee-0768-d629-f7093d8ab930@gmail.com>
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<46048ffe-91ee-0768-d629-f7093d8ab930@gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Fri, 17 Mar 2017 11:49:30 +0530
Message-ID: <CAOifn+0eynq2=sE_Y3m7C4qhbYvLUhi=sB9YK6ThNzBV8AZvhA@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c123ca41ccd67054ae72966
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::22e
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
X-List-Received-Date: Fri, 17 Mar 2017 06:19:35 -0000

--94eb2c123ca41ccd67054ae72966
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

>>What address it prints?

I followed suggested steps and I see following print

fs/cbfs.c:347: head=3D0xffffffff



On Fri, Mar 17, 2017 at 8:57 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> 16.03.2017 22:43, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >>> Try insmod cbfs
> >
> >>
> > Trieed, it does not help. BTW cbfs is already included in my grub elf
> image
> > so I don't think I need to do insmod.
> >
> > ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O i386-coreboot -o
> > default_payload.elf --modules=3D'ls ahci pata ehci uhci ohci usb_keyboa=
rd
> > usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
> > --install-modules=3D'linux search configfile normal cbtime cbls memrw i=
orw
> > minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi
> chain
> > test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu aff=
s
> > afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs
> > minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc
> > procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs
> > password_pbkdf2 ' --fonts=3D --themes=3D --locales=3D -d grub-core/
> > /boot/grub/grub.cfg=3D./coreboot.cfg
> >
> > This must be something else. AFAIK memdisk itself resides in CBFS,
> > Strangely ls comman shows memdisk but not cbfsdisk
> >
>
> This implies that cbfs address fails validation. Do not include cbfs in
> image, boot and run
>
> set debug=3Dcbfs
> insmod cbfs
>
> What address it prints?
>
> >
> > On Fri, Mar 17, 2017 at 12:52 AM, Vladimir 'phcoder' Serbinenko <
> > phcoder@gmail.com> wrote:
> >
> >>
> >>
> >> On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:
> >>
> >>> Hi Experts,
> >>>
> >>> I am using grub2 with coreboot and configured with
> --with-platform=3Dcoreboot.
> >>>
> >>>
> >>> I am able to load grub2 from coreboot. However when I run ls command,=
 I
> >>> do not see cbfsdisk. ls only shows
> >>>
> >>> (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)
> >>>
> >>> I have added file in the cbfs as follows and need to access it but
> when I
> >>> try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not found.
> >>>
> >>> build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n myfi=
le
> >>> -t raw
> >>>
> >>> Any idea how to access myfile on cbfsdisk?
> >>>
> >> Try insmod cbfs
> >>
> >>>
> >>> Thanks.
> >>> _______________________________________________
> >>> Grub-devel mailing list
> >>> Grub-devel@gnu.org
> >>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >>
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c123ca41ccd67054ae72966
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><span style=3D"font-size:12.8px">&gt;&gt;</span><span styl=
e=3D"font-size:12.8px">What address it prints?</span><br><div><span style=
=3D"font-size:12.8px"><br></span></div><div><span style=3D"font-size:12.8px=
">I followed suggested steps and I see following print</span></div><div><sp=
an style=3D"font-size:12.8px"><br></span></div><div><span style=3D"font-siz=
e:12.8px">fs/cbfs.c:347: head=3D0xffffffff</span></div><div><span style=3D"=
font-size:12.8px"><br></span></div><div><span style=3D"font-size:12.8px"><b=
r></span></div></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quo=
te">On Fri, Mar 17, 2017 at 8:57 AM, Andrei Borzenkov <span dir=3D"ltr">&lt=
;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.c=
om</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">16.03.2017 22:43=
, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span class=3D"">&gt;&gt;&gt; Try insmod cbfs<br>
&gt;<br>
&gt;&gt;<br>
&gt; Trieed, it does not help. BTW cbfs is already included in my grub elf =
image<br>
&gt; so I don&#39;t think I need to do insmod.<br>
&gt;<br>
&gt; ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O i386-coreboot -=
o<br>
&gt; default_payload.elf --modules=3D&#39;ls ahci pata ehci uhci ohci usb_k=
eyboard<br>
&gt; usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs=
&#39;<br>
&gt; --install-modules=3D&#39;linux search configfile normal cbtime cbls me=
mrw iorw<br>
&gt; minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi =
chain<br>
&gt; test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu af=
fs<br>
&gt; afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs=
<br>
&gt; minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc<=
br>
&gt; procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs<br=
>
&gt; password_pbkdf2 &#39; --fonts=3D --themes=3D --locales=3D -d grub-core=
/<br>
&gt; /boot/grub/grub.cfg=3D./<wbr>coreboot.cfg<br>
&gt;<br>
&gt; This must be something else. AFAIK memdisk itself resides in CBFS,<br>
&gt; Strangely ls comman shows memdisk but not cbfsdisk<br>
&gt;<br>
<br>
</span>This implies that cbfs address fails validation. Do not include cbfs=
 in<br>
image, boot and run<br>
<br>
set debug=3Dcbfs<br>
insmod cbfs<br>
<br>
What address it prints?<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br>
&gt;<br>
&gt; On Fri, Mar 17, 2017 at 12:52 AM, Vladimir &#39;phcoder&#39; Serbinenk=
o &lt;<br>
&gt; <a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<=
br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; On Thu, Mar 16, 2017, 12:18 Gailu Singh &lt;<a href=3D"mailto:gail=
u96@gmail.com">gailu96@gmail.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt;&gt; Hi Experts,<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; I am using grub2 with coreboot and configured with --with-plat=
form=3Dcoreboot.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; I am able to load grub2 from coreboot. However when I run ls c=
ommand, I<br>
&gt;&gt;&gt; do not see cbfsdisk. ls only shows<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; I have added file in the cbfs as follows and need to access it=
 but when I<br>
&gt;&gt;&gt; try (cbfsdisk)/myfile I get error disk &#39;cbfsdisk&#39; not =
found.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile =
-n myfile<br>
&gt;&gt;&gt; -t raw<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Any idea how to access myfile on cbfsdisk?<br>
&gt;&gt;&gt;<br>
&gt;&gt; Try insmod cbfs<br>
&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Thanks.<br>
&gt;&gt;&gt; ______________________________<wbr>_________________<br>
&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><b=
r>
&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" =
rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>lis=
tinfo/grub-devel</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; ______________________________<wbr>_________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listin=
fo/grub-devel</a><br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; ______________________________<wbr>_________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/gr=
ub-devel</a><br>
&gt;<br>
<br>
<br>
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</div></div></blockquote></div><br></div>

--94eb2c123ca41ccd67054ae72966--

