Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1colwr-0005eG-5C
	for mharc-grub-devel@gnu.org; Fri, 17 Mar 2017 03:05:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42094)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1colwo-0005e6-1j
	for grub-devel@gnu.org; Fri, 17 Mar 2017 03:05:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1colwm-0007hm-8q
	for grub-devel@gnu.org; Fri, 17 Mar 2017 03:05:14 -0400
Received: from mail-yw0-x22d.google.com ([2607:f8b0:4002:c05::22d]:36682)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1colwm-0007hh-2X
	for grub-devel@gnu.org; Fri, 17 Mar 2017 03:05:12 -0400
Received: by mail-yw0-x22d.google.com with SMTP id o4so47717981ywd.3
	for <grub-devel@gnu.org>; Fri, 17 Mar 2017 00:05:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=2f3gSXQEOIS+XRuHGBBVzALfdkBV3ue/wczj0PNjc/Y=;
	b=PkhjGRTsAI9EImbc9v3qbAmBZ4F573fukjX/npQ38WWfEtsDm/hCS+nZI1fz9pVvPT
	7rKQZmfdbVSQtFyEFenBOUf/JPqATjn91a6fJGtv3mFWU/m7es/BmW2aca2trclO9LZ1
	2qzusQO4NjMC11ltzx1KMIN0GE2MgZfG7dmqGJF1TeqMR0WvFsfk+bVwBcjzqixVIbtR
	j2grqHBRoxlWQFqm2Nwo97xVndYLCkVT7dRkCCWyUup+CwXZ0UchI2S8Aw2qSE6mh1Ij
	UpCvzNQR3DEqt1jCU+7FJk9FNt7VK/2wGPPxr2gV+5N6GtEiSuJromWPvPYW+wnh6MHG
	HsNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=2f3gSXQEOIS+XRuHGBBVzALfdkBV3ue/wczj0PNjc/Y=;
	b=fUPEnW2RsyYCLB9FZGPqQLGhF8RQAQqu2TFkAGKHXH2wy95DjrJEspf585eErebZkA
	72CR5WuTxKvRKhG0sph/ZjGFogQPCPqxM8zaKlr1WEc6rxVzOdG+v/1eyshdyP1n/D01
	CsrYvzy1FLN+q8M9apEMdCtSDJLFCu0NpRLqIdt3oIrZM8DIUm/dZmqQkbMxRlK1hpGD
	eo0NsRc5e3kf2mdRqMXqBYfjhUm4/Ge/B2GK+V/37qIvhBRplmeOrW4HBWoD9rJ5CcEH
	gbxBi9PWLJ8Q7fYVW0iRja47uhxYOjBG5uoNwJTp8rdvD7iucABxINJSbqJMDzJAhVpa
	3dOA==
X-Gm-Message-State: AFeK/H1NsVYjKGyFbjQdP1PIrqHuQpy5XeWCVJonlh3qUhigq2FqliZ1IGWI4Nl7deTs8bDx9zAnTMRUDCLkOg==
X-Received: by 10.129.163.139 with SMTP id a133mr1848542ywh.28.1489734311007; 
	Fri, 17 Mar 2017 00:05:11 -0700 (PDT)
MIME-Version: 1.0
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<46048ffe-91ee-0768-d629-f7093d8ab930@gmail.com>
	<CAOifn+0eynq2=sE_Y3m7C4qhbYvLUhi=sB9YK6ThNzBV8AZvhA@mail.gmail.com>
	<CAA91j0W0bPaZew3iV+Nz8zc0tSHJ8Q5_JDeN9ftXYo_bMZW+HQ@mail.gmail.com>
In-Reply-To: <CAA91j0W0bPaZew3iV+Nz8zc0tSHJ8Q5_JDeN9ftXYo_bMZW+HQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 17 Mar 2017 07:05:00 +0000
Message-ID: <CAEaD8JOoAL4NsQgrot=K1nvMv7GaQakf0jgYoVzUEHaXvZL4+w@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c1295a26adb96054ae7ccd7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::22d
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
X-List-Received-Date: Fri, 17 Mar 2017 07:05:16 -0000

--94eb2c1295a26adb96054ae7ccd7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, Mar 17, 2017, 00:01 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> On Fri, Mar 17, 2017 at 9:19 AM, Gailu Singh <gailu96@gmail.com> wrote:
> >>>What address it prints?
> >
> > I followed suggested steps and I see following print
> >
> > fs/cbfs.c:347: head=3D0xffffffff
> >
>
> Then you need to contact coreboot developers and discuss it. GRUB
> looks at predefined location at address of cbfs. If this location
> contains wrong address, there is nothing we can do here. We need
> information how to discover cbfs using other means.
>
Coreboot had something called fmap under some cases that we currently don't
support. I didn't look into this particular image. Where did coreboot image
come from?

>
>
> >
> >
> > On Fri, Mar 17, 2017 at 8:57 AM, Andrei Borzenkov <arvidjaar@gmail.com>
> > wrote:
> >>
> >> 16.03.2017 22:43, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >> >>> Try insmod cbfs
> >> >
> >> >>
> >> > Trieed, it does not help. BTW cbfs is already included in my grub el=
f
> >> > image
> >> > so I don't think I need to do insmod.
> >> >
> >> > ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O i386-coreboot=
 -o
> >> > default_payload.elf --modules=3D'ls ahci pata ehci uhci ohci
> usb_keyboard
> >> > usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug
> cbfs'
> >> > --install-modules=3D'linux search configfile normal cbtime cbls memr=
w
> iorw
> >> > minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacp=
i
> >> > chain
> >> > test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu
> affs
> >> > afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 j=
fs
> >> > minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs od=
c
> >> > procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs
> >> > password_pbkdf2 ' --fonts=3D --themes=3D --locales=3D -d grub-core/
> >> > /boot/grub/grub.cfg=3D./coreboot.cfg
> >> >
> >> > This must be something else. AFAIK memdisk itself resides in CBFS,
> >> > Strangely ls comman shows memdisk but not cbfsdisk
> >> >
> >>
> >> This implies that cbfs address fails validation. Do not include cbfs i=
n
> >> image, boot and run
> >>
> >> set debug=3Dcbfs
> >> insmod cbfs
> >>
> >> What address it prints?
> >>
> >> >
> >> > On Fri, Mar 17, 2017 at 12:52 AM, Vladimir 'phcoder' Serbinenko <
> >> > phcoder@gmail.com> wrote:
> >> >
> >> >>
> >> >>
> >> >> On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:
> >> >>
> >> >>> Hi Experts,
> >> >>>
> >> >>> I am using grub2 with coreboot and configured with
> >> >>> --with-platform=3Dcoreboot.
> >> >>>
> >> >>>
> >> >>> I am able to load grub2 from coreboot. However when I run ls
> command,
> >> >>> I
> >> >>> do not see cbfsdisk. ls only shows
> >> >>>
> >> >>> (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)
> >> >>>
> >> >>> I have added file in the cbfs as follows and need to access it but
> >> >>> when I
> >> >>> try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not found.
> >> >>>
> >> >>> build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n
> >> >>> myfile
> >> >>> -t raw
> >> >>>
> >> >>> Any idea how to access myfile on cbfsdisk?
> >> >>>
> >> >> Try insmod cbfs
> >> >>
> >> >>>
> >> >>> Thanks.
> >> >>> _______________________________________________
> >> >>> Grub-devel mailing list
> >> >>> Grub-devel@gnu.org
> >> >>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >> >>>
> >> >>
> >> >> _______________________________________________
> >> >> Grub-devel mailing list
> >> >> Grub-devel@gnu.org
> >> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >> >>
> >> >>
> >> >
> >> >
> >> >
> >> > _______________________________________________
> >> > Grub-devel mailing list
> >> > Grub-devel@gnu.org
> >> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >> >
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c1295a26adb96054ae7ccd7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Fri, Mar 17, 2017, 0=
0:01 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Fri, =
Mar 17, 2017 at 9:19 AM, Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.co=
m" class=3D"gmail_msg" target=3D"_blank">gailu96@gmail.com</a>&gt; wrote:<b=
r class=3D"gmail_msg">
&gt;&gt;&gt;What address it prints?<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; I followed suggested steps and I see following print<br class=3D"gmail=
_msg">
&gt;<br class=3D"gmail_msg">
&gt; fs/cbfs.c:347: head=3D0xffffffff<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Then you need to contact coreboot developers and discuss it. GRUB<br class=
=3D"gmail_msg">
looks at predefined location at address of cbfs. If this location<br class=
=3D"gmail_msg">
contains wrong address, there is nothing we can do here. We need<br class=
=3D"gmail_msg">
information how to discover cbfs using other means.<br class=3D"gmail_msg">=
</blockquote></div><div>Coreboot had something called fmap under some cases=
 that we currently don&#39;t support. I didn&#39;t look into this particula=
r image. Where did coreboot image come from?=C2=A0</div><div class=3D"gmail=
_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">
<br><br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; On Fri, Mar 17, 2017 at 8:57 AM, Andrei Borzenkov &lt;<a href=3D"mailt=
o:arvidjaar@gmail.com" class=3D"gmail_msg" target=3D"_blank">arvidjaar@gmai=
l.com</a>&gt;<br class=3D"gmail_msg">
&gt; wrote:<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; 16.03.2017 22:43, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br c=
lass=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; Try insmod cbfs<br class=3D"gmail_msg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt; Trieed, it does not help. BTW cbfs is already included in my =
grub elf<br class=3D"gmail_msg">
&gt;&gt; &gt; image<br class=3D"gmail_msg">
&gt;&gt; &gt; so I don&#39;t think I need to do insmod.<br class=3D"gmail_m=
sg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt; &gt; ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O i386-c=
oreboot -o<br class=3D"gmail_msg">
&gt;&gt; &gt; default_payload.elf --modules=3D&#39;ls ahci pata ehci uhci o=
hci usb_keyboard<br class=3D"gmail_msg">
&gt;&gt; &gt; usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbd=
ebug cbfs&#39;<br class=3D"gmail_msg">
&gt;&gt; &gt; --install-modules=3D&#39;linux search configfile normal cbtim=
e cbls memrw iorw<br class=3D"gmail_msg">
&gt;&gt; &gt; minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpc=
i lsacpi<br class=3D"gmail_msg">
&gt;&gt; &gt; chain<br class=3D"gmail_msg">
&gt;&gt; &gt; test serial multiboot cbmemc linux16 gzio echo help syslinuxc=
fg xnu affs<br class=3D"gmail_msg">
&gt;&gt; &gt; afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus is=
o9660 jfs<br class=3D"gmail_msg">
&gt;&gt; &gt; minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 =
ntfs odc<br class=3D"gmail_msg">
&gt;&gt; &gt; procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 x=
fs zfs<br class=3D"gmail_msg">
&gt;&gt; &gt; password_pbkdf2 &#39; --fonts=3D --themes=3D --locales=3D -d =
grub-core/<br class=3D"gmail_msg">
&gt;&gt; &gt; /boot/grub/grub.cfg=3D./coreboot.cfg<br class=3D"gmail_msg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt; &gt; This must be something else. AFAIK memdisk itself resides in =
CBFS,<br class=3D"gmail_msg">
&gt;&gt; &gt; Strangely ls comman shows memdisk but not cbfsdisk<br class=
=3D"gmail_msg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; This implies that cbfs address fails validation. Do not include cb=
fs in<br class=3D"gmail_msg">
&gt;&gt; image, boot and run<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; set debug=3Dcbfs<br class=3D"gmail_msg">
&gt;&gt; insmod cbfs<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; What address it prints?<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt; &gt; On Fri, Mar 17, 2017 at 12:52 AM, Vladimir &#39;phcoder&#39; =
Serbinenko &lt;<br class=3D"gmail_msg">
&gt;&gt; &gt; <a href=3D"mailto:phcoder@gmail.com" class=3D"gmail_msg" targ=
et=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt; On Thu, Mar 16, 2017, 12:18 Gailu Singh &lt;<a href=3D"ma=
ilto:gailu96@gmail.com" class=3D"gmail_msg" target=3D"_blank">gailu96@gmail=
.com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; Hi Experts,<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; I am using grub2 with coreboot and configured with<br=
 class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; --with-platform=3Dcoreboot.<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; I am able to load grub2 from coreboot. However when I=
 run ls command,<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; I<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; do not see cbfsdisk. ls only shows<br class=3D"gmail_=
msg">
&gt;&gt; &gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)<br cl=
ass=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; I have added file in the cbfs as follows and need to =
access it but<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; when I<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; try (cbfsdisk)/myfile I get error disk &#39;cbfsdisk&=
#39; not found.<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; build/util/cbfstool/cbfstool build/coreboot.rom add -=
f myfile -n<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; myfile<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; -t raw<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; Any idea how to access myfile on cbfsdisk?<br class=
=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt; Try insmod cbfs<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; Thanks.<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; _______________________________________________<br cl=
ass=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_=
msg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/gru=
b-devel" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://l=
ists.gnu.org/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt; _______________________________________________<br class=
=3D"gmail_msg">
&gt;&gt; &gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg"=
 target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt; &gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-de=
vel" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists=
.gnu.org/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt; &gt; _______________________________________________<br class=3D"g=
mail_msg">
&gt;&gt; &gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" tar=
get=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"=
 rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu=
.org/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; _______________________________________________<br class=3D"gmail_=
msg">
&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=
=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org=
/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; _______________________________________________<br class=3D"gmail_msg"=
>
&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_b=
lank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mail=
man/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c1295a26adb96054ae7ccd7--

