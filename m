Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cosPZ-0004Ok-H2
	for mharc-grub-devel@gnu.org; Fri, 17 Mar 2017 09:59:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35525)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cosPV-0004NJ-Jy
	for grub-devel@gnu.org; Fri, 17 Mar 2017 09:59:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cosPT-0008CH-DG
	for grub-devel@gnu.org; Fri, 17 Mar 2017 09:59:17 -0400
Received: from mail-vk0-x22e.google.com ([2607:f8b0:400c:c05::22e]:34078)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cosPT-0008C7-82
	for grub-devel@gnu.org; Fri, 17 Mar 2017 09:59:15 -0400
Received: by mail-vk0-x22e.google.com with SMTP id r136so41179904vke.1
	for <grub-devel@gnu.org>; Fri, 17 Mar 2017 06:59:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=dP9Yitys0K0vXabqgjn3GOInkeZY63E9ehJsaNTVOMo=;
	b=lIqxsUSxD4d2UKiuhMyTi7zOA/nmtKa9ifuGddPqCf0ypBgm7zMy48MDtDm+csQ3fm
	PDM70Nf5mT3raU2iEetOdEKnZKFWqfaGDFMIaAGxzqQg6B3Ut786lVMLYjFzaYJkamNL
	f6cWL0O9kPbjq2M1A2mudMUQs00iztA/cGF9EAyopioz+uLsEFrMrIgfooDluJV8YaFo
	NsjOvzK3q+WScmCmJSQQFs2GP1BGDeS46dmLL9Q3ZiBdtIpq62qthbbgnqICwt/mh3Rn
	sIwcGZoOLcSOV2WaecorTMUcvuKo/2avbcaB9Y1I2wgWUHZ7/qm25lyRnc+ImTwXSUgF
	b5FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=dP9Yitys0K0vXabqgjn3GOInkeZY63E9ehJsaNTVOMo=;
	b=uOtAA9EfxjcTOjBg4YlYc/bOWrYZ0TfEPbmA9643P4aqQ4aAVOcogWNjR3ANohZ6PF
	vhVCwJswfs0+DBRp0jFcOjSaol4zZmxpDvrsfjJNnFqOnoEkqpaWZm+psWZIb1MWAecH
	98hEGDrmNsYnooT/FStclaauqTaFWgUuZbua+LOML7j1kM8Ua29EUW/XgXDvVFr50OK7
	tRChKBbbXyqJpf6og5s2RDCZrFU6KGVsq6D58dXpZj8IUcwiE2tVQK8QJnrBMmj2lfuB
	dOnU3MaFhFAn9khmGX2r3pQVb15z5HDfPQH/hDrpG+AEJvMqo/QArLP32dqzcRJrr8o9
	cTLg==
X-Gm-Message-State: AFeK/H044WjGq+b9MQCXHw/ipkpJZdzVUXu1HmaRJUi7lwVi/HfehDJ/Jtynej9pdQWCJnV1cYzj2LhTq+tlog==
X-Received: by 10.31.10.193 with SMTP id 184mr6104914vkk.5.1489759154329; Fri,
	17 Mar 2017 06:59:14 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Fri, 17 Mar 2017 06:59:13 -0700 (PDT)
In-Reply-To: <CAA91j0UpL5386K=PxxLvL5n9QLfjKLtdTa1YiiaT0-QSHxdRhQ@mail.gmail.com>
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<CAEaD8JMus+jtMZmpc1zwjt-EeTOfQpdkyFXwR4bM0_YWRzk6nA@mail.gmail.com>
	<CAOifn+0nZHmqv1J03kw_SV6iBuYEj=vKMuwW8WbT6x1XADPnFA@mail.gmail.com>
	<CAEaD8JNh9KX53NsWixVYbQD-2DXbmEB6dnjBf34585NpF_nSGg@mail.gmail.com>
	<CAOifn+3VAAcYjRK-H7MrEMaG7Vnuas=JzR7CCaCYTBZpN9usYA@mail.gmail.com>
	<CAA91j0UpL5386K=PxxLvL5n9QLfjKLtdTa1YiiaT0-QSHxdRhQ@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Fri, 17 Mar 2017 19:29:13 +0530
Message-ID: <CAOifn+1Gty=StO881XV+aFXTuzWTr=NXo+AqVJpCsj5bafPyjg@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1144115631e310054aed950f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22e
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
X-List-Received-Date: Fri, 17 Mar 2017 13:59:19 -0000

--001a1144115631e310054aed950f
Content-Type: text/plain; charset=UTF-8

>>Any chance ROM is mapped somewhere else in your case?
I need to check, this may be a case.

On Fri, Mar 17, 2017 at 7:16 PM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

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
> According to https://github.com/mrnuke/coreboot/blob/master/
> documentation/cbfs.txt,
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

--001a1144115631e310054aed950f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">&gt;&gt;<span style=3D"font-size:12.8px">Any chance ROM is=
 mapped somewhere else in your=C2=A0</span><span style=3D"font-size:12.8px"=
>case?</span><div class=3D"gmail-yj6qo gmail-ajU" style=3D"font-size:12.8px=
"><div id=3D"gmail-:o6" class=3D"gmail-ajR" tabindex=3D"0"><img class=3D"gm=
ail-ajT" src=3D"https://ssl.gstatic.com/ui/v1/icons/mail/images/cleardot.gi=
f" style=3D"opacity: 0.3;"></div><div id=3D"gmail-:o6" class=3D"gmail-ajR" =
tabindex=3D"0">I need to check, this may be a case.</div></div></div><div c=
lass=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Mar 17, 2017 at=
 7:16 PM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaa=
r@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex"><span class=3D"">On Fri, Mar 17, 2017 at 4:=
24 PM, Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com">gailu96@gmail.c=
om</a>&gt; wrote:<br>
&gt; @Vladimir<br>
&gt; I do not have serial console (board has memory mapped uart not support=
 in<br>
&gt; grub) to capture memory details. Also on graphics console I can not gi=
ve<br>
&gt; commands from usb keyboard to=C2=A0 dump memory because USB port on bo=
ard are 3.0<br>
&gt; and USB 3.0 is not supported in Grub. Any other thing I could try?<br>
&gt;<br>
&gt; @Andrei<br>
&gt; What is the expected address supposed to be printed for successful<br>
&gt; identification of CBFS.<br>
&gt;<br>
<br>
</span>GRUB reads 4 bytes at offset 0xffffffc0. All ones likely means that<=
br>
this address simply is not valid.<br>
<br>
According to <a href=3D"https://github.com/mrnuke/coreboot/blob/master/docu=
mentation/cbfs.txt" rel=3D"noreferrer" target=3D"_blank">https://github.com=
/mrnuke/<wbr>coreboot/blob/master/<wbr>documentation/cbfs.txt</a>,<br>
&quot;A pointer to the location of the header will be located at offset -4<=
br>
from the end of the ROM. This translates to address 0xFFFFFFFC on a<br>
normal x86 system.&quot; Any chance ROM is mapped somewhere else in your<br=
>
case?<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br>
&gt; I am building coreboot image myself and stitching with other intel fir=
mware<br>
&gt; as documented by Intel.<br>
&gt;<br>
&gt; On Fri, Mar 17, 2017 at 12:45 PM, Vladimir &#39;phcoder&#39; Serbinenk=
o<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; On Thu, Mar 16, 2017, 22:30 Gailu Singh &lt;<a href=3D"mailto:gail=
u96@gmail.com">gailu96@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Please find coreboot image attached. Zipped it to reduce size<=
br>
&gt;&gt;<br>
&gt;&gt; This image is actually fine and is read correctly by fstest. Appar=
ently<br>
&gt;&gt; for some reason reading image at the end of 4GiB doesn&#39;t work.=
 Can you try<br>
&gt;&gt; dumping last 8M before 4G mark from /dev/mem ?<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; On Fri, Mar 17, 2017 at 1:19 AM, Vladimir &#39;phcoder&#39; Se=
rbinenko<br>
&gt;&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>=
&gt; wrote:<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; On Thu, Mar 16, 2017, 12:43 Gailu Singh &lt;<a href=3D"mai=
lto:gailu96@gmail.com">gailu96@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; &gt;&gt;Try insmod cbfs<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Trieed, it does not help. BTW cbfs is already included=
 in my grub elf<br>
&gt;&gt;&gt;&gt;&gt; image so I don&#39;t think I need to do insmod.<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O=
 i386-coreboot -o<br>
&gt;&gt;&gt;&gt;&gt; default_payload.elf --modules=3D&#39;ls ahci pata ehci=
 uhci ohci usb_keyboard<br>
&gt;&gt;&gt;&gt;&gt; usbms part_msdos ext2 fat at_keyboard part_gpt usbseri=
al_usbdebug cbfs&#39;<br>
&gt;&gt;&gt;&gt;&gt; --install-modules=3D&#39;linux search configfile norma=
l cbtime cbls memrw iorw<br>
&gt;&gt;&gt;&gt;&gt; minicmd lsmmap lspci halt reboot hexdump pcidump regex=
p setpci lsacpi chain<br>
&gt;&gt;&gt;&gt;&gt; test serial multiboot cbmemc linux16 gzio echo help sy=
slinuxcfg xnu affs afs<br>
&gt;&gt;&gt;&gt;&gt; bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus=
 iso9660 jfs minix<br>
&gt;&gt;&gt;&gt;&gt; minix2 minix2_be minix3 minix3_be minix_be newc nilfs2=
 ntfs odc procfs<br>
&gt;&gt;&gt;&gt;&gt; reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 x=
fs zfs password_pbkdf2<br>
&gt;&gt;&gt;&gt;&gt; &#39; --fonts=3D --themes=3D --locales=3D -d grub-core=
/<br>
&gt;&gt;&gt;&gt;&gt; /boot/grub/grub.cfg=3D./<wbr>coreboot.cfg<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; This must be something else. AFAIK memdisk itself resi=
des in CBFS,<br>
&gt;&gt;&gt;&gt;&gt; Strangely ls comman shows memdisk but not cbfsdisk<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Please share your coreboot image.<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; On Fri, Mar 17, 2017 at 12:52 AM, Vladimir &#39;phcode=
r&#39; Serbinenko<br>
&gt;&gt;&gt;&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail=
.com</a>&gt; wrote:<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt; On Thu, Mar 16, 2017, 12:18 Gailu Singh &lt;<a hre=
f=3D"mailto:gailu96@gmail.com">gailu96@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Hi Experts,<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I am using grub2 with coreboot and configured =
with<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; --with-platform=3Dcoreboot.<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I am able to load grub2 from coreboot. However=
 when I run ls command,<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I do not see cbfsdisk. ls only shows<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2=
)<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I have added file in the cbfs as follows and n=
eed to access it but<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; when I try (cbfsdisk)/myfile I get error disk =
&#39;cbfsdisk&#39; not found.<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; build/util/cbfstool/cbfstool build/coreboot.ro=
m add -f myfile -n<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; myfile -t raw<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Any idea how to access myfile on cbfsdisk?<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt; Try insmod cbfs<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Thanks.<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; ______________________________<wbr>___________=
______<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-dev=
el@gnu.org</a><br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listi=
nfo/grub-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/=
mailman/<wbr>listinfo/grub-devel</a><br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt; ______________________________<wbr>_______________=
__<br>
&gt;&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@g=
nu.org</a><br>
&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/=
grub-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mail=
man/<wbr>listinfo/grub-devel</a><br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; ______________________________<wbr>_________________<b=
r>
&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.o=
rg</a><br>
&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub=
-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/=
<wbr>listinfo/grub-devel</a><br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; ______________________________<wbr>_________________<br>
&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</=
a><br>
&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-dev=
el" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr=
>listinfo/grub-devel</a><br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; ______________________________<wbr>_________________<br>
&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><b=
r>
&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" =
rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>lis=
tinfo/grub-devel</a><br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; ______________________________<wbr>_________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listin=
fo/grub-devel</a><br>
&gt;&gt;<br>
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
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</div></div></blockquote></div><br></div>

--001a1144115631e310054aed950f--

