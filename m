Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1com7B-0008IM-18
	for mharc-grub-devel@gnu.org; Fri, 17 Mar 2017 03:15:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43931)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1com76-0008IF-TP
	for grub-devel@gnu.org; Fri, 17 Mar 2017 03:15:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1com75-0002Lf-8n
	for grub-devel@gnu.org; Fri, 17 Mar 2017 03:15:52 -0400
Received: from mail-yw0-x22e.google.com ([2607:f8b0:4002:c05::22e]:33984)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1com75-0002LR-1F
	for grub-devel@gnu.org; Fri, 17 Mar 2017 03:15:51 -0400
Received: by mail-yw0-x22e.google.com with SMTP id p77so47689255ywg.1
	for <grub-devel@gnu.org>; Fri, 17 Mar 2017 00:15:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=Ce7WU1KCTElhVH5f6Bq/ZC6YPkBsMaHInVoOyPPehVg=;
	b=XdWd/p3zOE3Y9nmVPlO5N0iq7KrJXFrDk9ceVdze2RD4z/mVyRP5RujYWGI8r0Dc1V
	UOlOZZApFe7JJZ6IrRwKoudJCldn/S5vxhHLCowf543z11NxPmacv0+J5bDqtRMVRuru
	NJzI9PatzHc9iwmNYbz7X2JnKL/h9vib/HRZyaLNvEBejgsKNVhRuq+wwIxpMk9yYz+J
	f/lRfOzSHBfK/UAizd4XpYG98kb1z3kwvIJowNtal1dAW/dxjhNCyxab2rie8WxYoP0j
	5Gl5FX04xXAFTb/nGzh0nIheZk4kmtmE/+6iQ4AMUF3qwxioLYJ0U3e0P2Gtn3KZVfUn
	fMDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=Ce7WU1KCTElhVH5f6Bq/ZC6YPkBsMaHInVoOyPPehVg=;
	b=ZJDtvm8eYqkTBmkHGz95FiIXgslhd3LAy9Vd0HMYhQfJzfSAKEkH078bkzL/Vdy+CA
	EK761M5CPkVvkiePaIp470D9F6AMwOlQDycdrYSuPjL3O+XIHwFAWoq7e3sIGVcu9hoa
	QIAHg/w1UY0I7rc8DqW2UHhGoTPWlOpnG8dPRbbn4GcGOkHYmAEFpnOnYFs3kp6sk19+
	DDhAkjrpwFiUruChSoukQY8sJlH40J8vs/BOLM8rFYR4Ovs4J4ef4EN1BBHq/MXzeAiH
	4VcAO1pXPDZl4dbs0KkR1ageTg7zOogGJwdFYthVCfeUAz9xODBv0POXvRQDnZnkJq/6
	Pxfw==
X-Gm-Message-State: AFeK/H2j5nFP3jXE9nqoya8QU656gQinUI1LGACc9GCmW4k3Cn4pk3A92c51Fc4B1sW725EcfzJBUAqd5UN+sA==
X-Received: by 10.13.221.19 with SMTP id g19mr1687003ywe.21.1489734950309;
	Fri, 17 Mar 2017 00:15:50 -0700 (PDT)
MIME-Version: 1.0
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<CAEaD8JMus+jtMZmpc1zwjt-EeTOfQpdkyFXwR4bM0_YWRzk6nA@mail.gmail.com>
	<CAOifn+0nZHmqv1J03kw_SV6iBuYEj=vKMuwW8WbT6x1XADPnFA@mail.gmail.com>
In-Reply-To: <CAOifn+0nZHmqv1J03kw_SV6iBuYEj=vKMuwW8WbT6x1XADPnFA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 17 Mar 2017 07:15:39 +0000
Message-ID: <CAEaD8JNh9KX53NsWixVYbQD-2DXbmEB6dnjBf34585NpF_nSGg@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c064ed285d645054ae7f260
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::22e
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
X-List-Received-Date: Fri, 17 Mar 2017 07:15:54 -0000

--94eb2c064ed285d645054ae7f260
Content-Type: text/plain; charset=UTF-8

On Thu, Mar 16, 2017, 22:30 Gailu Singh <gailu96@gmail.com> wrote:

> Please find coreboot image attached. Zipped it to reduce size
>
This image is actually fine and is read correctly by fstest. Apparently for
some reason reading image at the end of 4GiB doesn't work. Can you try
dumping last 8M before 4G mark from /dev/mem ?

>
> On Fri, Mar 17, 2017 at 1:19 AM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>
>
> On Thu, Mar 16, 2017, 12:43 Gailu Singh <gailu96@gmail.com> wrote:
>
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
> Please share your coreboot image.
>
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

--94eb2c064ed285d645054ae7f260
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Mar 16, 2017, 2=
2:30 Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com">gailu96@gmail.com=
</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr" cl=
ass=3D"gmail_msg">Please find coreboot image attached. Zipped it to reduce =
size</div></blockquote></div><div>This image is actually fine and is read c=
orrectly by fstest. Apparently for some reason reading image at the end of =
4GiB doesn&#39;t work. Can you try dumping last 8M before 4G mark from /dev=
/mem ?</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div =
class=3D"gmail_extra gmail_msg"><br class=3D"gmail_msg"><div class=3D"gmail=
_quote gmail_msg">On Fri, Mar 17, 2017 at 1:19 AM, Vladimir &#39;phcoder&#3=
9; Serbinenko <span dir=3D"ltr" class=3D"gmail_msg">&lt;<a href=3D"mailto:p=
hcoder@gmail.com" class=3D"gmail_msg" target=3D"_blank">phcoder@gmail.com</=
a>&gt;</span> wrote:<br class=3D"gmail_msg"><blockquote class=3D"gmail_quot=
e gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex"><span class=3D"gmail_msg"><br class=3D"gmail_msg"><br class=3D"gm=
ail_msg"><div class=3D"gmail_quote gmail_msg"><div dir=3D"ltr" class=3D"gma=
il_msg">On Thu, Mar 16, 2017, 12:43 Gailu Singh &lt;<a href=3D"mailto:gailu=
96@gmail.com" class=3D"gmail_msg" target=3D"_blank">gailu96@gmail.com</a>&g=
t; wrote:<br class=3D"gmail_msg"></div><blockquote class=3D"gmail_quote gma=
il_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex"><div dir=3D"ltr" class=3D"m_3777496640948304016m_-3356788682026195989g=
mail_msg gmail_msg">&gt;&gt;<span style=3D"font-size:12.8px" class=3D"m_377=
7496640948304016m_-3356788682026195989gmail_msg gmail_msg">Try insmod cbfs<=
/span><div class=3D"gmail_quote m_3777496640948304016m_-3356788682026195989=
gmail_msg gmail_msg" style=3D"font-size:12.8px"><blockquote class=3D"gmail_=
quote m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex"><div dir=3D"ltr" class=3D"m_3777496640948304016m_-33567886820261=
95989m_-569499660864699677gmail-m_6125624948595361917gmail_msg m_3777496640=
948304016m_-3356788682026195989gmail_msg gmail_msg"></div></blockquote></di=
v><div class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_=
msg"><span style=3D"font-size:12.8px" class=3D"m_3777496640948304016m_-3356=
788682026195989gmail_msg gmail_msg"><br class=3D"m_3777496640948304016m_-33=
56788682026195989gmail_msg gmail_msg"></span></div><div class=3D"m_37774966=
40948304016m_-3356788682026195989gmail_msg gmail_msg"><span style=3D"font-s=
ize:12.8px" class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg g=
mail_msg">Trieed, it does not help. BTW cbfs is already included in my grub=
 elf image so I don&#39;t think I need to do insmod.</span></div><div class=
=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg"><span s=
tyle=3D"font-size:12.8px" class=3D"m_3777496640948304016m_-3356788682026195=
989gmail_msg gmail_msg"><br class=3D"m_3777496640948304016m_-33567886820261=
95989gmail_msg gmail_msg"></span></div><div class=3D"m_3777496640948304016m=
_-3356788682026195989gmail_msg gmail_msg"><div class=3D"m_37774966409483040=
16m_-3356788682026195989gmail_msg gmail_msg"><span style=3D"font-size:12.8p=
x" class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg"=
>./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O i386-coreboot -o de=
fault_payload.elf --modules=3D&#39;ls ahci pata ehci uhci ohci usb_keyboard=
 usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs&#39=
; --install-modules=3D&#39;linux search configfile normal cbtime cbls memrw=
 iorw minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi=
 chain test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu =
affs afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs=
 minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc proc=
fs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs password_pb=
kdf2 &#39; --fonts=3D --themes=3D --locales=3D -d grub-core/ /boot/grub/gru=
b.cfg=3D./coreboot.cfg</span></div><div class=3D"m_3777496640948304016m_-33=
56788682026195989gmail_msg gmail_msg"><span style=3D"font-size:12.8px" clas=
s=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg"><br cl=
ass=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg"></sp=
an></div><div class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg=
 gmail_msg"><span style=3D"font-size:12.8px" class=3D"m_3777496640948304016=
m_-3356788682026195989gmail_msg gmail_msg">This must be something else. AFA=
IK memdisk itself resides in CBFS, Strangely ls comman shows memdisk but no=
t cbfsdisk</span></div></div></div></blockquote></div></span><div class=3D"=
gmail_msg">Please share your coreboot image.</div><div class=3D"m_377749664=
0948304016HOEnZb gmail_msg"><div class=3D"m_3777496640948304016h5 gmail_msg=
"><div class=3D"gmail_quote gmail_msg"><blockquote class=3D"gmail_quote gma=
il_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex"><div dir=3D"ltr" class=3D"m_3777496640948304016m_-3356788682026195989g=
mail_msg gmail_msg"><div class=3D"m_3777496640948304016m_-33567886820261959=
89gmail_msg gmail_msg"><div style=3D"font-size:12.8px" class=3D"m_377749664=
0948304016m_-3356788682026195989gmail_msg gmail_msg"><br class=3D"m_3777496=
640948304016m_-3356788682026195989gmail_msg gmail_msg"></div></div></div><d=
iv class=3D"gmail_extra m_3777496640948304016m_-3356788682026195989gmail_ms=
g gmail_msg"><br class=3D"m_3777496640948304016m_-3356788682026195989gmail_=
msg gmail_msg"><div class=3D"gmail_quote m_3777496640948304016m_-3356788682=
026195989gmail_msg gmail_msg">On Fri, Mar 17, 2017 at 12:52 AM, Vladimir &#=
39;phcoder&#39; Serbinenko <span dir=3D"ltr" class=3D"m_3777496640948304016=
m_-3356788682026195989gmail_msg gmail_msg">&lt;<a href=3D"mailto:phcoder@gm=
ail.com" class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmai=
l_msg" target=3D"_blank">phcoder@gmail.com</a>&gt;</span> wrote:<br class=
=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg"><blockq=
uote class=3D"gmail_quote m_3777496640948304016m_-3356788682026195989gmail_=
msg gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;paddin=
g-left:1ex"><span class=3D"m_3777496640948304016m_-3356788682026195989gmail=
_msg gmail_msg"><br class=3D"m_3777496640948304016m_-3356788682026195989gma=
il_msg gmail_msg"><br class=3D"m_3777496640948304016m_-3356788682026195989g=
mail_msg gmail_msg"><div class=3D"gmail_quote m_3777496640948304016m_-33567=
88682026195989gmail_msg gmail_msg"><div dir=3D"ltr" class=3D"m_377749664094=
8304016m_-3356788682026195989gmail_msg gmail_msg">On Thu, Mar 16, 2017, 12:=
18 Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com" class=3D"m_37774966=
40948304016m_-3356788682026195989gmail_msg gmail_msg" target=3D"_blank">gai=
lu96@gmail.com</a>&gt; wrote:<br class=3D"m_3777496640948304016m_-335678868=
2026195989gmail_msg gmail_msg"></div><blockquote class=3D"gmail_quote m_377=
7496640948304016m_-3356788682026195989gmail_msg gmail_msg" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr" cl=
ass=3D"m_3777496640948304016m_-3356788682026195989m_-569499660864699677m_61=
25624948595361917gmail_msg m_3777496640948304016m_-3356788682026195989gmail=
_msg gmail_msg">Hi Experts,<div class=3D"m_3777496640948304016m_-3356788682=
026195989m_-569499660864699677m_6125624948595361917gmail_msg m_377749664094=
8304016m_-3356788682026195989gmail_msg gmail_msg"><br class=3D"m_3777496640=
948304016m_-3356788682026195989m_-569499660864699677m_6125624948595361917gm=
ail_msg m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg"></d=
iv><div class=3D"m_3777496640948304016m_-3356788682026195989m_-569499660864=
699677m_6125624948595361917gmail_msg m_3777496640948304016m_-33567886820261=
95989gmail_msg gmail_msg">I am using grub2 with coreboot and configured wit=
h=C2=A0<span style=3D"background-color:rgb(249,249,249);color:black;font-fa=
mily:monospace,courier;font-size:14px;white-space:pre-wrap" class=3D"m_3777=
496640948304016m_-3356788682026195989m_-569499660864699677m_612562494859536=
1917gmail_msg m_3777496640948304016m_-3356788682026195989gmail_msg gmail_ms=
g">--with-platform=3Dcoreboot. </span></div><div class=3D"m_377749664094830=
4016m_-3356788682026195989m_-569499660864699677m_6125624948595361917gmail_m=
sg m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg"><br clas=
s=3D"m_3777496640948304016m_-3356788682026195989m_-569499660864699677m_6125=
624948595361917gmail_msg m_3777496640948304016m_-3356788682026195989gmail_m=
sg gmail_msg"></div><div class=3D"m_3777496640948304016m_-33567886820261959=
89m_-569499660864699677m_6125624948595361917gmail_msg m_3777496640948304016=
m_-3356788682026195989gmail_msg gmail_msg">I am able to load grub2 from cor=
eboot. However when I run ls command, I do not see cbfsdisk. ls only shows<=
/div><div class=3D"m_3777496640948304016m_-3356788682026195989m_-5694996608=
64699677m_6125624948595361917gmail_msg m_3777496640948304016m_-335678868202=
6195989gmail_msg gmail_msg"><br class=3D"m_3777496640948304016m_-3356788682=
026195989m_-569499660864699677m_6125624948595361917gmail_msg m_377749664094=
8304016m_-3356788682026195989gmail_msg gmail_msg"></div><div class=3D"m_377=
7496640948304016m_-3356788682026195989m_-569499660864699677m_61256249485953=
61917gmail_msg m_3777496640948304016m_-3356788682026195989gmail_msg gmail_m=
sg">(memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)</div><div class=3D"m_37=
77496640948304016m_-3356788682026195989m_-569499660864699677m_6125624948595=
361917gmail_msg m_3777496640948304016m_-3356788682026195989gmail_msg gmail_=
msg"><br class=3D"m_3777496640948304016m_-3356788682026195989m_-56949966086=
4699677m_6125624948595361917gmail_msg m_3777496640948304016m_-3356788682026=
195989gmail_msg gmail_msg"></div><div class=3D"m_3777496640948304016m_-3356=
788682026195989m_-569499660864699677m_6125624948595361917gmail_msg m_377749=
6640948304016m_-3356788682026195989gmail_msg gmail_msg">I have added file i=
n the cbfs as follows and need to access it but when I try (cbfsdisk)/myfil=
e I get error disk &#39;cbfsdisk&#39; not found. =C2=A0</div><div class=3D"=
m_3777496640948304016m_-3356788682026195989m_-569499660864699677m_612562494=
8595361917gmail_msg m_3777496640948304016m_-3356788682026195989gmail_msg gm=
ail_msg"><br class=3D"m_3777496640948304016m_-3356788682026195989m_-5694996=
60864699677m_6125624948595361917gmail_msg m_3777496640948304016m_-335678868=
2026195989gmail_msg gmail_msg"></div><div class=3D"m_3777496640948304016m_-=
3356788682026195989m_-569499660864699677m_6125624948595361917gmail_msg m_37=
77496640948304016m_-3356788682026195989gmail_msg gmail_msg"><div class=3D"m=
_3777496640948304016m_-3356788682026195989m_-569499660864699677m_6125624948=
595361917gmail_msg m_3777496640948304016m_-3356788682026195989gmail_msg gma=
il_msg">build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n my=
file -t raw</div></div><div class=3D"m_3777496640948304016m_-33567886820261=
95989m_-569499660864699677m_6125624948595361917gmail_msg m_3777496640948304=
016m_-3356788682026195989gmail_msg gmail_msg"><br class=3D"m_37774966409483=
04016m_-3356788682026195989m_-569499660864699677m_6125624948595361917gmail_=
msg m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg"></div><=
div class=3D"m_3777496640948304016m_-3356788682026195989m_-5694996608646996=
77m_6125624948595361917gmail_msg m_3777496640948304016m_-335678868202619598=
9gmail_msg gmail_msg">Any idea how to access myfile on cbfsdisk?</div></div=
></blockquote></div></span><div class=3D"m_3777496640948304016m_-3356788682=
026195989gmail_msg gmail_msg">Try insmod cbfs</div><div class=3D"gmail_quot=
e m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg"><blockquo=
te class=3D"gmail_quote m_3777496640948304016m_-3356788682026195989gmail_ms=
g gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex"><div dir=3D"ltr" class=3D"m_3777496640948304016m_-335678868202619=
5989m_-569499660864699677m_6125624948595361917gmail_msg m_37774966409483040=
16m_-3356788682026195989gmail_msg gmail_msg"><div class=3D"m_37774966409483=
04016m_-3356788682026195989m_-569499660864699677m_6125624948595361917gmail_=
msg m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg"><br cla=
ss=3D"m_3777496640948304016m_-3356788682026195989m_-569499660864699677m_612=
5624948595361917gmail_msg m_3777496640948304016m_-3356788682026195989gmail_=
msg gmail_msg"></div><div class=3D"m_3777496640948304016m_-3356788682026195=
989m_-569499660864699677m_6125624948595361917gmail_msg m_377749664094830401=
6m_-3356788682026195989gmail_msg gmail_msg">Thanks.</div></div>
_______________________________________________<br class=3D"m_3777496640948=
304016m_-3356788682026195989m_-569499660864699677m_6125624948595361917gmail=
_msg m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg">
Grub-devel mailing list<br class=3D"m_3777496640948304016m_-335678868202619=
5989m_-569499660864699677m_6125624948595361917gmail_msg m_37774966409483040=
16m_-3356788682026195989gmail_msg gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_3777496640948304016m_-3356=
788682026195989m_-569499660864699677m_6125624948595361917gmail_msg m_377749=
6640948304016m_-3356788682026195989gmail_msg gmail_msg" target=3D"_blank">G=
rub-devel@gnu.org</a><br class=3D"m_3777496640948304016m_-33567886820261959=
89m_-569499660864699677m_6125624948595361917gmail_msg m_3777496640948304016=
m_-3356788682026195989gmail_msg gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_3777496640948304016m_-3356788682026195989m_-56949966086469=
9677m_6125624948595361917gmail_msg m_3777496640948304016m_-3356788682026195=
989gmail_msg gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/lis=
tinfo/grub-devel</a><br class=3D"m_3777496640948304016m_-335678868202619598=
9m_-569499660864699677m_6125624948595361917gmail_msg m_3777496640948304016m=
_-3356788682026195989gmail_msg gmail_msg">
</blockquote></div>
<br class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg=
">_______________________________________________<br class=3D"m_37774966409=
48304016m_-3356788682026195989gmail_msg gmail_msg">
Grub-devel mailing list<br class=3D"m_3777496640948304016m_-335678868202619=
5989gmail_msg gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_3777496640948304016m_-3356=
788682026195989gmail_msg gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a=
><br class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_ms=
g">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_m=
sg" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a>=
<br class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg=
">
<br class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg=
"></blockquote></div><br class=3D"m_3777496640948304016m_-33567886820261959=
89gmail_msg gmail_msg"></div>
_______________________________________________<br class=3D"m_3777496640948=
304016m_-3356788682026195989gmail_msg gmail_msg">
Grub-devel mailing list<br class=3D"m_3777496640948304016m_-335678868202619=
5989gmail_msg gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_3777496640948304016m_-3356=
788682026195989gmail_msg gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a=
><br class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_ms=
g">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_m=
sg" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a>=
<br class=3D"m_3777496640948304016m_-3356788682026195989gmail_msg gmail_msg=
">
</blockquote></div>
</div></div><br class=3D"gmail_msg">_______________________________________=
________<br class=3D"gmail_msg">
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

--94eb2c064ed285d645054ae7f260--

