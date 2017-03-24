Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1crSpJ-0005wo-TY
	for mharc-grub-devel@gnu.org; Fri, 24 Mar 2017 13:16:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58150)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1crSpH-0005uY-3Z
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:16:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1crSpE-0000am-U9
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:16:35 -0400
Received: from mail-vk0-x236.google.com ([2607:f8b0:400c:c05::236]:34094)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1crSpE-0000aO-OX
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:16:32 -0400
Received: by mail-vk0-x236.google.com with SMTP id z204so10625812vkd.1
	for <grub-devel@gnu.org>; Fri, 24 Mar 2017 10:16:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=iKGUm4u6H3+sIfzJQImIhWld1UGotoHH6z8TGGqlzUU=;
	b=GkLG3oR4/PwoREAa7oeDjnURS6xefUX7iiTKycdNWjgt8hC9KIf0LuoUqP9y6lJLqp
	n7zkd/YelkVKBDkQ7ShF7rA5W5kJecb4FEXEZKHIRj/dpWFxagMqpJmMB0NF5Q0xzmxB
	LYNjyda9I2B+QMBdQZTl4MB7gdhnnMOBb0MPboAP+aLsxh39AQimiU7oP8fZf+cVnqkb
	bv+nRUhDgaz6WbRhfCN941D3B7Hb3iJdO8vF57mr6fG42dm26jZGRbMZr4GNnDszw6h3
	ucZpPnrA+LV14UBV4OAI7Pw3tl9BpzpY2gJlaMhf7unLjCRQ6jDIsTGekbbKRGRL/iZB
	Zs/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=iKGUm4u6H3+sIfzJQImIhWld1UGotoHH6z8TGGqlzUU=;
	b=df5sU3J64PAAc0/+TjZNum7rkmB8Ssowg2QLM7aKKgiaJmumtXhMMsEwSgE+3vrWnx
	DZXnmNg5+o/YyM8cmbxJraHOwzCiyBuqcjTrbV7d5Y1w4LleUB+M5EucKK3UTXwSseQ9
	+2PJea1R72b4b+Zn9QryEUkKi2y8UBveyhKBKppo31EF4zB99peMWR+t/skGTGD5pB2n
	PvDBLaoh5Z16BsKE3wTMUchHi2PDqbmlaycAZ8IpPk24eRTsrjVNTEAyonLIyvGj0T6t
	W6NmTpOYriEEVngjWzspRa7+fpIe33ud5soDK8GYQb7NcT1Z0QsUY2ryJytU7T2LyZe4
	g5jw==
X-Gm-Message-State: AFeK/H1/Fj2UAXDi5sQfl+MP3SnomBn9ozcOy/jb8pe0CmzpeIaG6QGhxT8j4ZulWY1P5OluQpV4xUR73fnpNw==
X-Received: by 10.31.148.71 with SMTP id w68mr3755509vkd.87.1490375791669;
	Fri, 24 Mar 2017 10:16:31 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Fri, 24 Mar 2017 10:16:31 -0700 (PDT)
In-Reply-To: <CAOifn+1Gty=StO881XV+aFXTuzWTr=NXo+AqVJpCsj5bafPyjg@mail.gmail.com>
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<CAEaD8JMus+jtMZmpc1zwjt-EeTOfQpdkyFXwR4bM0_YWRzk6nA@mail.gmail.com>
	<CAOifn+0nZHmqv1J03kw_SV6iBuYEj=vKMuwW8WbT6x1XADPnFA@mail.gmail.com>
	<CAEaD8JNh9KX53NsWixVYbQD-2DXbmEB6dnjBf34585NpF_nSGg@mail.gmail.com>
	<CAOifn+3VAAcYjRK-H7MrEMaG7Vnuas=JzR7CCaCYTBZpN9usYA@mail.gmail.com>
	<CAA91j0UpL5386K=PxxLvL5n9QLfjKLtdTa1YiiaT0-QSHxdRhQ@mail.gmail.com>
	<CAOifn+1Gty=StO881XV+aFXTuzWTr=NXo+AqVJpCsj5bafPyjg@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Fri, 24 Mar 2017 22:46:31 +0530
Message-ID: <CAOifn+3QQ_ZXsSbfS9XB3Y8GBqTX-dzpHHjvkWjmu2jj0e3ZFQ@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11426190a53fed054b7d270a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::236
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
X-List-Received-Date: Fri, 24 Mar 2017 17:16:37 -0000

--001a11426190a53fed054b7d270a
Content-Type: text/plain; charset=UTF-8

It was indeed the ROM mapping issue. solved now. Thank you so much Andrei.

On Fri, Mar 17, 2017 at 7:29 PM, Gailu Singh <gailu96@gmail.com> wrote:

> >>Any chance ROM is mapped somewhere else in your case?
> I need to check, this may be a case.
>
> On Fri, Mar 17, 2017 at 7:16 PM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
>
>> On Fri, Mar 17, 2017 at 4:24 PM, Gailu Singh <gailu96@gmail.com> wrote:
>> > @Vladimir
>> > I do not have serial console (board has memory mapped uart not support
>> in
>> > grub) to capture memory details. Also on graphics console I can not give
>> > commands from usb keyboard to  dump memory because USB port on board
>> are 3.0
>> > and USB 3.0 is not supported in Grub. Any other thing I could try?
>> >
>> > @Andrei
>> > What is the expected address supposed to be printed for successful
>> > identification of CBFS.
>> >
>>
>> GRUB reads 4 bytes at offset 0xffffffc0. All ones likely means that
>> this address simply is not valid.
>>
>> According to https://github.com/mrnuke/coreboot/blob/master/documentation
>> /cbfs.txt,
>> "A pointer to the location of the header will be located at offset -4
>> from the end of the ROM. This translates to address 0xFFFFFFFC on a
>> normal x86 system." Any chance ROM is mapped somewhere else in your
>> case?
>>
>> > I am building coreboot image myself and stitching with other intel
>> firmware
>> > as documented by Intel.
>> >
>> > On Fri, Mar 17, 2017 at 12:45 PM, Vladimir 'phcoder' Serbinenko
>> > <phcoder@gmail.com> wrote:
>> >>
>> >>
>> >>
>> >> On Thu, Mar 16, 2017, 22:30 Gailu Singh <gailu96@gmail.com> wrote:
>> >>>
>> >>> Please find coreboot image attached. Zipped it to reduce size
>> >>
>> >> This image is actually fine and is read correctly by fstest. Apparently
>> >> for some reason reading image at the end of 4GiB doesn't work. Can you
>> try
>> >> dumping last 8M before 4G mark from /dev/mem ?
>> >>>
>> >>>
>> >>> On Fri, Mar 17, 2017 at 1:19 AM, Vladimir 'phcoder' Serbinenko
>> >>> <phcoder@gmail.com> wrote:
>> >>>>
>> >>>>
>> >>>>
>> >>>> On Thu, Mar 16, 2017, 12:43 Gailu Singh <gailu96@gmail.com> wrote:
>> >>>>>
>> >>>>> >>Try insmod cbfs
>> >>>>>
>> >>>>>
>> >>>>> Trieed, it does not help. BTW cbfs is already included in my grub
>> elf
>> >>>>> image so I don't think I need to do insmod.
>> >>>>>
>> >>>>> ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot
>> -o
>> >>>>> default_payload.elf --modules='ls ahci pata ehci uhci ohci
>> usb_keyboard
>> >>>>> usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug
>> cbfs'
>> >>>>> --install-modules='linux search configfile normal cbtime cbls memrw
>> iorw
>> >>>>> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci
>> lsacpi chain
>> >>>>> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu
>> affs afs
>> >>>>> bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs
>> minix
>> >>>>> minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc
>> procfs
>> >>>>> reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs
>> password_pbkdf2
>> >>>>> ' --fonts= --themes= --locales= -d grub-core/
>> >>>>> /boot/grub/grub.cfg=./coreboot.cfg
>> >>>>>
>> >>>>> This must be something else. AFAIK memdisk itself resides in CBFS,
>> >>>>> Strangely ls comman shows memdisk but not cbfsdisk
>> >>>>
>> >>>> Please share your coreboot image.
>> >>>>>
>> >>>>>
>> >>>>>
>> >>>>> On Fri, Mar 17, 2017 at 12:52 AM, Vladimir 'phcoder' Serbinenko
>> >>>>> <phcoder@gmail.com> wrote:
>> >>>>>>
>> >>>>>>
>> >>>>>>
>> >>>>>> On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:
>> >>>>>>>
>> >>>>>>> Hi Experts,
>> >>>>>>>
>> >>>>>>> I am using grub2 with coreboot and configured with
>> >>>>>>> --with-platform=coreboot.
>> >>>>>>>
>> >>>>>>> I am able to load grub2 from coreboot. However when I run ls
>> command,
>> >>>>>>> I do not see cbfsdisk. ls only shows
>> >>>>>>>
>> >>>>>>> (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)
>> >>>>>>>
>> >>>>>>> I have added file in the cbfs as follows and need to access it but
>> >>>>>>> when I try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not
>> found.
>> >>>>>>>
>> >>>>>>> build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n
>> >>>>>>> myfile -t raw
>> >>>>>>>
>> >>>>>>> Any idea how to access myfile on cbfsdisk?
>> >>>>>>
>> >>>>>> Try insmod cbfs
>> >>>>>>>
>> >>>>>>>
>> >>>>>>> Thanks.
>> >>>>>>> _______________________________________________
>> >>>>>>> Grub-devel mailing list
>> >>>>>>> Grub-devel@gnu.org
>> >>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>>>>>
>> >>>>>>
>> >>>>>> _______________________________________________
>> >>>>>> Grub-devel mailing list
>> >>>>>> Grub-devel@gnu.org
>> >>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>>>>>
>> >>>>>
>> >>>>> _______________________________________________
>> >>>>> Grub-devel mailing list
>> >>>>> Grub-devel@gnu.org
>> >>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>>>
>> >>>>
>> >>>> _______________________________________________
>> >>>> Grub-devel mailing list
>> >>>> Grub-devel@gnu.org
>> >>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>>>
>> >>>
>> >>> _______________________________________________
>> >>> Grub-devel mailing list
>> >>> Grub-devel@gnu.org
>> >>> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>
>> >>
>> >> _______________________________________________
>> >> Grub-devel mailing list
>> >> Grub-devel@gnu.org
>> >> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>

--001a11426190a53fed054b7d270a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">It was indeed the ROM mapping issue. solved now. Thank you=
 so much Andrei.</div><div class=3D"gmail_extra"><br><div class=3D"gmail_qu=
ote">On Fri, Mar 17, 2017 at 7:29 PM, Gailu Singh <span dir=3D"ltr">&lt;<a =
href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a>&g=
t;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><span c=
lass=3D"">&gt;&gt;<span style=3D"font-size:12.8px">Any chance ROM is mapped=
 somewhere else in your=C2=A0</span><span style=3D"font-size:12.8px">case?<=
/span></span><div class=3D"m_-935805836520303412gmail-yj6qo m_-935805836520=
303412gmail-ajU" style=3D"font-size:12.8px"><div id=3D"m_-93580583652030341=
2gmail-:o6" class=3D"m_-935805836520303412gmail-ajR"><img class=3D"m_-93580=
5836520303412gmail-ajT" src=3D"https://ssl.gstatic.com/ui/v1/icons/mail/ima=
ges/cleardot.gif" style=3D"opacity:0.3"></div><div id=3D"m_-935805836520303=
412gmail-:o6" class=3D"m_-935805836520303412gmail-ajR">I need to check, thi=
s may be a case.</div></div></div><div class=3D"HOEnZb"><div class=3D"h5"><=
div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Mar 17, 20=
17 at 7:16 PM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arv=
idjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrot=
e:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex"><span>On Fri, Mar 17, 2017 at 4:24 PM,=
 Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gai=
lu96@gmail.com</a>&gt; wrote:<br>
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
/mrnuke/core<wbr>boot/blob/master/documentation<wbr>/cbfs.txt</a>,<br>
&quot;A pointer to the location of the header will be located at offset -4<=
br>
from the end of the ROM. This translates to address 0xFFFFFFFC on a<br>
normal x86 system.&quot; Any chance ROM is mapped somewhere else in your<br=
>
case?<br>
<div class=3D"m_-935805836520303412HOEnZb"><div class=3D"m_-935805836520303=
412h5"><br>
&gt; I am building coreboot image myself and stitching with other intel fir=
mware<br>
&gt; as documented by Intel.<br>
&gt;<br>
&gt; On Fri, Mar 17, 2017 at 12:45 PM, Vladimir &#39;phcoder&#39; Serbinenk=
o<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gma=
il.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; On Thu, Mar 16, 2017, 22:30 Gailu Singh &lt;<a href=3D"mailto:gail=
u96@gmail.com" target=3D"_blank">gailu96@gmail.com</a>&gt; wrote:<br>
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
&gt;&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phc=
oder@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; On Thu, Mar 16, 2017, 12:43 Gailu Singh &lt;<a href=3D"mai=
lto:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a>&gt; wrote:<b=
r>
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
&gt;&gt;&gt;&gt;&gt; /boot/grub/grub.cfg=3D./coreboot<wbr>.cfg<br>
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
&gt;&gt;&gt;&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_bl=
ank">phcoder@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt; On Thu, Mar 16, 2017, 12:18 Gailu Singh &lt;<a hre=
f=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a>&gt; =
wrote:<br>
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
&gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listi=
nfo/grub-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/=
mailman/<wbr>listinfo/grub-devel</a><br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt; ______________________________<wbr>_______________=
__<br>
&gt;&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_b=
lank">Grub-devel@gnu.org</a><br>
&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/=
grub-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mail=
man/<wbr>listinfo/grub-devel</a><br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; ______________________________<wbr>_________________<b=
r>
&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank=
">Grub-devel@gnu.org</a><br>
&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub=
-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/=
<wbr>listinfo/grub-devel</a><br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; ______________________________<wbr>_________________<br>
&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Gr=
ub-devel@gnu.org</a><br>
&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-dev=
el" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr=
>listinfo/grub-devel</a><br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; ______________________________<wbr>_________________<br>
&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-d=
evel@gnu.org</a><br>
&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" =
rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>lis=
tinfo/grub-devel</a><br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; ______________________________<wbr>_________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel=
@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listin=
fo/grub-devel</a><br>
&gt;&gt;<br>
&gt;<br>
&gt;<br>
&gt; ______________________________<wbr>_________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/gr=
ub-devel</a><br>
&gt;<br>
<br>
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</div></div></blockquote></div><br></div>
</div></div></blockquote></div><br></div>

--001a11426190a53fed054b7d270a--

