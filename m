Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1crSs4-0007id-Ug
	for mharc-grub-devel@gnu.org; Fri, 24 Mar 2017 13:19:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58820)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1crSs1-0007gb-Co
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:19:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1crSrz-0001vS-B9
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:19:25 -0400
Received: from mail-yw0-x232.google.com ([2607:f8b0:4002:c05::232]:33955)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1crSrz-0001vB-0n
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:19:23 -0400
Received: by mail-yw0-x232.google.com with SMTP id p77so6405523ywg.1
	for <grub-devel@gnu.org>; Fri, 24 Mar 2017 10:19:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=dj0lgoUkdmgegtrMEg6NVxHPzeJgsrsqoUSkAp0BaDc=;
	b=Kdv2TOiQtB72zXvzdzJOuKEbZbceXlx8yHeG2jK5AX3zPP037+8PtyRvcYzFlq5ReP
	7RhxJjpK3uDNwgXms0JLyHKyZHA4EjxxkMQLNf0KAvg0poiZP0CTj7HoJiQ6djyeOS0c
	hp5y8vnih2v7Tr50uQbouMmjrchaHrRjM/Byyqwtdecr0YMiNhAg+WwIeFGMo8icl4FI
	JoeCEIndrQh/YD56vumQaZoD7AH+l+Wwu+V4kcOGfKIAu5RWD6Tp1e6MW2JrV/a9Pmie
	jn/4NlZXc/7AudS+hGRa1UXjGUi33O1Q22r24d7lANBt4J3OKj7CBjROXcCU9Gvwe8Un
	/K6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=dj0lgoUkdmgegtrMEg6NVxHPzeJgsrsqoUSkAp0BaDc=;
	b=kXipkSFGEfejO7pWhuHHokNSUI2iRm6ldT/Ls8U/PBGF75hkxRpUMO/WDfBo/qi0/Y
	JnXWWF/IS1X7w6ub5894hKKYIeBhph0l0Mc+W9twAdg5kn7sOY1+OOH5e48l3v+rndb/
	fudwHIQa743okHS3P3Q6kyE0zT6kyQLOof5fGpGtvMQMHhuIRc4b4Em3B8hNXRW2fNdr
	hUMqpYmGjALa1eOqa/vd1KeKCm4l2fKufinguXxRCHSdVcx6CYzT6QF4FTzl6yyWDzKG
	OyuH22TPl6PtfysBNgCJVmcsb9kl9kcoPZ9ZUuCAvmsdSqJteeRMCcEnrfBCMti34Iv4
	rQgA==
X-Gm-Message-State: AFeK/H38o6phFoHRxe+lXUf4Ue9fApmVmXsJFTNe05vYGKEEqD0vXK9rO9IPcu4Guh1f68xveZrpQcP2yDPglQ==
X-Received: by 10.129.50.207 with SMTP id y198mr7502695ywy.109.1490375961844; 
	Fri, 24 Mar 2017 10:19:21 -0700 (PDT)
MIME-Version: 1.0
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<CAEaD8JMus+jtMZmpc1zwjt-EeTOfQpdkyFXwR4bM0_YWRzk6nA@mail.gmail.com>
	<CAOifn+0nZHmqv1J03kw_SV6iBuYEj=vKMuwW8WbT6x1XADPnFA@mail.gmail.com>
	<CAEaD8JNh9KX53NsWixVYbQD-2DXbmEB6dnjBf34585NpF_nSGg@mail.gmail.com>
	<CAOifn+3VAAcYjRK-H7MrEMaG7Vnuas=JzR7CCaCYTBZpN9usYA@mail.gmail.com>
	<CAA91j0UpL5386K=PxxLvL5n9QLfjKLtdTa1YiiaT0-QSHxdRhQ@mail.gmail.com>
	<CAOifn+1Gty=StO881XV+aFXTuzWTr=NXo+AqVJpCsj5bafPyjg@mail.gmail.com>
	<CAOifn+3QQ_ZXsSbfS9XB3Y8GBqTX-dzpHHjvkWjmu2jj0e3ZFQ@mail.gmail.com>
In-Reply-To: <CAOifn+3QQ_ZXsSbfS9XB3Y8GBqTX-dzpHHjvkWjmu2jj0e3ZFQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 24 Mar 2017 17:19:11 +0000
Message-ID: <CAEaD8JO3_nhinE4cfLYM8vJRSZ141t9syTFKkQn7ZCYtPfLcLg@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1140932ec9a29a054b7d3158
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::232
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
X-List-Received-Date: Fri, 24 Mar 2017 17:19:27 -0000

--001a1140932ec9a29a054b7d3158
Content-Type: text/plain; charset=UTF-8

On Fri, Mar 24, 2017, 10:17 Gailu Singh <gailu96@gmail.com> wrote:

> It was indeed the ROM mapping issue. solved now. Thank you so much Andrei.
>
Could you please reference the solution for future users with the same
problem?

>
> On Fri, Mar 17, 2017 at 7:29 PM, Gailu Singh <gailu96@gmail.com> wrote:
>
> >>Any chance ROM is mapped somewhere else in your case?
> I need to check, this may be a case.
>
> On Fri, Mar 17, 2017 at 7:16 PM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
>
> On Fri, Mar 17, 2017 at 4:24 PM, Gailu Singh <gailu96@gmail.com> wrote:
> > @Vladimir
> > I do not have serial console (board has memory mapped uart not support in
> > grub) to capture memory details. Also on graphics console I can not give
> > commands from usb keyboard to  dump memory because USB port on board are
> 3.0
> > and USB 3.0 is not supported in Grub. Any other thing I could try?
> >
> > @Andrei
> > What is the expected address supposed to be printed for successful
> > identification of CBFS.
> >
>
> GRUB reads 4 bytes at offset 0xffffffc0. All ones likely means that
> this address simply is not valid.
>
> According to
> https://github.com/mrnuke/coreboot/blob/master/documentation/cbfs.txt,
> "A pointer to the location of the header will be located at offset -4
> from the end of the ROM. This translates to address 0xFFFFFFFC on a
> normal x86 system." Any chance ROM is mapped somewhere else in your
> case?
>
> > I am building coreboot image myself and stitching with other intel
> firmware
> > as documented by Intel.
> >
> > On Fri, Mar 17, 2017 at 12:45 PM, Vladimir 'phcoder' Serbinenko
> > <phcoder@gmail.com> wrote:
> >>
> >>
> >>
> >> On Thu, Mar 16, 2017, 22:30 Gailu Singh <gailu96@gmail.com> wrote:
> >>>
> >>> Please find coreboot image attached. Zipped it to reduce size
> >>
> >> This image is actually fine and is read correctly by fstest. Apparently
> >> for some reason reading image at the end of 4GiB doesn't work. Can you
> try
> >> dumping last 8M before 4G mark from /dev/mem ?
> >>>
> >>>
> >>> On Fri, Mar 17, 2017 at 1:19 AM, Vladimir 'phcoder' Serbinenko
> >>> <phcoder@gmail.com> wrote:
> >>>>
> >>>>
> >>>>
> >>>> On Thu, Mar 16, 2017, 12:43 Gailu Singh <gailu96@gmail.com> wrote:
> >>>>>
> >>>>> >>Try insmod cbfs
> >>>>>
> >>>>>
> >>>>> Trieed, it does not help. BTW cbfs is already included in my grub elf
> >>>>> image so I don't think I need to do insmod.
> >>>>>
> >>>>> ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o
> >>>>> default_payload.elf --modules='ls ahci pata ehci uhci ohci
> usb_keyboard
> >>>>> usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug
> cbfs'
> >>>>> --install-modules='linux search configfile normal cbtime cbls memrw
> iorw
> >>>>> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci
> lsacpi chain
> >>>>> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu
> affs afs
> >>>>> bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs
> minix
> >>>>> minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc
> procfs
> >>>>> reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs
> password_pbkdf2
> >>>>> ' --fonts= --themes= --locales= -d grub-core/
> >>>>> /boot/grub/grub.cfg=./coreboot.cfg
> >>>>>
> >>>>> This must be something else. AFAIK memdisk itself resides in CBFS,
> >>>>> Strangely ls comman shows memdisk but not cbfsdisk
> >>>>
> >>>> Please share your coreboot image.
> >>>>>
> >>>>>
> >>>>>
> >>>>> On Fri, Mar 17, 2017 at 12:52 AM, Vladimir 'phcoder' Serbinenko
> >>>>> <phcoder@gmail.com> wrote:
> >>>>>>
> >>>>>>
> >>>>>>
> >>>>>> On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:
> >>>>>>>
> >>>>>>> Hi Experts,
> >>>>>>>
> >>>>>>> I am using grub2 with coreboot and configured with
> >>>>>>> --with-platform=coreboot.
> >>>>>>>
> >>>>>>> I am able to load grub2 from coreboot. However when I run ls
> command,
> >>>>>>> I do not see cbfsdisk. ls only shows
> >>>>>>>
> >>>>>>> (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)
> >>>>>>>
> >>>>>>> I have added file in the cbfs as follows and need to access it but
> >>>>>>> when I try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not found.
> >>>>>>>
> >>>>>>> build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n
> >>>>>>> myfile -t raw
> >>>>>>>
> >>>>>>> Any idea how to access myfile on cbfsdisk?
> >>>>>>
> >>>>>> Try insmod cbfs
> >>>>>>>
> >>>>>>>
> >>>>>>> Thanks.
> >>>>>>> _______________________________________________
> >>>>>>> Grub-devel mailing list
> >>>>>>> Grub-devel@gnu.org
> >>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>>>
> >>>>>>
> >>>>>> _______________________________________________
> >>>>>> Grub-devel mailing list
> >>>>>> Grub-devel@gnu.org
> >>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>>>
> >>>>>
> >>>>> _______________________________________________
> >>>>> Grub-devel mailing list
> >>>>> Grub-devel@gnu.org
> >>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>
> >>>>
> >>>> _______________________________________________
> >>>> Grub-devel mailing list
> >>>> Grub-devel@gnu.org
> >>>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>
> >>>
> >>> _______________________________________________
> >>> Grub-devel mailing list
> >>> Grub-devel@gnu.org
> >>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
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
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1140932ec9a29a054b7d3158
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Fri, Mar 24, 2017, 1=
0:17 Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com">gailu96@gmail.com=
</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr" cl=
ass=3D"gmail_msg">It was indeed the ROM mapping issue. solved now. Thank yo=
u so much Andrei.</div></blockquote></div><div>Could you please reference t=
he solution for future users with the same problem?</div><div class=3D"gmai=
l_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex"><div class=3D"gmail_extra gmail_msg=
"><br class=3D"gmail_msg"><div class=3D"gmail_quote gmail_msg">On Fri, Mar =
17, 2017 at 7:29 PM, Gailu Singh <span dir=3D"ltr" class=3D"gmail_msg">&lt;=
<a href=3D"mailto:gailu96@gmail.com" class=3D"gmail_msg" target=3D"_blank">=
gailu96@gmail.com</a>&gt;</span> wrote:<br class=3D"gmail_msg"><blockquote =
class=3D"gmail_quote gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex"><div dir=3D"ltr" class=3D"gmail_msg"><span cla=
ss=3D"gmail_msg">&gt;&gt;<span style=3D"font-size:12.8px" class=3D"gmail_ms=
g">Any chance ROM is mapped somewhere else in your=C2=A0</span><span style=
=3D"font-size:12.8px" class=3D"gmail_msg">case?</span></span><div class=3D"=
m_-64313558578203159m_-935805836520303412gmail-yj6qo m_-64313558578203159m_=
-935805836520303412gmail-ajU gmail_msg" style=3D"font-size:12.8px"><div id=
=3D"m_-64313558578203159m_-935805836520303412gmail-:o6" class=3D"m_-6431355=
8578203159m_-935805836520303412gmail-ajR gmail_msg"><img class=3D"m_-643135=
58578203159m_-935805836520303412gmail-ajT gmail_msg" src=3D"https://ssl.gst=
atic.com/ui/v1/icons/mail/images/cleardot.gif" style=3D"opacity:0.3"></div>=
<div id=3D"m_-64313558578203159m_-935805836520303412gmail-:o6" class=3D"m_-=
64313558578203159m_-935805836520303412gmail-ajR gmail_msg">I need to check,=
 this may be a case.</div></div></div><div class=3D"m_-64313558578203159HOE=
nZb gmail_msg"><div class=3D"m_-64313558578203159h5 gmail_msg"><div class=
=3D"gmail_extra gmail_msg"><br class=3D"gmail_msg"><div class=3D"gmail_quot=
e gmail_msg">On Fri, Mar 17, 2017 at 7:16 PM, Andrei Borzenkov <span dir=3D=
"ltr" class=3D"gmail_msg">&lt;<a href=3D"mailto:arvidjaar@gmail.com" class=
=3D"gmail_msg" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<=
br class=3D"gmail_msg"><blockquote class=3D"gmail_quote gmail_msg" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=
=3D"gmail_msg">On Fri, Mar 17, 2017 at 4:24 PM, Gailu Singh &lt;<a href=3D"=
mailto:gailu96@gmail.com" class=3D"gmail_msg" target=3D"_blank">gailu96@gma=
il.com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt; @Vladimir<br class=3D"gmail_msg">
&gt; I do not have serial console (board has memory mapped uart not support=
 in<br class=3D"gmail_msg">
&gt; grub) to capture memory details. Also on graphics console I can not gi=
ve<br class=3D"gmail_msg">
&gt; commands from usb keyboard to=C2=A0 dump memory because USB port on bo=
ard are 3.0<br class=3D"gmail_msg">
&gt; and USB 3.0 is not supported in Grub. Any other thing I could try?<br =
class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; @Andrei<br class=3D"gmail_msg">
&gt; What is the expected address supposed to be printed for successful<br =
class=3D"gmail_msg">
&gt; identification of CBFS.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
</span>GRUB reads 4 bytes at offset 0xffffffc0. All ones likely means that<=
br class=3D"gmail_msg">
this address simply is not valid.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
According to <a href=3D"https://github.com/mrnuke/coreboot/blob/master/docu=
mentation/cbfs.txt" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank=
">https://github.com/mrnuke/coreboot/blob/master/documentation/cbfs.txt</a>=
,<br class=3D"gmail_msg">
&quot;A pointer to the location of the header will be located at offset -4<=
br class=3D"gmail_msg">
from the end of the ROM. This translates to address 0xFFFFFFFC on a<br clas=
s=3D"gmail_msg">
normal x86 system.&quot; Any chance ROM is mapped somewhere else in your<br=
 class=3D"gmail_msg">
case?<br class=3D"gmail_msg">
<div class=3D"m_-64313558578203159m_-935805836520303412HOEnZb gmail_msg"><d=
iv class=3D"m_-64313558578203159m_-935805836520303412h5 gmail_msg"><br clas=
s=3D"gmail_msg">
&gt; I am building coreboot image myself and stitching with other intel fir=
mware<br class=3D"gmail_msg">
&gt; as documented by Intel.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; On Fri, Mar 17, 2017 at 12:45 PM, Vladimir &#39;phcoder&#39; Serbinenk=
o<br class=3D"gmail_msg">
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"gmail_msg" target=3D=
"_blank">phcoder@gmail.com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; On Thu, Mar 16, 2017, 22:30 Gailu Singh &lt;<a href=3D"mailto:gail=
u96@gmail.com" class=3D"gmail_msg" target=3D"_blank">gailu96@gmail.com</a>&=
gt; wrote:<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; Please find coreboot image attached. Zipped it to reduce size<=
br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; This image is actually fine and is read correctly by fstest. Appar=
ently<br class=3D"gmail_msg">
&gt;&gt; for some reason reading image at the end of 4GiB doesn&#39;t work.=
 Can you try<br class=3D"gmail_msg">
&gt;&gt; dumping last 8M before 4G mark from /dev/mem ?<br class=3D"gmail_m=
sg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; On Fri, Mar 17, 2017 at 1:19 AM, Vladimir &#39;phcoder&#39; Se=
rbinenko<br class=3D"gmail_msg">
&gt;&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"gmail_msg" t=
arget=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; On Thu, Mar 16, 2017, 12:43 Gailu Singh &lt;<a href=3D"mai=
lto:gailu96@gmail.com" class=3D"gmail_msg" target=3D"_blank">gailu96@gmail.=
com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; &gt;&gt;Try insmod cbfs<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; Trieed, it does not help. BTW cbfs is already included=
 in my grub elf<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; image so I don&#39;t think I need to do insmod.<br cla=
ss=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O=
 i386-coreboot -o<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; default_payload.elf --modules=3D&#39;ls ahci pata ehci=
 uhci ohci usb_keyboard<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; usbms part_msdos ext2 fat at_keyboard part_gpt usbseri=
al_usbdebug cbfs&#39;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; --install-modules=3D&#39;linux search configfile norma=
l cbtime cbls memrw iorw<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; minicmd lsmmap lspci halt reboot hexdump pcidump regex=
p setpci lsacpi chain<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; test serial multiboot cbmemc linux16 gzio echo help sy=
slinuxcfg xnu affs afs<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus=
 iso9660 jfs minix<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; minix2 minix2_be minix3 minix3_be minix_be newc nilfs2=
 ntfs odc procfs<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 x=
fs zfs password_pbkdf2<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; &#39; --fonts=3D --themes=3D --locales=3D -d grub-core=
/<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; /boot/grub/grub.cfg=3D./coreboot.cfg<br class=3D"gmail=
_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; This must be something else. AFAIK memdisk itself resi=
des in CBFS,<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; Strangely ls comman shows memdisk but not cbfsdisk<br =
class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; Please share your coreboot image.<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; On Fri, Mar 17, 2017 at 12:52 AM, Vladimir &#39;phcode=
r&#39; Serbinenko<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"gmai=
l_msg" target=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br class=3D"gmail=
_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; On Thu, Mar 16, 2017, 12:18 Gailu Singh &lt;<a hre=
f=3D"mailto:gailu96@gmail.com" class=3D"gmail_msg" target=3D"_blank">gailu9=
6@gmail.com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Hi Experts,<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I am using grub2 with coreboot and configured =
with<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; --with-platform=3Dcoreboot.<br class=3D"gmail_=
msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I am able to load grub2 from coreboot. However=
 when I run ls command,<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I do not see cbfsdisk. ls only shows<br class=
=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2=
)<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I have added file in the cbfs as follows and n=
eed to access it but<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; when I try (cbfsdisk)/myfile I get error disk =
&#39;cbfsdisk&#39; not found.<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; build/util/cbfstool/cbfstool build/coreboot.ro=
m add -f myfile -n<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; myfile -t raw<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Any idea how to access myfile on cbfsdisk?<br =
class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; Try insmod cbfs<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Thanks.<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; ______________________________________________=
_<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg"=
>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D=
"gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg"=
>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listi=
nfo/grub-devel" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">ht=
tps://lists.gnu.org/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; _______________________________________________<br=
 class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gma=
il_msg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/=
grub-devel" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https:=
//lists.gnu.org/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; _______________________________________________<br cla=
ss=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_m=
sg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub=
-devel" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://li=
sts.gnu.org/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; _______________________________________________<br class=
=3D"gmail_msg">
&gt;&gt;&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" =
target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-dev=
el" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.=
gnu.org/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; _______________________________________________<br class=3D"gm=
ail_msg">
&gt;&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" targ=
et=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" =
rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.=
org/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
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
&gt;&gt;<br class=3D"gmail_msg">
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
</div></div></blockquote></div><br class=3D"gmail_msg"></div>
</div></div></blockquote></div><br class=3D"gmail_msg"></div>
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a1140932ec9a29a054b7d3158--

