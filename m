Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cobOp-0006Ja-Vo
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2017 15:49:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40242)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cobOj-0006Fy-CO
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:49:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cobOi-0004br-A3
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:49:21 -0400
Received: from mail-yw0-x22d.google.com ([2607:f8b0:4002:c05::22d]:32912)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cobOi-0004bW-4O
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:49:20 -0400
Received: by mail-yw0-x22d.google.com with SMTP id v76so40368487ywg.0
	for <grub-devel@gnu.org>; Thu, 16 Mar 2017 12:49:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=oBlBSy+fHV0j3MXNQMhHs1MN+9X745m2gjtrGgqQis8=;
	b=Np0BOupFso9QJAaA+CHSrwan3v0IOartkFlTunt/gtoA8bZEN9YpzHYL/5FUbuhtWS
	CBV+OBekLkSrpZkjUYxw/upnz7WRL7co3iKE1dfA9j+pxpEMaf7mSaxjz3OxYrMTpIeI
	FlXJyIbQ7vLLSytMrLWeH+9W0Y4ABIjwHdzKSDePScgEEYV84HJkH/5vPcoyJ+PKHvDP
	+8u4Sz32XsEiIk7/kPHV9j+yth+YWoDKC0/l7sfOqAXFU4uZBrDHvHBFfWqH5y9FiN9w
	/YJM2RHEeD7zKfxXaiW+NPqaJbo5GX5WjqMFkkN6ukeuuKeI23xFcgZOiBk+RsfG69/v
	XBrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=oBlBSy+fHV0j3MXNQMhHs1MN+9X745m2gjtrGgqQis8=;
	b=mVMAStnSS5brWaHDl2s4dk9+ZDkdKNlUjiQVpSeGlEvBWGPcAlZGe0cXcJn1BHk4Tg
	I+3ETjKaMz82/aJM7CsHscvqcxU15khqx0ogy+KZvJuLHqB+dOgWQTG8jp3+eZ6pmon3
	fzLXewOGxxyk5NgydQhdYvOHHxl4ekqPbwDihuZbXROes7rbwZKnP/DGRslA1HlLAgpK
	ckJhaWgIjVY2kF0qSpdTCpLdM/VEDnAQgXitGwGBbJKk0Sn8iwsIcN9EY9NPgjpCM4Y5
	6oDThCpDTh1ku/Job7k8+veX6/Yx4Q9kNA7p2gsmkt1qyDGt/DeR67Uuci1SYQeb5d72
	DLQQ==
X-Gm-Message-State: AFeK/H3Bg+ZS3ujjxR4TyCTtEjDnD62/DiZPBFaCYGO34XYcxmxxQHprOCTrDiXKH/VvpfYPkIoga9UohBxm8w==
X-Received: by 10.13.210.196 with SMTP id u187mr9035051ywd.48.1489693759175;
	Thu, 16 Mar 2017 12:49:19 -0700 (PDT)
MIME-Version: 1.0
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
In-Reply-To: <CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 16 Mar 2017 19:49:08 +0000
Message-ID: <CAEaD8JMus+jtMZmpc1zwjt-EeTOfQpdkyFXwR4bM0_YWRzk6nA@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114daace5706cc054ade5b70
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
X-List-Received-Date: Thu, 16 Mar 2017 19:49:22 -0000

--001a114daace5706cc054ade5b70
Content-Type: text/plain; charset=UTF-8

On Thu, Mar 16, 2017, 12:43 Gailu Singh <gailu96@gmail.com> wrote:

> >>Try insmod cbfs
>
>
> Trieed, it does not help. BTW cbfs is already included in my grub elf
> image so I don't think I need to do insmod.
>
> ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o
> default_payload.elf --modules='ls ahci pata ehci uhci ohci usb_keyboard
> usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
> --install-modules='linux search configfile normal cbtime cbls memrw iorw
> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain
> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu affs
> afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs
> minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc
> procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs
> password_pbkdf2 ' --fonts= --themes= --locales= -d grub-core/
> /boot/grub/grub.cfg=./coreboot.cfg
>
> This must be something else. AFAIK memdisk itself resides in CBFS,
> Strangely ls comman shows memdisk but not cbfsdisk
>
Please share your coreboot image.

>
>
> On Fri, Mar 17, 2017 at 12:52 AM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>
>
> On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:
>
> Hi Experts,
>
> I am using grub2 with coreboot and configured with --with-platform=coreboot.
>
>
> I am able to load grub2 from coreboot. However when I run ls command, I do
> not see cbfsdisk. ls only shows
>
> (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)
>
> I have added file in the cbfs as follows and need to access it but when I
> try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not found.
>
> build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n myfile -t
> raw
>
> Any idea how to access myfile on cbfsdisk?
>
> Try insmod cbfs
>
>
> Thanks.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114daace5706cc054ade5b70
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Mar 16, 2017, 1=
2:43 Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com">gailu96@gmail.com=
</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr" cl=
ass=3D"gmail_msg">&gt;&gt;<span style=3D"font-size:12.8px" class=3D"gmail_m=
sg">Try insmod cbfs</span><div class=3D"gmail_quote gmail_msg" style=3D"fon=
t-size:12.8px"><blockquote class=3D"gmail_quote gmail_msg" style=3D"margin:=
0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">=
<div dir=3D"ltr" class=3D"m_-569499660864699677gmail-m_6125624948595361917g=
mail_msg gmail_msg"></div></blockquote></div><div class=3D"gmail_msg"><span=
 style=3D"font-size:12.8px" class=3D"gmail_msg"><br class=3D"gmail_msg"></s=
pan></div><div class=3D"gmail_msg"><span style=3D"font-size:12.8px" class=
=3D"gmail_msg">Trieed, it does not help. BTW cbfs is already included in my=
 grub elf image so I don&#39;t think I need to do insmod.</span></div><div =
class=3D"gmail_msg"><span style=3D"font-size:12.8px" class=3D"gmail_msg"><b=
r class=3D"gmail_msg"></span></div><div class=3D"gmail_msg"><div class=3D"g=
mail_msg"><span style=3D"font-size:12.8px" class=3D"gmail_msg">./grub-mksta=
ndalone --grub-mkimage=3D./grub-mkimage -O i386-coreboot -o default_payload=
.elf --modules=3D&#39;ls ahci pata ehci uhci ohci usb_keyboard usbms part_m=
sdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs&#39; --install-m=
odules=3D&#39;linux search configfile normal cbtime cbls memrw iorw minicmd=
 lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain test s=
erial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu affs afs bfs =
btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs minix minix2=
 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc procfs reiserfs r=
omfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs password_pbkdf2 &#39; --=
fonts=3D --themes=3D --locales=3D -d grub-core/ /boot/grub/grub.cfg=3D./cor=
eboot.cfg</span></div><div class=3D"gmail_msg"><span style=3D"font-size:12.=
8px" class=3D"gmail_msg"><br class=3D"gmail_msg"></span></div><div class=3D=
"gmail_msg"><span style=3D"font-size:12.8px" class=3D"gmail_msg">This must =
be something else. AFAIK memdisk itself resides in CBFS, Strangely ls comma=
n shows memdisk but not cbfsdisk</span></div></div></div></blockquote></div=
><div>Please share your coreboot image.</div><div class=3D"gmail_quote"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex"><div dir=3D"ltr" class=3D"gmail_msg"><div class=
=3D"gmail_msg"><div style=3D"font-size:12.8px" class=3D"gmail_msg"><br clas=
s=3D"gmail_msg"></div></div></div><div class=3D"gmail_extra gmail_msg"><br =
class=3D"gmail_msg"><div class=3D"gmail_quote gmail_msg">On Fri, Mar 17, 20=
17 at 12:52 AM, Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr" cla=
ss=3D"gmail_msg">&lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"gmail_ms=
g" target=3D"_blank">phcoder@gmail.com</a>&gt;</span> wrote:<br class=3D"gm=
ail_msg"><blockquote class=3D"gmail_quote gmail_msg" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=3D"gmail_msg"=
><br class=3D"gmail_msg"><br class=3D"gmail_msg"><div class=3D"gmail_quote =
gmail_msg"><div dir=3D"ltr" class=3D"gmail_msg">On Thu, Mar 16, 2017, 12:18=
 Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com" class=3D"gmail_msg" t=
arget=3D"_blank">gailu96@gmail.com</a>&gt; wrote:<br class=3D"gmail_msg"></=
div><blockquote class=3D"gmail_quote gmail_msg" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr" class=3D"m_-5=
69499660864699677m_6125624948595361917gmail_msg gmail_msg">Hi Experts,<div =
class=3D"m_-569499660864699677m_6125624948595361917gmail_msg gmail_msg"><br=
 class=3D"m_-569499660864699677m_6125624948595361917gmail_msg gmail_msg"></=
div><div class=3D"m_-569499660864699677m_6125624948595361917gmail_msg gmail=
_msg">I am using grub2 with coreboot and configured with=C2=A0<span style=
=3D"background-color:rgb(249,249,249);color:black;font-family:monospace,cou=
rier;font-size:14px;white-space:pre-wrap" class=3D"m_-569499660864699677m_6=
125624948595361917gmail_msg gmail_msg">--with-platform=3Dcoreboot. </span><=
/div><div class=3D"m_-569499660864699677m_6125624948595361917gmail_msg gmai=
l_msg"><br class=3D"m_-569499660864699677m_6125624948595361917gmail_msg gma=
il_msg"></div><div class=3D"m_-569499660864699677m_6125624948595361917gmail=
_msg gmail_msg">I am able to load grub2 from coreboot. However when I run l=
s command, I do not see cbfsdisk. ls only shows</div><div class=3D"m_-56949=
9660864699677m_6125624948595361917gmail_msg gmail_msg"><br class=3D"m_-5694=
99660864699677m_6125624948595361917gmail_msg gmail_msg"></div><div class=3D=
"m_-569499660864699677m_6125624948595361917gmail_msg gmail_msg">(memdisk) (=
ahci0) (ahci0,msdos1) (ahci0,msdos2)</div><div class=3D"m_-5694996608646996=
77m_6125624948595361917gmail_msg gmail_msg"><br class=3D"m_-569499660864699=
677m_6125624948595361917gmail_msg gmail_msg"></div><div class=3D"m_-5694996=
60864699677m_6125624948595361917gmail_msg gmail_msg">I have added file in t=
he cbfs as follows and need to access it but when I try (cbfsdisk)/myfile I=
 get error disk &#39;cbfsdisk&#39; not found. =C2=A0</div><div class=3D"m_-=
569499660864699677m_6125624948595361917gmail_msg gmail_msg"><br class=3D"m_=
-569499660864699677m_6125624948595361917gmail_msg gmail_msg"></div><div cla=
ss=3D"m_-569499660864699677m_6125624948595361917gmail_msg gmail_msg"><div c=
lass=3D"m_-569499660864699677m_6125624948595361917gmail_msg gmail_msg">buil=
d/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n myfile -t raw<=
/div></div><div class=3D"m_-569499660864699677m_6125624948595361917gmail_ms=
g gmail_msg"><br class=3D"m_-569499660864699677m_6125624948595361917gmail_m=
sg gmail_msg"></div><div class=3D"m_-569499660864699677m_612562494859536191=
7gmail_msg gmail_msg">Any idea how to access myfile on cbfsdisk?</div></div=
></blockquote></div></span><div class=3D"gmail_msg">Try insmod cbfs</div><d=
iv class=3D"gmail_quote gmail_msg"><blockquote class=3D"gmail_quote gmail_m=
sg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
><div dir=3D"ltr" class=3D"m_-569499660864699677m_6125624948595361917gmail_=
msg gmail_msg"><div class=3D"m_-569499660864699677m_6125624948595361917gmai=
l_msg gmail_msg"><br class=3D"m_-569499660864699677m_6125624948595361917gma=
il_msg gmail_msg"></div><div class=3D"m_-569499660864699677m_61256249485953=
61917gmail_msg gmail_msg">Thanks.</div></div>
_______________________________________________<br class=3D"m_-569499660864=
699677m_6125624948595361917gmail_msg gmail_msg">
Grub-devel mailing list<br class=3D"m_-569499660864699677m_6125624948595361=
917gmail_msg gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_-569499660864699677m_61256=
24948595361917gmail_msg gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a>=
<br class=3D"m_-569499660864699677m_6125624948595361917gmail_msg gmail_msg"=
>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_-569499660864699677m_6125624948595361917gmail_msg gmail_ms=
g" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><=
br class=3D"m_-569499660864699677m_6125624948595361917gmail_msg gmail_msg">
</blockquote></div>
<br class=3D"gmail_msg">_______________________________________________<br =
class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg"></blockquote></div><br class=3D"gmail_msg"></div>
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114daace5706cc054ade5b70--

