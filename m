Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLcOT-0005FP-TG
	for mharc-grub-devel@gnu.org; Tue, 30 Apr 2019 19:42:37 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38154)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hLcOP-0005ER-2l
	for grub-devel@gnu.org; Tue, 30 Apr 2019 19:42:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hLcON-0004wr-1W
	for grub-devel@gnu.org; Tue, 30 Apr 2019 19:42:33 -0400
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f]:45747)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hLcOM-0004wY-LH
	for grub-devel@gnu.org; Tue, 30 Apr 2019 19:42:30 -0400
Received: by mail-ed1-x52f.google.com with SMTP id g57so7203926edc.12
	for <grub-devel@gnu.org>; Tue, 30 Apr 2019 16:42:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=2UZuW3CLbpFyHVgew2kKCjRjAYm+Iosvib4lOuLGyCI=;
	b=k54YA/RHJvZCPsUiA3TOVi1JwM+i+vNS3dDQv4wZG8+loHkzTPWoSGt7KudWkr45gi
	eMuNJTjVH0cy4pDlKdv0zuaMqDu7mpxKl8ewN1c4OJoQGeYjyLHntWl7t5LexwLpase5
	h40b4tgWVV41njpgD2TIOes9uAkmNR8iGTboZZUbslcL986nmBG1QyOG4HEZ9PerUGNI
	jmpHBy31NtUl3XQ+BGI4Wr7LwPnWlpeetb2NfwT3LV2huz9zZVilRRjnrcvSB2R5373v
	XCCiEJo3gAlQB6h82BozBZ1fSzAtQQNreTheh5+o89L1KfY4ONpuVpehRnc0XAKDXYkx
	Z/nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=2UZuW3CLbpFyHVgew2kKCjRjAYm+Iosvib4lOuLGyCI=;
	b=p4MPWvwgGBuQO+iuVtLsU6+ErNSEiygcJP24PlfTEPVK6wrxsVuQ4xJlgxNpV+n2LL
	fTXtIhEfFvb1Qa1G6yNd9SdtWKt/h43fKl1IsRRE4u9pLYa5dR3bJxsJ9n4dDpBGXR/z
	5sP/jiA78hpP+dD173Fg6CuSJEj23B/ME4gICxwCaxShoAuS1ydmi0POcdGGoc9YMEyD
	beXYn2TvXG1VaF0h6YAivc1O6QTzTcYzicN+wtJPO9BSOApU2MEIn4CSLW2DXOrbs/3W
	DINZ6txhGDe4UVd19es5XBIsYl0jtb8WAAvhTLfk6Jeucn5NaX2OrLRUBxc93Za2STXw
	GuvQ==
X-Gm-Message-State: APjAAAUxS3nyRfPFtjbRFxY2QnSR2jh8o85Tsqow+7xUImjfLHa/WLf0
	CdQtnybErTdL82O2NxvNP7yH9Yh+9D/1H5haZ52ZBQ==
X-Google-Smtp-Source: APXvYqy0odYMcnlk8u5ePXmb1s+cl8Lov9XUWxOuc9QzhAoWh6rCbqtgNEaoO6c4X5YQ6WDEaf9vEQ/sybiDtGR3bqU=
X-Received: by 2002:a50:b1eb:: with SMTP id n40mr43224841edd.17.1556667748956; 
	Tue, 30 Apr 2019 16:42:28 -0700 (PDT)
MIME-Version: 1.0
References: <20190424203208.5kxbktos4daf2v6y@tomti.i.net-space.pl>
	<3163677660284636776@scdbackup.webframe.org>
In-Reply-To: <3163677660284636776@scdbackup.webframe.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 1 May 2019 09:42:16 +1000
Message-ID: <CAEaD8JPTroOFN4utH-Tahfs1N0gsJvqvU8qSjntxNYvEHYh_Tw@mail.gmail.com>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000035bfa50587c7f4a2"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::52f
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
X-List-Received-Date: Tue, 30 Apr 2019 23:42:35 -0000

--00000000000035bfa50587c7f4a2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

There is an easy way to check if -k can be used always: have a look at
windows install CD/DVD. If it doesn't have partion table then we can drop
it as well.

On Thu, 25 Apr 2019, 18:16 Thomas Schmitt, <scdbackup@gmx.net> wrote:

> Hi,
>
> Daniel Kiper wrote:
> > How do you create USB stick from ISO image?
>
> By plain copy to the base device, as usual for a grub-mkrescue ISO.
> Like
>
>   dd if=3Dimage of=3Dusb_stick
>
>
> > Have you tried latest Guix image?
>
> Florian builds Guix ISOs locally. So i assume that it was newest Guix.
> Nevertheless, the problem is clearly not in Guix content but in the
> Start LBA 0 of the partition table entry inside the EFI partition image.
>
>
> > Numbers here and in another email suggest that this is a floppy image.
> > And floppy images do not have MBR. They have something called boot
> > sector which is a bit different thing.
>
> Yes. It already has been pointed out to me privately that it should
> rather be called a "VBR".
> But EFI specs talk of "MBR" in the System Partition. So i am in good
> company. As mathematician i always agree to "If it walks like a duck ..."=
.
>
> UEFI 2.4, 12.3.1 "System Partition"
>
>   "A System Partition supports backward compatibility with legacy systems
>    by reserving the first block (sector) of the partition for compatibili=
ty
>    code. On legacy systems, the first block (sector) of a partition is
>    loaded into memory and execution is transferred to this code.
>    EFI firmware does not execute the code in the MBR. The EFI firmware
>    contains knowledge about the partition structure of various devices,
>    and can understand legacy MBR, GPT, and =E2=80=9CEl Torito.=E2=80=9D"
>
> (The description of BIOS loading partition boot code is wrong. It is a
>  class of device MBRs which contain code to chainload partition boot code=
.
>  I guess, GRUB has such an MBR variant in its collection, too.)
>
> The last sentence might mean that EFI shall support extended MBR
> partitions.
> I doubt that it is an invitation to support a tree of partition tables wi=
th
> arbitrary tree width.
> I also doubt that the author had a mental relapse to the MBR of the devic=
e,
> which is mentioned in the paragraph before the one above.
>
>   "A System Partition is a partition in the conventional sense of a
>    partition on a legacy system. For a hard disk, a partition is a
>    contiguous grouping of sectors on the disk where the starting sector
>    and size are defined by the Master Boot Record (MBR), which resides
>    on LBA 0 (i.e., the first sector of the hard disk) (see Section 5.2),
>    or the GUID Partition Table (GPT), which resides on logical block 1
>    (the second sector of the hard disk) (see Section 5.3.1). For a
>    diskette (floppy) drive, a partition is defined to be the entire media=
.
>    A System Partition can reside on any media that is supported by EFI
>    Boot Services."
>
>
> > I have a feeling that simply Macs
> > tested by you does not like floppy images. If you create regular HDD
> > images then probably everything will work.
>
> It was grub-mkrescue which created that floppy image by mformat
> and submits it to xorriso as EFI partition.
>
> My questions were whether the partition entry is necessary (Vladimir
> expects that it is not), and whether an MBR signature and the other
> fields in block 0 are needed, which mformat creates without option -k
> (Vladimir's answer was less firm).
>
> I am now proposing to Guix to use my script-in-the middle
>
>
> https://dev.lovelyhq.com/libburnia/libisoburn/raw/master/frontend/grub-mk=
rescue-sed.sh
>
> which is submitted to grub-mkrescue by option --xorriso=3D.
>
> Its main purpose is to achieve other partition layouts with mountable
> ISO partition. Meanwhile it learned how to zeroize the partition table
> in the EFI partition and, if desired additionally, to zeroize the MBR
> signature of the partition.
>
> Be invited to try with a BIOS and EFI enabled GRUB configuration:
>
>   wget
> https://dev.lovelyhq.com/libburnia/libisoburn/raw/master/frontend/grub-mk=
rescue-sed.sh
>   chmod u+x grub-mkrescue-sed.sh
>
>   export MKRESCUE_SED_MODE=3Dmbr_hfs
>   export MKRESCUE_SED_IN_EFI_NO_PT=3Dyes
>
>   grub-mkrescue --xorriso=3D./grub-mkrescue-sed.sh \
>                 -iso_mbr_part_type 0x83 -partition_offset 16 \
>                 ...your usual options to grub-mkrescue...
>
> (  export MKRESCUE_SED_DEBUG=3Dyes
>  would let the script print input xorriso arguments and the arguments
>  which it actually hands over to xorriso.)
>
> The result has this partition layout:
>
>   $ /sbin/fdisk -l output.iso
>   ...
>   Disklabel type: dos
>   ...
>   Device      Boot Start   End Sectors  Size Id Type
>   output.iso1 *       64 28695   28632   14M 83 Linux
>   output.iso2      28696 34455    5760  2.8M ef EFI (FAT-12/16/32)
>
> Advantages in my eyes are:
>
> - No GPT backup which will be misplaced on USB stick after dd.
>   (Linux and partition editors complain.)
>
> - Mountable ISO partition with non-zero partition start for pleasing
>   partition editors and  being able to claim partition 2 as part of the
>   filesystem range of the base device ISO:
>      $ expr $(/sbin/isosize /dev/sdc) / 512
>      34456
>      $ expr $(/sbin/isosize /dev/sdc1) / 512
>      28632
>   This maintains the property of the original grub-mkrescue GPT layout,
>   that an ISO image on a USB stick or DVD+RW still can tell its original
>   size for checksumming.
>
> - It is supposed to boot on Florian's Macbook because of no partition tab=
le
>   in the EFI partition. (I'm not sure whether Florian aready tested it.
>   Our test results are from byte hacking experiments on a vanilla Guix
> ISO.)
>
>
> Have a nice day :)
>
> Thomas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000035bfa50587c7f4a2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">There is an easy way to check if -k can be used always: h=
ave a look at windows install CD/DVD. If it doesn&#39;t have partion table =
then we can drop it as well.</div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">On Thu, 25 Apr 2019, 18:16 Thomas Schmitt, &l=
t;<a href=3D"mailto:scdbackup@gmx.net">scdbackup@gmx.net</a>&gt; wrote:<br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
Daniel Kiper wrote:<br>
&gt; How do you create USB stick from ISO image?<br>
<br>
By plain copy to the base device, as usual for a grub-mkrescue ISO.<br>
Like<br>
<br>
=C2=A0 dd if=3Dimage of=3Dusb_stick<br>
<br>
<br>
&gt; Have you tried latest Guix image?<br>
<br>
Florian builds Guix ISOs locally. So i assume that it was newest Guix.<br>
Nevertheless, the problem is clearly not in Guix content but in the<br>
Start LBA 0 of the partition table entry inside the EFI partition image.<br=
>
<br>
<br>
&gt; Numbers here and in another email suggest that this is a floppy image.=
<br>
&gt; And floppy images do not have MBR. They have something called boot<br>
&gt; sector which is a bit different thing.<br>
<br>
Yes. It already has been pointed out to me privately that it should<br>
rather be called a &quot;VBR&quot;.<br>
But EFI specs talk of &quot;MBR&quot; in the System Partition. So i am in g=
ood<br>
company. As mathematician i always agree to &quot;If it walks like a duck .=
..&quot;.<br>
<br>
UEFI 2.4, 12.3.1 &quot;System Partition&quot;<br>
<br>
=C2=A0 &quot;A System Partition supports backward compatibility with legacy=
 systems<br>
=C2=A0 =C2=A0by reserving the first block (sector) of the partition for com=
patibility<br>
=C2=A0 =C2=A0code. On legacy systems, the first block (sector) of a partiti=
on is<br>
=C2=A0 =C2=A0loaded into memory and execution is transferred to this code.<=
br>
=C2=A0 =C2=A0EFI firmware does not execute the code in the MBR. The EFI fir=
mware<br>
=C2=A0 =C2=A0contains knowledge about the partition structure of various de=
vices,<br>
=C2=A0 =C2=A0and can understand legacy MBR, GPT, and =E2=80=9CEl Torito.=E2=
=80=9D&quot;<br>
<br>
(The description of BIOS loading partition boot code is wrong. It is a<br>
=C2=A0class of device MBRs which contain code to chainload partition boot c=
ode.<br>
=C2=A0I guess, GRUB has such an MBR variant in its collection, too.)<br>
<br>
The last sentence might mean that EFI shall support extended MBR partitions=
.<br>
I doubt that it is an invitation to support a tree of partition tables with=
<br>
arbitrary tree width.<br>
I also doubt that the author had a mental relapse to the MBR of the device,=
<br>
which is mentioned in the paragraph before the one above.<br>
<br>
=C2=A0 &quot;A System Partition is a partition in the conventional sense of=
 a<br>
=C2=A0 =C2=A0partition on a legacy system. For a hard disk, a partition is =
a<br>
=C2=A0 =C2=A0contiguous grouping of sectors on the disk where the starting =
sector<br>
=C2=A0 =C2=A0and size are defined by the Master Boot Record (MBR), which re=
sides<br>
=C2=A0 =C2=A0on LBA 0 (i.e., the first sector of the hard disk) (see Sectio=
n 5.2),<br>
=C2=A0 =C2=A0or the GUID Partition Table (GPT), which resides on logical bl=
ock 1<br>
=C2=A0 =C2=A0(the second sector of the hard disk) (see Section 5.3.1). For =
a<br>
=C2=A0 =C2=A0diskette (floppy) drive, a partition is defined to be the enti=
re media.<br>
=C2=A0 =C2=A0A System Partition can reside on any media that is supported b=
y EFI<br>
=C2=A0 =C2=A0Boot Services.&quot;<br>
<br>
<br>
&gt; I have a feeling that simply Macs<br>
&gt; tested by you does not like floppy images. If you create regular HDD<b=
r>
&gt; images then probably everything will work.<br>
<br>
It was grub-mkrescue which created that floppy image by mformat<br>
and submits it to xorriso as EFI partition.<br>
<br>
My questions were whether the partition entry is necessary (Vladimir<br>
expects that it is not), and whether an MBR signature and the other<br>
fields in block 0 are needed, which mformat creates without option -k<br>
(Vladimir&#39;s answer was less firm).<br>
<br>
I am now proposing to Guix to use my script-in-the middle<br>
<br>
=C2=A0 <a href=3D"https://dev.lovelyhq.com/libburnia/libisoburn/raw/master/=
frontend/grub-mkrescue-sed.sh" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">https://dev.lovelyhq.com/libburnia/libisoburn/raw/master/frontend/grub-=
mkrescue-sed.sh</a><br>
<br>
which is submitted to grub-mkrescue by option --xorriso=3D.<br>
<br>
Its main purpose is to achieve other partition layouts with mountable<br>
ISO partition. Meanwhile it learned how to zeroize the partition table<br>
in the EFI partition and, if desired additionally, to zeroize the MBR<br>
signature of the partition.<br>
<br>
Be invited to try with a BIOS and EFI enabled GRUB configuration:<br>
<br>
=C2=A0 wget <a href=3D"https://dev.lovelyhq.com/libburnia/libisoburn/raw/ma=
ster/frontend/grub-mkrescue-sed.sh" rel=3D"noreferrer noreferrer" target=3D=
"_blank">https://dev.lovelyhq.com/libburnia/libisoburn/raw/master/frontend/=
grub-mkrescue-sed.sh</a><br>
=C2=A0 chmod u+x grub-mkrescue-sed.sh<br>
<br>
=C2=A0 export MKRESCUE_SED_MODE=3Dmbr_hfs<br>
=C2=A0 export MKRESCUE_SED_IN_EFI_NO_PT=3Dyes<br>
<br>
=C2=A0 grub-mkrescue --xorriso=3D./grub-mkrescue-sed.sh \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -iso_mbr_part_type =
0x83 -partition_offset 16 \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ...your usual optio=
ns to grub-mkrescue...<br>
<br>
(=C2=A0 export MKRESCUE_SED_DEBUG=3Dyes<br>
=C2=A0would let the script print input xorriso arguments and the arguments<=
br>
=C2=A0which it actually hands over to xorriso.)<br>
<br>
The result has this partition layout:<br>
<br>
=C2=A0 $ /sbin/fdisk -l output.iso<br>
=C2=A0 ...<br>
=C2=A0 Disklabel type: dos<br>
=C2=A0 ...<br>
=C2=A0 Device=C2=A0 =C2=A0 =C2=A0 Boot Start=C2=A0 =C2=A0End Sectors=C2=A0 =
Size Id Type<br>
=C2=A0 output.iso1 *=C2=A0 =C2=A0 =C2=A0 =C2=A064 28695=C2=A0 =C2=A028632=
=C2=A0 =C2=A014M 83 Linux<br>
=C2=A0 output.iso2=C2=A0 =C2=A0 =C2=A0 28696 34455=C2=A0 =C2=A0 5760=C2=A0 =
2.8M ef EFI (FAT-12/16/32)<br>
<br>
Advantages in my eyes are:<br>
<br>
- No GPT backup which will be misplaced on USB stick after dd.<br>
=C2=A0 (Linux and partition editors complain.)<br>
<br>
- Mountable ISO partition with non-zero partition start for pleasing<br>
=C2=A0 partition editors and=C2=A0 being able to claim partition 2 as part =
of the<br>
=C2=A0 filesystem range of the base device ISO:<br>
=C2=A0 =C2=A0 =C2=A0$ expr $(/sbin/isosize /dev/sdc) / 512<br>
=C2=A0 =C2=A0 =C2=A034456<br>
=C2=A0 =C2=A0 =C2=A0$ expr $(/sbin/isosize /dev/sdc1) / 512<br>
=C2=A0 =C2=A0 =C2=A028632<br>
=C2=A0 This maintains the property of the original grub-mkrescue GPT layout=
,<br>
=C2=A0 that an ISO image on a USB stick or DVD+RW still can tell its origin=
al<br>
=C2=A0 size for checksumming.<br>
<br>
- It is supposed to boot on Florian&#39;s Macbook because of no partition t=
able<br>
=C2=A0 in the EFI partition. (I&#39;m not sure whether Florian aready teste=
d it.<br>
=C2=A0 Our test results are from byte hacking experiments on a vanilla Guix=
 ISO.)<br>
<br>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000035bfa50587c7f4a2--

