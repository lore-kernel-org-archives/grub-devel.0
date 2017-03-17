Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1corrw-0002sD-Dx
	for mharc-grub-devel@gnu.org; Fri, 17 Mar 2017 09:24:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55359)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1corrs-0002ot-Q2
	for grub-devel@gnu.org; Fri, 17 Mar 2017 09:24:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1corrr-0003tD-0p
	for grub-devel@gnu.org; Fri, 17 Mar 2017 09:24:32 -0400
Received: from mail-ua0-x22e.google.com ([2607:f8b0:400c:c08::22e]:36148)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1corrq-0003si-Pt
	for grub-devel@gnu.org; Fri, 17 Mar 2017 09:24:30 -0400
Received: by mail-ua0-x22e.google.com with SMTP id 72so43845566uaf.3
	for <grub-devel@gnu.org>; Fri, 17 Mar 2017 06:24:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=ZARmtJDIVdX7kg7loVc0j6KuTKk8D9ywA+U3E2sSSVg=;
	b=Jiy5KBU3HhogUjlUP/Fm2iwGJNAK4yzTcQZsFBzxVkTWT2yD6proF+hGTqNV1UYuJb
	vEtT07R8gvaiH0Zg2SbxKHfvOsRyr/YqnYI8QOm4Hli/sfptvAz9vbNMU8j8uraStvac
	LTpSl+szTxMD0F7ZGWcexIaRGmKt5Q15CCgy4WbBVtwOKh2nMRPCa76xQ0PrnPbGaN08
	bv5B6ASNg+VM4JBi/XsQ7ZG5si1AUZrBdes7HE8js1+pfgeUc6q/BX3vE2f+lMDyr100
	Mkg+Nok2XyDpPzcS94DLTol+CVia8xpH/Ze80DHcGCOUM89SEs3EUU78GCH0O4m696jd
	mlrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=ZARmtJDIVdX7kg7loVc0j6KuTKk8D9ywA+U3E2sSSVg=;
	b=sb51B4N1axMknqIv5oB8txu85KVdpNJJKTs1ExRPs9iMM9SUYXvRX1psPptydhXEZA
	NUHHpuh5FBfSkRka0nQOS3iVAcqwXmfwStTwmqzsDF3FUpjj4/r20sjlNBoomp+BNeUV
	d+6vG/9VDhtQyN029LIBjJmb/mHCXQtxiUPZGUBpLrsPO442/wBVUNGuxBwILCZCwPj1
	4crRmcan05vCCDQqbkaeuIUqZtzSr5W+HeuBF/scPBLv7zp/eFNBvOqHJdomklrNPmtJ
	9zuh4PIE1j9Ckgvp2kQE2xHQe4/KQzd2QbB6pzHMhUEdiotq+yQkYGUTKmGshviepX3b
	PZ1w==
X-Gm-Message-State: AFeK/H2b146HhV1vHwyniN08fzkg73QXvm1XknNdrL2gkvE5BT41Q8Rxi0GrSWpJJgK4JmQ8yoFP1zTdy6uwbw==
X-Received: by 10.176.85.29 with SMTP id t29mr6776742uaa.82.1489757069946;
	Fri, 17 Mar 2017 06:24:29 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Fri, 17 Mar 2017 06:24:29 -0700 (PDT)
In-Reply-To: <CAEaD8JNh9KX53NsWixVYbQD-2DXbmEB6dnjBf34585NpF_nSGg@mail.gmail.com>
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<CAEaD8JMus+jtMZmpc1zwjt-EeTOfQpdkyFXwR4bM0_YWRzk6nA@mail.gmail.com>
	<CAOifn+0nZHmqv1J03kw_SV6iBuYEj=vKMuwW8WbT6x1XADPnFA@mail.gmail.com>
	<CAEaD8JNh9KX53NsWixVYbQD-2DXbmEB6dnjBf34585NpF_nSGg@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Fri, 17 Mar 2017 18:54:29 +0530
Message-ID: <CAOifn+3VAAcYjRK-H7MrEMaG7Vnuas=JzR7CCaCYTBZpN9usYA@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045dd7f8f4bd37054aed183f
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
X-List-Received-Date: Fri, 17 Mar 2017 13:24:34 -0000

--f403045dd7f8f4bd37054aed183f
Content-Type: text/plain; charset=UTF-8

@Vladimir
I do not have serial console (board has memory mapped uart not support in
grub) to capture memory details. Also on graphics console I can not give
commands from usb keyboard to  dump memory because USB port on board are
3.0 and USB 3.0 is not supported in Grub. Any other thing I could try?

@Andrei
What is the expected address supposed to be printed for successful
identification of CBFS.

I am building coreboot image myself and stitching with other intel firmware
as documented by Intel.

On Fri, Mar 17, 2017 at 12:45 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> On Thu, Mar 16, 2017, 22:30 Gailu Singh <gailu96@gmail.com> wrote:
>
>> Please find coreboot image attached. Zipped it to reduce size
>>
> This image is actually fine and is read correctly by fstest. Apparently
> for some reason reading image at the end of 4GiB doesn't work. Can you try
> dumping last 8M before 4G mark from /dev/mem ?
>
>>
>> On Fri, Mar 17, 2017 at 1:19 AM, Vladimir 'phcoder' Serbinenko <
>> phcoder@gmail.com> wrote:
>>
>>
>>
>> On Thu, Mar 16, 2017, 12:43 Gailu Singh <gailu96@gmail.com> wrote:
>>
>> >>Try insmod cbfs
>>
>>
>> Trieed, it does not help. BTW cbfs is already included in my grub elf
>> image so I don't think I need to do insmod.
>>
>> ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o
>> default_payload.elf --modules='ls ahci pata ehci uhci ohci usb_keyboard
>> usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
>> --install-modules='linux search configfile normal cbtime cbls memrw iorw
>> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain
>> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu affs
>> afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs
>> minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc
>> procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs
>> password_pbkdf2 ' --fonts= --themes= --locales= -d grub-core/
>> /boot/grub/grub.cfg=./coreboot.cfg
>>
>> This must be something else. AFAIK memdisk itself resides in CBFS,
>> Strangely ls comman shows memdisk but not cbfsdisk
>>
>> Please share your coreboot image.
>>
>>
>>
>> On Fri, Mar 17, 2017 at 12:52 AM, Vladimir 'phcoder' Serbinenko <
>> phcoder@gmail.com> wrote:
>>
>>
>>
>> On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:
>>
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
>> Try insmod cbfs
>>
>>
>> Thanks.
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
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

--f403045dd7f8f4bd37054aed183f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">@Vladimir=C2=A0<div>I do not have serial console (board ha=
s memory mapped uart not support in grub) to capture memory details. Also o=
n graphics console I can not give commands from usb keyboard to =C2=A0dump =
memory because USB port on board are 3.0 and USB 3.0 is not supported in Gr=
ub. Any other thing I could try?<div><br></div><div>@<span style=3D"color:r=
gb(80,0,80);font-size:12.8px">Andrei</span><span style=3D"color:rgb(80,0,80=
);font-size:12.8px">=C2=A0</span></div><div>What is the expected address su=
pposed to be printed for successful identification of CBFS.</div><div><br><=
/div><div>I am building coreboot image myself and stitching with other inte=
l firmware as documented by Intel.=C2=A0</div></div></div><div class=3D"gma=
il_extra"><br><div class=3D"gmail_quote">On Fri, Mar 17, 2017 at 12:45 PM, =
Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mail=
to:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt;</span> wr=
ote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex"><span class=3D""><br><br><div class=
=3D"gmail_quote"><div dir=3D"ltr">On Thu, Mar 16, 2017, 22:30 Gailu Singh &=
lt;<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com=
</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr" cl=
ass=3D"m_6623878439469016998gmail_msg">Please find coreboot image attached.=
 Zipped it to reduce size</div></blockquote></div></span><div>This image is=
 actually fine and is read correctly by fstest. Apparently for some reason =
reading image at the end of 4GiB doesn&#39;t work. Can you try dumping last=
 8M before 4G mark from /dev/mem ?</div><div class=3D"HOEnZb"><div class=3D=
"h5"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div class=
=3D"gmail_extra m_6623878439469016998gmail_msg"><br class=3D"m_662387843946=
9016998gmail_msg"><div class=3D"gmail_quote m_6623878439469016998gmail_msg"=
>On Fri, Mar 17, 2017 at 1:19 AM, Vladimir &#39;phcoder&#39; Serbinenko <sp=
an dir=3D"ltr" class=3D"m_6623878439469016998gmail_msg">&lt;<a href=3D"mail=
to:phcoder@gmail.com" class=3D"m_6623878439469016998gmail_msg" target=3D"_b=
lank">phcoder@gmail.com</a>&gt;</span> wrote:<br class=3D"m_662387843946901=
6998gmail_msg"><blockquote class=3D"gmail_quote m_6623878439469016998gmail_=
msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
"><span class=3D"m_6623878439469016998gmail_msg"><br class=3D"m_66238784394=
69016998gmail_msg"><br class=3D"m_6623878439469016998gmail_msg"><div class=
=3D"gmail_quote m_6623878439469016998gmail_msg"><div dir=3D"ltr" class=3D"m=
_6623878439469016998gmail_msg">On Thu, Mar 16, 2017, 12:43 Gailu Singh &lt;=
<a href=3D"mailto:gailu96@gmail.com" class=3D"m_6623878439469016998gmail_ms=
g" target=3D"_blank">gailu96@gmail.com</a>&gt; wrote:<br class=3D"m_6623878=
439469016998gmail_msg"></div><blockquote class=3D"gmail_quote m_66238784394=
69016998gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex"><div dir=3D"ltr" class=3D"m_6623878439469016998m_3777496640=
948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg">&g=
t;&gt;<span style=3D"font-size:12.8px" class=3D"m_6623878439469016998m_3777=
496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_m=
sg">Try insmod cbfs</span><div class=3D"gmail_quote m_6623878439469016998m_=
3777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gma=
il_msg" style=3D"font-size:12.8px"><blockquote class=3D"gmail_quote m_66238=
78439469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_662387=
8439469016998gmail_msg" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px s=
olid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr" class=3D"m_6623878=
439469016998m_3777496640948304016m_-3356788682026195989m_-56949966086469967=
7gmail-m_6125624948595361917gmail_msg m_6623878439469016998m_37774966409483=
04016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg"></div>=
</blockquote></div><div class=3D"m_6623878439469016998m_3777496640948304016=
m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg"><span style=
=3D"font-size:12.8px" class=3D"m_6623878439469016998m_3777496640948304016m_=
-3356788682026195989gmail_msg m_6623878439469016998gmail_msg"><br class=3D"=
m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail_msg m=
_6623878439469016998gmail_msg"></span></div><div class=3D"m_662387843946901=
6998m_3777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016=
998gmail_msg"><span style=3D"font-size:12.8px" class=3D"m_66238784394690169=
98m_3777496640948304016m_-3356788682026195989gmail_msg m_662387843946901699=
8gmail_msg">Trieed, it does not help. BTW cbfs is already included in my gr=
ub elf image so I don&#39;t think I need to do insmod.</span></div><div cla=
ss=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail=
_msg m_6623878439469016998gmail_msg"><span style=3D"font-size:12.8px" class=
=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail_m=
sg m_6623878439469016998gmail_msg"><br class=3D"m_6623878439469016998m_3777=
496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_m=
sg"></span></div><div class=3D"m_6623878439469016998m_3777496640948304016m_=
-3356788682026195989gmail_msg m_6623878439469016998gmail_msg"><div class=3D=
"m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail_msg =
m_6623878439469016998gmail_msg"><span style=3D"font-size:12.8px" class=3D"m=
_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_=
6623878439469016998gmail_msg">./grub-mkstandalone --grub-mkimage=3D./grub-m=
kimage -O i386-coreboot -o default_payload.elf --modules=3D&#39;ls ahci pat=
a ehci uhci ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gp=
t usbserial_usbdebug cbfs&#39; --install-modules=3D&#39;linux search config=
file normal cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hexdump=
 pcidump regexp setpci lsacpi chain test serial multiboot cbmemc linux16 gz=
io echo help syslinuxcfg xnu affs afs bfs btrfs cbfs cpio cpio_be exfat ext=
2 fat hfs hfsplus iso9660 jfs minix minix2 minix2_be minix3 minix3_be minix=
_be newc nilfs2 ntfs odc procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs=
1_be ufs2 xfs zfs password_pbkdf2 &#39; --fonts=3D --themes=3D --locales=3D=
 -d grub-core/ /boot/grub/grub.cfg=3D./<wbr>coreboot.cfg</span></div><div c=
lass=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026195989gma=
il_msg m_6623878439469016998gmail_msg"><span style=3D"font-size:12.8px" cla=
ss=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail=
_msg m_6623878439469016998gmail_msg"><br class=3D"m_6623878439469016998m_37=
77496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail=
_msg"></span></div><div class=3D"m_6623878439469016998m_3777496640948304016=
m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg"><span style=
=3D"font-size:12.8px" class=3D"m_6623878439469016998m_3777496640948304016m_=
-3356788682026195989gmail_msg m_6623878439469016998gmail_msg">This must be =
something else. AFAIK memdisk itself resides in CBFS, Strangely ls comman s=
hows memdisk but not cbfsdisk</span></div></div></div></blockquote></div></=
span><div class=3D"m_6623878439469016998gmail_msg">Please share your corebo=
ot image.</div><div class=3D"m_6623878439469016998m_3777496640948304016HOEn=
Zb m_6623878439469016998gmail_msg"><div class=3D"m_6623878439469016998m_377=
7496640948304016h5 m_6623878439469016998gmail_msg"><div class=3D"gmail_quot=
e m_6623878439469016998gmail_msg"><blockquote class=3D"gmail_quote m_662387=
8439469016998gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex"><div dir=3D"ltr" class=3D"m_6623878439469016998m_37774=
96640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_ms=
g"><div class=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026=
195989gmail_msg m_6623878439469016998gmail_msg"><div style=3D"font-size:12.=
8px" class=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026195=
989gmail_msg m_6623878439469016998gmail_msg"><br class=3D"m_662387843946901=
6998m_3777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016=
998gmail_msg"></div></div></div><div class=3D"gmail_extra m_662387843946901=
6998m_3777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016=
998gmail_msg"><br class=3D"m_6623878439469016998m_3777496640948304016m_-335=
6788682026195989gmail_msg m_6623878439469016998gmail_msg"><div class=3D"gma=
il_quote m_6623878439469016998m_3777496640948304016m_-3356788682026195989gm=
ail_msg m_6623878439469016998gmail_msg">On Fri, Mar 17, 2017 at 12:52 AM, V=
ladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr" class=3D"m_662387843=
9469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_6623878439=
469016998gmail_msg">&lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"m_662=
3878439469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_6623=
878439469016998gmail_msg" target=3D"_blank">phcoder@gmail.com</a>&gt;</span=
> wrote:<br class=3D"m_6623878439469016998m_3777496640948304016m_-335678868=
2026195989gmail_msg m_6623878439469016998gmail_msg"><blockquote class=3D"gm=
ail_quote m_6623878439469016998m_3777496640948304016m_-3356788682026195989g=
mail_msg m_6623878439469016998gmail_msg" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex"><span class=3D"m_6623878439469016998m=
_3777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gm=
ail_msg"><br class=3D"m_6623878439469016998m_3777496640948304016m_-33567886=
82026195989gmail_msg m_6623878439469016998gmail_msg"><br class=3D"m_6623878=
439469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_66238784=
39469016998gmail_msg"><div class=3D"gmail_quote m_6623878439469016998m_3777=
496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_m=
sg"><div dir=3D"ltr" class=3D"m_6623878439469016998m_3777496640948304016m_-=
3356788682026195989gmail_msg m_6623878439469016998gmail_msg">On Thu, Mar 16=
, 2017, 12:18 Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com" class=3D=
"m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail_msg =
m_6623878439469016998gmail_msg" target=3D"_blank">gailu96@gmail.com</a>&gt;=
 wrote:<br class=3D"m_6623878439469016998m_3777496640948304016m_-3356788682=
026195989gmail_msg m_6623878439469016998gmail_msg"></div><blockquote class=
=3D"gmail_quote m_6623878439469016998m_3777496640948304016m_-33567886820261=
95989gmail_msg m_6623878439469016998gmail_msg" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr" class=3D"m_662=
3878439469016998m_3777496640948304016m_-3356788682026195989m_-5694996608646=
99677m_6125624948595361917gmail_msg m_6623878439469016998m_3777496640948304=
016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg">Hi Exper=
ts,<div class=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026=
195989m_-569499660864699677m_6125624948595361917gmail_msg m_662387843946901=
6998m_3777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016=
998gmail_msg"><br class=3D"m_6623878439469016998m_3777496640948304016m_-335=
6788682026195989m_-569499660864699677m_6125624948595361917gmail_msg m_66238=
78439469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_662387=
8439469016998gmail_msg"></div><div class=3D"m_6623878439469016998m_37774966=
40948304016m_-3356788682026195989m_-569499660864699677m_6125624948595361917=
gmail_msg m_6623878439469016998m_3777496640948304016m_-3356788682026195989g=
mail_msg m_6623878439469016998gmail_msg">I am using grub2 with coreboot and=
 configured with=C2=A0<span style=3D"background-color:rgb(249,249,249);colo=
r:black;font-family:monospace,courier;font-size:14px;white-space:pre-wrap" =
class=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026195989m_=
-569499660864699677m_6125624948595361917gmail_msg m_6623878439469016998m_37=
77496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail=
_msg">--with-platform=3Dcoreboot. </span></div><div class=3D"m_662387843946=
9016998m_3777496640948304016m_-3356788682026195989m_-569499660864699677m_61=
25624948595361917gmail_msg m_6623878439469016998m_3777496640948304016m_-335=
6788682026195989gmail_msg m_6623878439469016998gmail_msg"><br class=3D"m_66=
23878439469016998m_3777496640948304016m_-3356788682026195989m_-569499660864=
699677m_6125624948595361917gmail_msg m_6623878439469016998m_377749664094830=
4016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg"></div><=
div class=3D"m_6623878439469016998m_3777496640948304016m_-33567886820261959=
89m_-569499660864699677m_6125624948595361917gmail_msg m_6623878439469016998=
m_3777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998g=
mail_msg">I am able to load grub2 from coreboot. However when I run ls comm=
and, I do not see cbfsdisk. ls only shows</div><div class=3D"m_662387843946=
9016998m_3777496640948304016m_-3356788682026195989m_-569499660864699677m_61=
25624948595361917gmail_msg m_6623878439469016998m_3777496640948304016m_-335=
6788682026195989gmail_msg m_6623878439469016998gmail_msg"><br class=3D"m_66=
23878439469016998m_3777496640948304016m_-3356788682026195989m_-569499660864=
699677m_6125624948595361917gmail_msg m_6623878439469016998m_377749664094830=
4016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg"></div><=
div class=3D"m_6623878439469016998m_3777496640948304016m_-33567886820261959=
89m_-569499660864699677m_6125624948595361917gmail_msg m_6623878439469016998=
m_3777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998g=
mail_msg">(memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)</div><div class=
=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026195989m_-5694=
99660864699677m_6125624948595361917gmail_msg m_6623878439469016998m_3777496=
640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg"=
><br class=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026195=
989m_-569499660864699677m_6125624948595361917gmail_msg m_662387843946901699=
8m_3777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998=
gmail_msg"></div><div class=3D"m_6623878439469016998m_3777496640948304016m_=
-3356788682026195989m_-569499660864699677m_6125624948595361917gmail_msg m_6=
623878439469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_66=
23878439469016998gmail_msg">I have added file in the cbfs as follows and ne=
ed to access it but when I try (cbfsdisk)/myfile I get error disk &#39;cbfs=
disk&#39; not found. =C2=A0</div><div class=3D"m_6623878439469016998m_37774=
96640948304016m_-3356788682026195989m_-569499660864699677m_6125624948595361=
917gmail_msg m_6623878439469016998m_3777496640948304016m_-33567886820261959=
89gmail_msg m_6623878439469016998gmail_msg"><br class=3D"m_6623878439469016=
998m_3777496640948304016m_-3356788682026195989m_-569499660864699677m_612562=
4948595361917gmail_msg m_6623878439469016998m_3777496640948304016m_-3356788=
682026195989gmail_msg m_6623878439469016998gmail_msg"></div><div class=3D"m=
_6623878439469016998m_3777496640948304016m_-3356788682026195989m_-569499660=
864699677m_6125624948595361917gmail_msg m_6623878439469016998m_377749664094=
8304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg"><div=
 class=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026195989m=
_-569499660864699677m_6125624948595361917gmail_msg m_6623878439469016998m_3=
777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmai=
l_msg">build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n myf=
ile -t raw</div></div><div class=3D"m_6623878439469016998m_3777496640948304=
016m_-3356788682026195989m_-569499660864699677m_6125624948595361917gmail_ms=
g m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail_msg=
 m_6623878439469016998gmail_msg"><br class=3D"m_6623878439469016998m_377749=
6640948304016m_-3356788682026195989m_-569499660864699677m_61256249485953619=
17gmail_msg m_6623878439469016998m_3777496640948304016m_-335678868202619598=
9gmail_msg m_6623878439469016998gmail_msg"></div><div class=3D"m_6623878439=
469016998m_3777496640948304016m_-3356788682026195989m_-569499660864699677m_=
6125624948595361917gmail_msg m_6623878439469016998m_3777496640948304016m_-3=
356788682026195989gmail_msg m_6623878439469016998gmail_msg">Any idea how to=
 access myfile on cbfsdisk?</div></div></blockquote></div></span><div class=
=3D"m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail_m=
sg m_6623878439469016998gmail_msg">Try insmod cbfs</div><div class=3D"gmail=
_quote m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmai=
l_msg m_6623878439469016998gmail_msg"><blockquote class=3D"gmail_quote m_66=
23878439469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_662=
3878439469016998gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex"><div dir=3D"ltr" class=3D"m_6623878439469016998m_37=
77496640948304016m_-3356788682026195989m_-569499660864699677m_6125624948595=
361917gmail_msg m_6623878439469016998m_3777496640948304016m_-33567886820261=
95989gmail_msg m_6623878439469016998gmail_msg"><div class=3D"m_662387843946=
9016998m_3777496640948304016m_-3356788682026195989m_-569499660864699677m_61=
25624948595361917gmail_msg m_6623878439469016998m_3777496640948304016m_-335=
6788682026195989gmail_msg m_6623878439469016998gmail_msg"><br class=3D"m_66=
23878439469016998m_3777496640948304016m_-3356788682026195989m_-569499660864=
699677m_6125624948595361917gmail_msg m_6623878439469016998m_377749664094830=
4016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg"></div><=
div class=3D"m_6623878439469016998m_3777496640948304016m_-33567886820261959=
89m_-569499660864699677m_6125624948595361917gmail_msg m_6623878439469016998=
m_3777496640948304016m_-3356788682026195989gmail_msg m_6623878439469016998g=
mail_msg">Thanks.</div></div>
______________________________<wbr>_________________<br class=3D"m_66238784=
39469016998m_3777496640948304016m_-3356788682026195989m_-569499660864699677=
m_6125624948595361917gmail_msg m_6623878439469016998m_3777496640948304016m_=
-3356788682026195989gmail_msg m_6623878439469016998gmail_msg">
Grub-devel mailing list<br class=3D"m_6623878439469016998m_3777496640948304=
016m_-3356788682026195989m_-569499660864699677m_6125624948595361917gmail_ms=
g m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail_msg=
 m_6623878439469016998gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_6623878439469016998m_37774=
96640948304016m_-3356788682026195989m_-569499660864699677m_6125624948595361=
917gmail_msg m_6623878439469016998m_3777496640948304016m_-33567886820261959=
89gmail_msg m_6623878439469016998gmail_msg" target=3D"_blank">Grub-devel@gn=
u.org</a><br class=3D"m_6623878439469016998m_3777496640948304016m_-33567886=
82026195989m_-569499660864699677m_6125624948595361917gmail_msg m_6623878439=
469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_66238784394=
69016998gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_6623878439469016998m_3777496640948304016m_-335678868202619=
5989m_-569499660864699677m_6125624948595361917gmail_msg m_66238784394690169=
98m_3777496640948304016m_-3356788682026195989gmail_msg m_662387843946901699=
8gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/g=
rub-devel</a><br class=3D"m_6623878439469016998m_3777496640948304016m_-3356=
788682026195989m_-569499660864699677m_6125624948595361917gmail_msg m_662387=
8439469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_6623878=
439469016998gmail_msg">
</blockquote></div>
<br class=3D"m_6623878439469016998m_3777496640948304016m_-33567886820261959=
89gmail_msg m_6623878439469016998gmail_msg">______________________________<=
wbr>_________________<br class=3D"m_6623878439469016998m_377749664094830401=
6m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg">
Grub-devel mailing list<br class=3D"m_6623878439469016998m_3777496640948304=
016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_6623878439469016998m_37774=
96640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_ms=
g" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_66238784394690169=
98m_3777496640948304016m_-3356788682026195989gmail_msg m_662387843946901699=
8gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_6623878439469016998m_3777496640948304016m_-335678868202619=
5989gmail_msg m_6623878439469016998gmail_msg" target=3D"_blank">https://lis=
ts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_6623878439469=
016998m_3777496640948304016m_-3356788682026195989gmail_msg m_66238784394690=
16998gmail_msg">
<br class=3D"m_6623878439469016998m_3777496640948304016m_-33567886820261959=
89gmail_msg m_6623878439469016998gmail_msg"></blockquote></div><br class=3D=
"m_6623878439469016998m_3777496640948304016m_-3356788682026195989gmail_msg =
m_6623878439469016998gmail_msg"></div>
______________________________<wbr>_________________<br class=3D"m_66238784=
39469016998m_3777496640948304016m_-3356788682026195989gmail_msg m_662387843=
9469016998gmail_msg">
Grub-devel mailing list<br class=3D"m_6623878439469016998m_3777496640948304=
016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_6623878439469016998m_37774=
96640948304016m_-3356788682026195989gmail_msg m_6623878439469016998gmail_ms=
g" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_66238784394690169=
98m_3777496640948304016m_-3356788682026195989gmail_msg m_662387843946901699=
8gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_6623878439469016998m_3777496640948304016m_-335678868202619=
5989gmail_msg m_6623878439469016998gmail_msg" target=3D"_blank">https://lis=
ts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_6623878439469=
016998m_3777496640948304016m_-3356788682026195989gmail_msg m_66238784394690=
16998gmail_msg">
</blockquote></div>
</div></div><br class=3D"m_6623878439469016998gmail_msg">__________________=
____________<wbr>_________________<br class=3D"m_6623878439469016998gmail_m=
sg">
Grub-devel mailing list<br class=3D"m_6623878439469016998gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_6623878439469016998gmail_m=
sg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_6623878439469016=
998gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_6623878439469016998gmail_msg" target=3D"_blank">https://li=
sts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_662387843946=
9016998gmail_msg">
<br class=3D"m_6623878439469016998gmail_msg"></blockquote></div><br class=
=3D"m_6623878439469016998gmail_msg"></div>
______________________________<wbr>_________________<br class=3D"m_66238784=
39469016998gmail_msg">
Grub-devel mailing list<br class=3D"m_6623878439469016998gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_6623878439469016998gmail_m=
sg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_6623878439469016=
998gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_6623878439469016998gmail_msg" target=3D"_blank">https://li=
sts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_662387843946=
9016998gmail_msg">
</blockquote></div>
</div></div><br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div>

--f403045dd7f8f4bd37054aed183f--

