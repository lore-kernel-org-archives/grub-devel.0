Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1crT56-0004G3-D4
	for mharc-grub-devel@gnu.org; Fri, 24 Mar 2017 13:32:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33281)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1crT53-0004Ft-8Z
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:32:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1crT51-00064D-06
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:32:53 -0400
Received: from mail-vk0-x236.google.com ([2607:f8b0:400c:c05::236]:33811)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1crT50-000641-OU
	for grub-devel@gnu.org; Fri, 24 Mar 2017 13:32:50 -0400
Received: by mail-vk0-x236.google.com with SMTP id z204so11125101vkd.1
	for <grub-devel@gnu.org>; Fri, 24 Mar 2017 10:32:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=gbkKRqm1I8Nk5WeaBL+zxyAeb0ZIexmRg1DFLW5nC1k=;
	b=t+FvLRlJbMp6j5FjNkGekNsouISbrX8imyx8kPBophS6WRWJDqgTK5tqadhgrpnZNM
	FXD40mb03flPiB7FX3xDylJJlknQslGkvmhh6DDgOhdDEg1tdpVtjEcSIERJ1QT+Lbc+
	WkDgVkhLzp/iJJVNPU2CwjOuym+frjsqOWNkqqfZz+iEHp93oYemf/Tl2NO7okZH+oA+
	FN80kZQBBx3Ebp7h6cBT4rDacg1BBvpGvwbiMFsznk8a7UuBb2R70dbl2uUXdmozFGPh
	tzoiCyQulhzKBHHCtU6ZCrnyf7plyKX79Jsj+ikyjr+BrAFxM5pz73MheqH5/oAgMJv+
	3B6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=gbkKRqm1I8Nk5WeaBL+zxyAeb0ZIexmRg1DFLW5nC1k=;
	b=MclxYWmUwl7Ew2nrxHBgy9dqNjoeMNZZnW39HKBSXiuhbSA7k3uCdZjf9oWh3TrH7z
	QbfSIhuK0e3P4+o3PHN9ToUPu3fKqFPs80i5jVF85qiJxQPUeFsrHHu+JYv5k7zS7tBD
	XE1gt1PqEyGeObC9S3SxqvJF0PjzUD4T1zTM23tEwuTtoH2YCVqneZhg04jcXTwgIbQQ
	/A5XXkBEGjUekOdIiisiFaMUm5QzISk9amKZiHnebpT1c5cgyLnpnxCfcXRFTi2aFlVC
	4exu47qOsgTAQf+ke+EL7qLxwE9/3hqnB5b5TFs29tMAwhlgElOn0ZARXPfhFiuBEYuc
	4ung==
X-Gm-Message-State: AFeK/H29oGBVTMx0E9QQsGQl4OnaPU8hvtoxgmWLHsiqRqtqBQnhO2GQiFjMwHnCSvnGadp9ifeRA13EZWelww==
X-Received: by 10.176.74.155 with SMTP id s27mr4261101uae.143.1490376769887;
	Fri, 24 Mar 2017 10:32:49 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Fri, 24 Mar 2017 10:32:49 -0700 (PDT)
In-Reply-To: <CAEaD8JO3_nhinE4cfLYM8vJRSZ141t9syTFKkQn7ZCYtPfLcLg@mail.gmail.com>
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
	<CAEaD8JO3_nhinE4cfLYM8vJRSZ141t9syTFKkQn7ZCYtPfLcLg@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Fri, 24 Mar 2017 23:02:49 +0530
Message-ID: <CAOifn+2XVFQ7G-WurXf-K3oyTZbipUkOVLFfrMmKgjeK9AQRrA@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045ef654f364f9054b7d61a2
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
X-List-Received-Date: Fri, 24 Mar 2017 17:32:55 -0000

--f403045ef654f364f9054b7d61a2
Content-Type: text/plain; charset=UTF-8

>>Could you please reference the solution for future users with the same
problem?
Sure. Infect I should have detailed it without asking. Sorry for that.

Solution can be referenced to following thread in coreboot mailing list
that provide details of memory mapping on the board answered by Adrian

https://www.coreboot.org/pipermail/coreboot/2017-March/083681.html


On Fri, Mar 24, 2017 at 10:49 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> On Fri, Mar 24, 2017, 10:17 Gailu Singh <gailu96@gmail.com> wrote:
>
>> It was indeed the ROM mapping issue. solved now. Thank you so much Andrei.
>>
> Could you please reference the solution for future users with the same
> problem?
>
>>
>> On Fri, Mar 17, 2017 at 7:29 PM, Gailu Singh <gailu96@gmail.com> wrote:
>>
>> >>Any chance ROM is mapped somewhere else in your case?
>> I need to check, this may be a case.
>>
>> On Fri, Mar 17, 2017 at 7:16 PM, Andrei Borzenkov <arvidjaar@gmail.com>
>> wrote:
>>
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
>> According to https://github.com/mrnuke/coreboot/blob/master/
>> documentation/cbfs.txt,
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

--f403045ef654f364f9054b7d61a2
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>&gt;&gt;<span style=3D"font-size:12.8px">Could you pl=
ease reference the solution for future users with the same problem?</span><=
/div>Sure. Infect I should have detailed it without asking. Sorry for that.=
<div><br></div><div>Solution can be referenced to following thread in coreb=
oot mailing list that provide details of memory mapping on the board answer=
ed by Adrian=C2=A0</div><div><br></div><div><a href=3D"https://www.coreboot=
.org/pipermail/coreboot/2017-March/083681.html">https://www.coreboot.org/pi=
permail/coreboot/2017-March/083681.html</a><br></div><div><br></div></div><=
div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Mar 24, 20=
17 at 10:49 PM, Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt=
;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</=
a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=3D""><br=
><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Fri, Mar 24, 2017, 10:1=
7 Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">ga=
ilu96@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div=
 dir=3D"ltr" class=3D"m_8559284069294462186gmail_msg">It was indeed the ROM=
 mapping issue. solved now. Thank you so much Andrei.</div></blockquote></d=
iv></span><div>Could you please reference the solution for future users wit=
h the same problem?</div><div class=3D"HOEnZb"><div class=3D"h5"><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex"><div class=3D"gmail_extra m=
_8559284069294462186gmail_msg"><br class=3D"m_8559284069294462186gmail_msg"=
><div class=3D"gmail_quote m_8559284069294462186gmail_msg">On Fri, Mar 17, =
2017 at 7:29 PM, Gailu Singh <span dir=3D"ltr" class=3D"m_85592840692944621=
86gmail_msg">&lt;<a href=3D"mailto:gailu96@gmail.com" class=3D"m_8559284069=
294462186gmail_msg" target=3D"_blank">gailu96@gmail.com</a>&gt;</span> wrot=
e:<br class=3D"m_8559284069294462186gmail_msg"><blockquote class=3D"gmail_q=
uote m_8559284069294462186gmail_msg" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr" class=3D"m_8559284069294=
462186gmail_msg"><span class=3D"m_8559284069294462186gmail_msg">&gt;&gt;<sp=
an style=3D"font-size:12.8px" class=3D"m_8559284069294462186gmail_msg">Any =
chance ROM is mapped somewhere else in your=C2=A0</span><span style=3D"font=
-size:12.8px" class=3D"m_8559284069294462186gmail_msg">case?</span></span><=
div class=3D"m_8559284069294462186m_-64313558578203159m_-935805836520303412=
gmail-yj6qo m_8559284069294462186m_-64313558578203159m_-935805836520303412g=
mail-ajU m_8559284069294462186gmail_msg" style=3D"font-size:12.8px"><div id=
=3D"m_8559284069294462186m_-64313558578203159m_-935805836520303412gmail-:o6=
" class=3D"m_8559284069294462186m_-64313558578203159m_-935805836520303412gm=
ail-ajR m_8559284069294462186gmail_msg"><img class=3D"m_8559284069294462186=
m_-64313558578203159m_-935805836520303412gmail-ajT m_8559284069294462186gma=
il_msg" src=3D"https://ssl.gstatic.com/ui/v1/icons/mail/images/cleardot.gif=
" style=3D"opacity:0.3"></div><div id=3D"m_8559284069294462186m_-6431355857=
8203159m_-935805836520303412gmail-:o6" class=3D"m_8559284069294462186m_-643=
13558578203159m_-935805836520303412gmail-ajR m_8559284069294462186gmail_msg=
">I need to check, this may be a case.</div></div></div><div class=3D"m_855=
9284069294462186m_-64313558578203159HOEnZb m_8559284069294462186gmail_msg">=
<div class=3D"m_8559284069294462186m_-64313558578203159h5 m_855928406929446=
2186gmail_msg"><div class=3D"gmail_extra m_8559284069294462186gmail_msg"><b=
r class=3D"m_8559284069294462186gmail_msg"><div class=3D"gmail_quote m_8559=
284069294462186gmail_msg">On Fri, Mar 17, 2017 at 7:16 PM, Andrei Borzenkov=
 <span dir=3D"ltr" class=3D"m_8559284069294462186gmail_msg">&lt;<a href=3D"=
mailto:arvidjaar@gmail.com" class=3D"m_8559284069294462186gmail_msg" target=
=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br class=3D"m_8559284=
069294462186gmail_msg"><blockquote class=3D"gmail_quote m_85592840692944621=
86gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex"><span class=3D"m_8559284069294462186gmail_msg">On Fri, Mar 17, 20=
17 at 4:24 PM, Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com" class=
=3D"m_8559284069294462186gmail_msg" target=3D"_blank">gailu96@gmail.com</a>=
&gt; wrote:<br class=3D"m_8559284069294462186gmail_msg">
&gt; @Vladimir<br class=3D"m_8559284069294462186gmail_msg">
&gt; I do not have serial console (board has memory mapped uart not support=
 in<br class=3D"m_8559284069294462186gmail_msg">
&gt; grub) to capture memory details. Also on graphics console I can not gi=
ve<br class=3D"m_8559284069294462186gmail_msg">
&gt; commands from usb keyboard to=C2=A0 dump memory because USB port on bo=
ard are 3.0<br class=3D"m_8559284069294462186gmail_msg">
&gt; and USB 3.0 is not supported in Grub. Any other thing I could try?<br =
class=3D"m_8559284069294462186gmail_msg">
&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt; @Andrei<br class=3D"m_8559284069294462186gmail_msg">
&gt; What is the expected address supposed to be printed for successful<br =
class=3D"m_8559284069294462186gmail_msg">
&gt; identification of CBFS.<br class=3D"m_8559284069294462186gmail_msg">
&gt;<br class=3D"m_8559284069294462186gmail_msg">
<br class=3D"m_8559284069294462186gmail_msg">
</span>GRUB reads 4 bytes at offset 0xffffffc0. All ones likely means that<=
br class=3D"m_8559284069294462186gmail_msg">
this address simply is not valid.<br class=3D"m_8559284069294462186gmail_ms=
g">
<br class=3D"m_8559284069294462186gmail_msg">
According to <a href=3D"https://github.com/mrnuke/coreboot/blob/master/docu=
mentation/cbfs.txt" rel=3D"noreferrer" class=3D"m_8559284069294462186gmail_=
msg" target=3D"_blank">https://github.com/mrnuke/<wbr>coreboot/blob/master/=
<wbr>documentation/cbfs.txt</a>,<br class=3D"m_8559284069294462186gmail_msg=
">
&quot;A pointer to the location of the header will be located at offset -4<=
br class=3D"m_8559284069294462186gmail_msg">
from the end of the ROM. This translates to address 0xFFFFFFFC on a<br clas=
s=3D"m_8559284069294462186gmail_msg">
normal x86 system.&quot; Any chance ROM is mapped somewhere else in your<br=
 class=3D"m_8559284069294462186gmail_msg">
case?<br class=3D"m_8559284069294462186gmail_msg">
<div class=3D"m_8559284069294462186m_-64313558578203159m_-93580583652030341=
2HOEnZb m_8559284069294462186gmail_msg"><div class=3D"m_8559284069294462186=
m_-64313558578203159m_-935805836520303412h5 m_8559284069294462186gmail_msg"=
><br class=3D"m_8559284069294462186gmail_msg">
&gt; I am building coreboot image myself and stitching with other intel fir=
mware<br class=3D"m_8559284069294462186gmail_msg">
&gt; as documented by Intel.<br class=3D"m_8559284069294462186gmail_msg">
&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt; On Fri, Mar 17, 2017 at 12:45 PM, Vladimir &#39;phcoder&#39; Serbinenk=
o<br class=3D"m_8559284069294462186gmail_msg">
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"m_855928406929446218=
6gmail_msg" target=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br class=3D"=
m_8559284069294462186gmail_msg">
&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt; On Thu, Mar 16, 2017, 22:30 Gailu Singh &lt;<a href=3D"mailto:gail=
u96@gmail.com" class=3D"m_8559284069294462186gmail_msg" target=3D"_blank">g=
ailu96@gmail.com</a>&gt; wrote:<br class=3D"m_8559284069294462186gmail_msg"=
>
&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt; Please find coreboot image attached. Zipped it to reduce size<=
br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt; This image is actually fine and is read correctly by fstest. Appar=
ently<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt; for some reason reading image at the end of 4GiB doesn&#39;t work.=
 Can you try<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt; dumping last 8M before 4G mark from /dev/mem ?<br class=3D"m_85592=
84069294462186gmail_msg">
&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt; On Fri, Mar 17, 2017 at 1:19 AM, Vladimir &#39;phcoder&#39; Se=
rbinenko<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"m_8559284069=
294462186gmail_msg" target=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br c=
lass=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt; On Thu, Mar 16, 2017, 12:43 Gailu Singh &lt;<a href=3D"mai=
lto:gailu96@gmail.com" class=3D"m_8559284069294462186gmail_msg" target=3D"_=
blank">gailu96@gmail.com</a>&gt; wrote:<br class=3D"m_8559284069294462186gm=
ail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; &gt;&gt;Try insmod cbfs<br class=3D"m_8559284069294462=
186gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; Trieed, it does not help. BTW cbfs is already included=
 in my grub elf<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; image so I don&#39;t think I need to do insmod.<br cla=
ss=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O=
 i386-coreboot -o<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; default_payload.elf --modules=3D&#39;ls ahci pata ehci=
 uhci ohci usb_keyboard<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; usbms part_msdos ext2 fat at_keyboard part_gpt usbseri=
al_usbdebug cbfs&#39;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; --install-modules=3D&#39;linux search configfile norma=
l cbtime cbls memrw iorw<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; minicmd lsmmap lspci halt reboot hexdump pcidump regex=
p setpci lsacpi chain<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; test serial multiboot cbmemc linux16 gzio echo help sy=
slinuxcfg xnu affs afs<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus=
 iso9660 jfs minix<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; minix2 minix2_be minix3 minix3_be minix_be newc nilfs2=
 ntfs odc procfs<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 x=
fs zfs password_pbkdf2<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; &#39; --fonts=3D --themes=3D --locales=3D -d grub-core=
/<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; /boot/grub/grub.cfg=3D./<wbr>coreboot.cfg<br class=3D"=
m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; This must be something else. AFAIK memdisk itself resi=
des in CBFS,<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; Strangely ls comman shows memdisk but not cbfsdisk<br =
class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt; Please share your coreboot image.<br class=3D"m_8559284069=
294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; On Fri, Mar 17, 2017 at 12:52 AM, Vladimir &#39;phcode=
r&#39; Serbinenko<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"m_85=
59284069294462186gmail_msg" target=3D"_blank">phcoder@gmail.com</a>&gt; wro=
te:<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; On Thu, Mar 16, 2017, 12:18 Gailu Singh &lt;<a hre=
f=3D"mailto:gailu96@gmail.com" class=3D"m_8559284069294462186gmail_msg" tar=
get=3D"_blank">gailu96@gmail.com</a>&gt; wrote:<br class=3D"m_8559284069294=
462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Hi Experts,<br class=3D"m_8559284069294462186g=
mail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I am using grub2 with coreboot and configured =
with<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; --with-platform=3Dcoreboot.<br class=3D"m_8559=
284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I am able to load grub2 from coreboot. However=
 when I run ls command,<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I do not see cbfsdisk. ls only shows<br class=
=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2=
)<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I have added file in the cbfs as follows and n=
eed to access it but<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; when I try (cbfsdisk)/myfile I get error disk =
&#39;cbfsdisk&#39; not found.<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; build/util/cbfstool/cbfstool build/coreboot.ro=
m add -f myfile -n<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; myfile -t raw<br class=3D"m_855928406929446218=
6gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Any idea how to access myfile on cbfsdisk?<br =
class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; Try insmod cbfs<br class=3D"m_8559284069294462186g=
mail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Thanks.<br class=3D"m_8559284069294462186gmail=
_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; ______________________________<wbr>___________=
______<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br class=3D"m_85592840=
69294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D=
"m_8559284069294462186gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a><b=
r class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listi=
nfo/grub-devel" rel=3D"noreferrer" class=3D"m_8559284069294462186gmail_msg"=
 target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-devel</=
a><br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; ______________________________<wbr>_______________=
__<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br class=3D"m_855928406929=
4462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_8=
559284069294462186gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a><br cl=
ass=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/=
grub-devel" rel=3D"noreferrer" class=3D"m_8559284069294462186gmail_msg" tar=
get=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-devel</a><b=
r class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; ______________________________<wbr>_________________<b=
r class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br class=3D"m_8559284069294462=
186gmail_msg">
&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_85592=
84069294462186gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a><br class=
=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub=
-devel" rel=3D"noreferrer" class=3D"m_8559284069294462186gmail_msg" target=
=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br c=
lass=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt; ______________________________<wbr>_________________<br cl=
ass=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt; Grub-devel mailing list<br class=3D"m_8559284069294462186g=
mail_msg">
&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_855928406=
9294462186gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m=
_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-dev=
el" rel=3D"noreferrer" class=3D"m_8559284069294462186gmail_msg" target=3D"_=
blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=
=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt; ______________________________<wbr>_________________<br class=
=3D"m_8559284069294462186gmail_msg">
&gt;&gt;&gt; Grub-devel mailing list<br class=3D"m_8559284069294462186gmail=
_msg">
&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_8559284069294=
462186gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_855=
9284069294462186gmail_msg">
&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" =
rel=3D"noreferrer" class=3D"m_8559284069294462186gmail_msg" target=3D"_blan=
k">https://lists.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m=
_8559284069294462186gmail_msg">
&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;&gt; ______________________________<wbr>_________________<br class=3D"m=
_8559284069294462186gmail_msg">
&gt;&gt; Grub-devel mailing list<br class=3D"m_8559284069294462186gmail_msg=
">
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_85592840692944621=
86gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_8559284=
069294462186gmail_msg">
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" class=3D"m_8559284069294462186gmail_msg" target=3D"_blank">=
https://lists.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_85=
59284069294462186gmail_msg">
&gt;&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt;<br class=3D"m_8559284069294462186gmail_msg">
&gt; ______________________________<wbr>_________________<br class=3D"m_855=
9284069294462186gmail_msg">
&gt; Grub-devel mailing list<br class=3D"m_8559284069294462186gmail_msg">
&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_8559284069294462186gm=
ail_msg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_85592840692=
94462186gmail_msg">
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" class=3D"m_8559284069294462186gmail_msg" target=3D"_blank">https=
://lists.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_8559284=
069294462186gmail_msg">
&gt;<br class=3D"m_8559284069294462186gmail_msg">
<br class=3D"m_8559284069294462186gmail_msg">
______________________________<wbr>_________________<br class=3D"m_85592840=
69294462186gmail_msg">
Grub-devel mailing list<br class=3D"m_8559284069294462186gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_8559284069294462186gmail_m=
sg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_8559284069294462=
186gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_8559284069294462186gmail_msg" target=3D"_blank">https://li=
sts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_855928406929=
4462186gmail_msg">
</div></div></blockquote></div><br class=3D"m_8559284069294462186gmail_msg"=
></div>
</div></div></blockquote></div><br class=3D"m_8559284069294462186gmail_msg"=
></div>
______________________________<wbr>_________________<br class=3D"m_85592840=
69294462186gmail_msg">
Grub-devel mailing list<br class=3D"m_8559284069294462186gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_8559284069294462186gmail_m=
sg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_8559284069294462=
186gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_8559284069294462186gmail_msg" target=3D"_blank">https://li=
sts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_855928406929=
4462186gmail_msg">
</blockquote></div>
</div></div><br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div>

--f403045ef654f364f9054b7d61a2--

