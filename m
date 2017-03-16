Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cobIs-00040e-Un
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2017 15:43:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38487)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cobIq-00040X-8v
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:43:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cobIp-0002Pg-4g
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:43:16 -0400
Received: from mail-vk0-x235.google.com ([2607:f8b0:400c:c05::235]:36186)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cobIo-0002PY-Uu
	for grub-devel@gnu.org; Thu, 16 Mar 2017 15:43:15 -0400
Received: by mail-vk0-x235.google.com with SMTP id j64so15407662vkg.3
	for <grub-devel@gnu.org>; Thu, 16 Mar 2017 12:43:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=6RWgcUJkkNV4xis1a39yWgArGl1jqoUIir3GFJf047Y=;
	b=LnwmZ33SqnbQsEGVvpr5K8V0MRFPvbxb15SFUUaBzGejpO6gAri+pMvnG4e3kWARVf
	9swx24x5nZWE9RbwyPdGr4/P491jYm+gV9jd2pBxQ0g9vvUTzjASxtyCpEzaZ6kskvr5
	rcqa6uzkFXUNdhZ7qRP4hoYvd13tuTlQ5RhMqeBbeJ1gJpC5VDmLZ4S2woBIWvV+eYo2
	NKCYN9xeEl8O7Ug/wAkQ3eX1+4iikCF90THw4eYt16vj47zugmeKYJAsow9MBu22XNE4
	fdYGdAbEv754QShzd4iyhAAtPP5D+6Bc1CEwVfzF1e8xrYuIt3TypH33FLMEpnwrIknF
	npMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=6RWgcUJkkNV4xis1a39yWgArGl1jqoUIir3GFJf047Y=;
	b=XaDrdk7eOCMX66IUgDU0It0J5yHd29TR5+GEikVf8uf1szLzt4h1YqcjwA78d73b9i
	9WNDkutmkbjRd3fHb9SnRYdHPFKE9Gkbe4pjHf0mNSl9LdvOADfOjH8spatoxmRR0I6i
	TSfmcPhX6VIXt+xTMsOvoKdFWn7BdxvFk95dRFufopcoL/8RoX0YJPZaSziUBZt+Boxr
	rtyLRs3MJuXIGjD5sNuRlH566HyJqGH+aJtBChLvKw3Z5ojQfQ+D3KemjKdHMTCbVJy/
	GBaY20JpiMbUsk6mTB+iGQpALUXjp2tAVPYLQ+I3NTBgK35v4ajrD5tiYZi4RHcyvD5L
	3HLA==
X-Gm-Message-State: AFeK/H2oul4DPak3qcRH0lOEVcRccdOfKFBgWgZViFtUQiUDvKxTwMxUACjYBBd4Ye8Ocz0gK8mhxatfeOwtaQ==
X-Received: by 10.31.148.71 with SMTP id w68mr3566263vkd.87.1489693394062;
	Thu, 16 Mar 2017 12:43:14 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Thu, 16 Mar 2017 12:43:13 -0700 (PDT)
In-Reply-To: <CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Fri, 17 Mar 2017 01:13:13 +0530
Message-ID: <CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1142619093fa23054ade45a8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::235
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
X-List-Received-Date: Thu, 16 Mar 2017 19:43:17 -0000

--001a1142619093fa23054ade45a8
Content-Type: text/plain; charset=UTF-8

>>Try insmod cbfs

>
Trieed, it does not help. BTW cbfs is already included in my grub elf image
so I don't think I need to do insmod.

./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o
default_payload.elf --modules='ls ahci pata ehci uhci ohci usb_keyboard
usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
--install-modules='linux search configfile normal cbtime cbls memrw iorw
minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain
test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu affs
afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs
minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc
procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs
password_pbkdf2 ' --fonts= --themes= --locales= -d grub-core/
/boot/grub/grub.cfg=./coreboot.cfg

This must be something else. AFAIK memdisk itself resides in CBFS,
Strangely ls comman shows memdisk but not cbfsdisk


On Fri, Mar 17, 2017 at 12:52 AM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:
>
>> Hi Experts,
>>
>> I am using grub2 with coreboot and configured with --with-platform=coreboot.
>>
>>
>> I am able to load grub2 from coreboot. However when I run ls command, I
>> do not see cbfsdisk. ls only shows
>>
>> (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)
>>
>> I have added file in the cbfs as follows and need to access it but when I
>> try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not found.
>>
>> build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n myfile
>> -t raw
>>
>> Any idea how to access myfile on cbfsdisk?
>>
> Try insmod cbfs
>
>>
>> Thanks.
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a1142619093fa23054ade45a8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">&gt;&gt;<span style=3D"font-size:12.8px">Try insmod cbfs</=
span><div class=3D"gmail_quote" style=3D"font-size:12.8px"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid r=
gb(204,204,204);padding-left:1ex"><div dir=3D"ltr" class=3D"gmail-m_6125624=
948595361917gmail_msg"></div></blockquote></div><div><span style=3D"font-si=
ze:12.8px"><br></span></div><div><span style=3D"font-size:12.8px">Trieed, i=
t does not help. BTW cbfs is already included in my grub elf image so I don=
&#39;t think I need to do insmod.</span></div><div><span style=3D"font-size=
:12.8px"><br></span></div><div><div><span style=3D"font-size:12.8px">./grub=
-mkstandalone --grub-mkimage=3D./grub-mkimage -O i386-coreboot -o default_p=
ayload.elf --modules=3D&#39;ls ahci pata ehci uhci ohci usb_keyboard usbms =
part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs&#39; --ins=
tall-modules=3D&#39;linux search configfile normal cbtime cbls memrw iorw m=
inicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain =
test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu affs af=
s bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs minix =
minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc procfs reis=
erfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs password_pbkdf2 &#=
39; --fonts=3D --themes=3D --locales=3D -d grub-core/ /boot/grub/grub.cfg=
=3D./coreboot.cfg</span></div><div><span style=3D"font-size:12.8px"><br></s=
pan></div><div><span style=3D"font-size:12.8px">This must be something else=
. AFAIK memdisk itself resides in CBFS, Strangely ls comman shows memdisk b=
ut not cbfsdisk</span></div><div style=3D"font-size:12.8px"><br></div></div=
></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Ma=
r 17, 2017 at 12:52 AM, Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"=
ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gma=
il.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=
=3D""><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Mar 16, 2=
017, 12:18 Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com" target=3D"_=
blank">gailu96@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex"><div dir=3D"ltr" class=3D"m_6125624948595361917gmail_msg">Hi Experts,<=
div class=3D"m_6125624948595361917gmail_msg"><br class=3D"m_612562494859536=
1917gmail_msg"></div><div class=3D"m_6125624948595361917gmail_msg">I am usi=
ng grub2 with coreboot and configured with=C2=A0<span style=3D"background-c=
olor:rgb(249,249,249);color:black;font-family:monospace,courier;font-size:1=
4px;white-space:pre-wrap" class=3D"m_6125624948595361917gmail_msg">--with-p=
latform=3Dcoreboot. </span></div><div class=3D"m_6125624948595361917gmail_m=
sg"><br class=3D"m_6125624948595361917gmail_msg"></div><div class=3D"m_6125=
624948595361917gmail_msg">I am able to load grub2 from coreboot. However wh=
en I run ls command, I do not see cbfsdisk. ls only shows</div><div class=
=3D"m_6125624948595361917gmail_msg"><br class=3D"m_6125624948595361917gmail=
_msg"></div><div class=3D"m_6125624948595361917gmail_msg">(memdisk) (ahci0)=
 (ahci0,msdos1) (ahci0,msdos2)</div><div class=3D"m_6125624948595361917gmai=
l_msg"><br class=3D"m_6125624948595361917gmail_msg"></div><div class=3D"m_6=
125624948595361917gmail_msg">I have added file in the cbfs as follows and n=
eed to access it but when I try (cbfsdisk)/myfile I get error disk &#39;cbf=
sdisk&#39; not found. =C2=A0</div><div class=3D"m_6125624948595361917gmail_=
msg"><br class=3D"m_6125624948595361917gmail_msg"></div><div class=3D"m_612=
5624948595361917gmail_msg"><div class=3D"m_6125624948595361917gmail_msg">bu=
ild/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n myfile -t ra=
w</div></div><div class=3D"m_6125624948595361917gmail_msg"><br class=3D"m_6=
125624948595361917gmail_msg"></div><div class=3D"m_6125624948595361917gmail=
_msg">Any idea how to access myfile on cbfsdisk?</div></div></blockquote></=
div></span><div>Try insmod cbfs</div><div class=3D"gmail_quote"><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex"><div dir=3D"ltr" class=3D"m_6125624948595361917gmail_ms=
g"><div class=3D"m_6125624948595361917gmail_msg"><br class=3D"m_61256249485=
95361917gmail_msg"></div><div class=3D"m_6125624948595361917gmail_msg">Than=
ks.</div></div>
______________________________<wbr>_________________<br class=3D"m_61256249=
48595361917gmail_msg">
Grub-devel mailing list<br class=3D"m_6125624948595361917gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_6125624948595361917gmail_m=
sg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_6125624948595361=
917gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_6125624948595361917gmail_msg" target=3D"_blank">https://li=
sts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_612562494859=
5361917gmail_msg">
</blockquote></div>
<br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div>

--001a1142619093fa23054ade45a8--

