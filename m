Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hYhbz-0001bg-3M
	for mharc-grub-devel@gnu.org; Wed, 05 Jun 2019 21:54:39 -0400
Received: from eggs.gnu.org ([209.51.188.92]:44490)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sonnie.hook@gmail.com>) id 1hYhbv-0001bW-Qe
	for grub-devel@gnu.org; Wed, 05 Jun 2019 21:54:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sonnie.hook@gmail.com>) id 1hYhbt-0008MS-O7
	for grub-devel@gnu.org; Wed, 05 Jun 2019 21:54:35 -0400
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531]:43800)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sonnie.hook@gmail.com>)
	id 1hYhbt-0008JC-BQ
	for grub-devel@gnu.org; Wed, 05 Jun 2019 21:54:33 -0400
Received: by mail-ed1-x531.google.com with SMTP id w33so817722edb.10
	for <grub-devel@gnu.org>; Wed, 05 Jun 2019 18:54:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=wSJyqpGmQ/hpbSeckeU6cahBoiQOvVnho0bLr3RuC5M=;
	b=V7dxG8A44bfQ8Py2EZWJ71WXoahd70NoZics1NmLIYGCH59jSOBNG/eFYrxGFkM5YY
	gadFDlni42qh2Eo2Qqq9Ri7rdBCx/t6xtwaHiWHapOaYny/mM/5P4h+PADj6RpJcEzzf
	n8P8/th66+KbocoZKHzs5l7tQU0U08SnEzmZnUVOFvraUYYdmcmuy6gCC/WeBeKpLxw7
	6J2gcSQFOEA5Ce/HuwQVlqFKzFatdCgwRp5FnWgYor1cvFB9IXa1fcXsDyRQkRQoprE3
	Z9AgL27ChHenkwWXNqh7IA+MBB0qRFMKurY8w5tC8ml2h2jA+dARjEwiIv9IkFk4txBt
	b0CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=wSJyqpGmQ/hpbSeckeU6cahBoiQOvVnho0bLr3RuC5M=;
	b=JI3U/UDEpW9rgFT9q+LA/lJnD4ODZ6FG4fd1PHz+H9/k49552ZBDtPh5GLY4IFdSG9
	TVkpszuNV1oL3sp2Va/H9v7jXfOFFpZRWkYjkC5lP1lTrAJ/pTPdvUsvp3ZfrJyHBIzy
	p7OmeTzXm8jp/NTDybGF1d9oj3cCgxDDxH/es/UH6gEXsgAh3+WUg7PE/EgkemQOM19U
	NA9O9CbfaRxExeju05IPJdLe4X7o0V1ltz1my85dyZehj/bEvjjm2TByY1qByFEbpx1I
	1uzcu5tcTvkInmv1jIhAYr2AeD0PJfDqi+DfNNqR6JgU19UHfdxA/+/JGt0I32ll1WBM
	q1LA==
X-Gm-Message-State: APjAAAVGvTPCTu2I/RMMGuUBWK7CkmAu5/WOgxxwmJjuIaQfF0/pjskT
	eCnXR7dl6VOC4gjaWWgLoJRI9IQi2D8t0zbjmUo=
X-Google-Smtp-Source: APXvYqw04KBfcyfs143jHBUkImJrVjzZVoMH8CyzqrzRIVlOVsG09Olir3d3s5EbiuR9JvWCJN605BQmqm32bpNP84s=
X-Received: by 2002:a17:906:3e92:: with SMTP id
	a18mr22001250ejj.170.1559786070982; 
	Wed, 05 Jun 2019 18:54:30 -0700 (PDT)
MIME-Version: 1.0
References: <CAKKxTjRbopVHF+EzdLEgAg83gmD6ocAbm8-aLeiOqp6FnmXmMw@mail.gmail.com>
	<046A79BF-2D4C-4310-90D6-8BF6691AA325@oracle.com>
In-Reply-To: <046A79BF-2D4C-4310-90D6-8BF6691AA325@oracle.com>
From: Sonnie Hook <sonnie.hook@gmail.com>
Date: Thu, 6 Jun 2019 09:54:19 +0800
Message-ID: <CAKKxTjQcHCWveT2ST-o1sRNGOUEh1Jn3UBZuBgfSOrYk1nZTPw@mail.gmail.com>
Subject: Re: Summary: GRUB installed but boot failed on Fujitsu M10-4
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000afc710058a9dfedc"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::531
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
X-List-Received-Date: Thu, 06 Jun 2019 01:54:37 -0000

--000000000000afc710058a9dfedc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

{0} ok probe-scsi-all
/pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/storage@1
  Unit 0   Removable Read Only device    SlimtypeDVD A  DS8ACSH  LC21

/pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/hub@2/storage@1
  Unit 0   Removable Disk     Generic Flash Disk      8.07

/pci@8000/pci@4/pci@0/pci@0/scsi@0

FCode Version 1.00.56, MPT Version 2.00, Firmware Version 17.00.00.00

Target c
  Unit 0   Encl Serv device   FUJITSU  BBEXP            0d32
  SASAddress 500000e0e0717bbd  PhyNum 14
Target 11e Volume 0
  Unit 0   Disk   LSI      Logical Volume   3000    1169920000 Blocks, 598
GB
  VolumeDeviceName 34a35f670ae4a0d9  VolumeWWID 04a35f670ae4a0d9

{0} ok " /pci@8000/pci@4/pci@0/pci@0/scsi@0 select-dev
{0} ok .properties
Not at a device tree node. Use 'dev <device-pathname>'.
{0} ok dev /pci@8000/pci@4/pci@0/pci@0/scsi@0
{0} ok .properties
assigned-addresses       81030010 00000000 00000000 00000000 00000100
                         83030014 00000001 00000000 00000000 00010000
                         8303001c 00000001 00040000 00000000 00040000
                         82030030 00000000 00200000 00000000 00100000
firmware-version         17.00.00.00
mpt-version              2.00
local-wwid               50 00 00 e0 e0 47 49 18
compatible               pciex10cf,87
                         pci10cf,87
                         pciex1000,87
                         pci1000,87
model                    LSI,2308_2
reg                      00030000 00000000 00000000 00000000 00000000
                         01030010 00000000 00000000 00000000 00000100
                         03030014 00000000 00000000 00000000 00010000
                         0303001c 00000000 00000000 00000000 00040000
                         02030030 00000000 00000000 00000000 00100000
version                  1.00.56
wide                     00000010
device_type              scsi-sas
name                     scsi
#address-cells           00000004
port-type                PCIE-Endpoint
interrupts               00000001
cache-line-size          00000010
class-code               00010700
subsystem-id             0000177f
subsystem-vendor-id      000010cf
revision-id              00000005
device-id                00000087
vendor-id                00001000

{0} ok " c,0" decode-unit encode-unit type
c,0
{0} ok " 11e,0" decode-unit encode-unit type
11e,0

Eric Snowberg <eric.snowberg@oracle.com> =E4=BA=8E2019=E5=B9=B46=E6=9C=886=
=E6=97=A5=E5=91=A8=E5=9B=9B =E4=B8=8A=E5=8D=881:30=E5=86=99=E9=81=93=EF=BC=
=9A

>
> > On Jun 5, 2019, at 9:42 AM, Sonnie Hook <sonnie.hook@gmail.com> wrote:
> >
> > This is an Fujitsu M10-4 machine.
>
> It could be we are not enumerating the disk correctly. What kind of HBA i=
s
> in this system?
>
> > DVD drive is installed on rear USB. Flash disk is installed on front US=
B.
> >
> > cdrom is an alias of /pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/storage@=
1
> /disk
> >
> > When booting from cdrom, the first lines are pasted below. I'm not sure
> if this is a problem:
> > [    1.265722] pci_sun4v: pci_iotsb_conf failed error: 6
> > [    1.265754] pci_sun4v: Error creating ATU IOTSB
> > [    1.265760] pci_sun4v: ATU init failed, err=3D6
> > [    1.285642] pci_sun4v: pci_iotsb_conf failed error: 6
> > [    1.285672] pci_sun4v: Error creating ATU IOTSB
> > [    1.285676] pci_sun4v: ATU init failed, err=3D6
> > [    1.306054] pci_sun4v: pci_iotsb_conf failed error: 6
> > [    1.306085] pci_sun4v: Error creating ATU IOTSB
> > [    1.306090] pci_sun4v: ATU init failed, err=3D6
> > [    1.326480] pci_sun4v: pci_iotsb_conf failed error: 6
> > [    1.326512] pci_sun4v: Error creating ATU IOTSB
> > [    1.326517] pci_sun4v: ATU init failed, err=3D6
> >
> > The whole installation procedure is fine. After installing GRUB on
> /dev/sda1, I entered a shell and installed GRUB on /dev/sdb1 manually.
> Below are some outputs of commands that might help.
> >
> > # archdetect
> > sparc64/sun4v_gpt
>
> >
> > # partmap /dev/sda
> > gpt
> >
> > # parted /dev/sda print
> > Model: LSI Logical Volume (scsi)
> > Disk /dev/sda: 599GB
> > Sector size (logical/physical): 512B/4096B
> > Partition Table: gpt
> > Disk Flags:
> >
> > Number  Start   End     Size    File system     Name  Flags
> >  1      1049kB  10.5MB  9437kB                     bios_grub
> >  2      10.5MB  533GB   533GB   ext4
> >  3      533GB   599GB   66.4GB  linux-swap(v1)
> >
> > # parted /dev/sdb print
> > Model: Generic Flash Disk (scsi)
> > Disk /dev/sdb: 8179MB
> > Sector size (logical/physical): 512B/512B
> > Partition Table: gpt
> > Disk Flags:
> >
> > Number  Start   End     Size    File system  Name  Flags
> >  1      1049kB  30.4MB  29.4MB  ntfs               bios_grub
> >
> > # mount -o bind /dev /target/dev
> > # mount -o bind /proc /target/proc
> > # mount -o bind /sys /target/sys
> > # chroot /target
> >
> > # grub-ofpathname /dev/sda1
> > /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a
> > # grub-ofpathname /dev/sdb1
> > /pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/disk@0,0:a
> >
> > # grub-install --force-extra-removable "/dev/sdb"
> > Installing for sparc64-ieee1275 platform.
> > Installation finished. No error reported.
> >
> > -------
> >
> > {0} ok cd /packages/disk-label
> > {0} ok .properties
> > gpt
> > supported-labels      gpt
> > sun
> > mbr
> > name  disk-label
> >
> > {0} ok boot /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a
> > Boot device: /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a  File and
> args:
> >
> > Can't open boot device
>
> To find out, at this point in OBP, issue a probe-scsi-all
>
> {0} probe-scsi-all
>
> Please post the results.  It should return something like this:
>
> /pci@308/pci@1/usb@0/hub@5/device@4/storage@1
>   Unit 0   Removable Disk     ATA     TUSB9261
>
> /pci@306/pci@1/LSI,mrsas@0
> Target 0
>   Unit 0   Disk   LSI      MR9361-8i        4.23    Capacity 2994 GB
>
> Select the HBA containing the disk.  In my system it would be:
>
> {0} =E2=80=9C /pci@306/pci@1/LSI,mrsas@0=E2=80=9D select-dev
>
> (make sure to add a space after the first =E2=80=9C above)
>
> Now issue the .properties command to display the HBA information.
> {0} .properties
>
> Please post the results.
>
> Now lets see how your HBA enumerates disks, take the Target and the Unit
> returned from probe-scsi-all and use it with the decode-unit command.
> "<target>, <unit>=E2=80=9D decode-unit.  In my system these are both 0.
>
> {0} =E2=80=9C 0,0=E2=80=9D decode-unit encode-unit type
>
> (make sure to add a space after the first =E2=80=9C above)
>
> This will return the true canonical name for the disk. Please post the
> results for this as well.
>
>
>
>
>

--000000000000afc710058a9dfedc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">{0} ok probe-scsi-all<br>/pci@8000/pci@4/pci@0/pci@1/pci@0=
/usb@4,1/storage@1<br>=C2=A0 Unit 0 =C2=A0 Removable Read Only device =C2=
=A0 =C2=A0SlimtypeDVD A =C2=A0DS8ACSH =C2=A0LC21<br><br>/pci@8000/pci@4/pci=
@0/pci@1/pci@0/usb@4,1/hub@2/storage@1<br>=C2=A0 Unit 0 =C2=A0 Removable Di=
sk =C2=A0 =C2=A0 Generic Flash Disk =C2=A0 =C2=A0 =C2=A08.07<br><br>/pci@80=
00/pci@4/pci@0/pci@0/scsi@0<br><br>FCode Version 1.00.56, MPT Version 2.00,=
 Firmware Version 17.00.00.00<br><br>Target c <br>=C2=A0 Unit 0 =C2=A0 Encl=
 Serv device =C2=A0 FUJITSU =C2=A0BBEXP =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A00d32<br>=C2=A0 SASAddress 500000e0e0717bbd =C2=A0PhyNum 14 <br>Target=
 11e Volume 0 <br>=C2=A0 Unit 0 =C2=A0 Disk =C2=A0 LSI =C2=A0 =C2=A0 =C2=A0=
Logical Volume =C2=A0 3000 =C2=A0 =C2=A01169920000 Blocks, 598 GB<br>=C2=A0=
 VolumeDeviceName 34a35f670ae4a0d9 =C2=A0VolumeWWID 04a35f670ae4a0d9<br><br=
>{0} ok &quot; /pci@8000/pci@4/pci@0/pci@0/scsi@0 select-dev =C2=A0<br>{0} =
ok .properties =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0<br>Not a=
t a device tree node. Use &#39;dev &lt;device-pathname&gt;&#39;.<br>{0} ok =
dev /pci@8000/pci@4/pci@0/pci@0/scsi@0<br>{0} ok .properties =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 <br>assigned-addresses =C2=A0 =C2=A0 =C2=A0 81030010 00000000 00000000 =
00000000 00000100 <br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A083030014 00000001 00000000 00000000 0=
0010000 <br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A08303001c 00000001 00040000 00000000 00040000 <br=
>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A082030030 00000000 00200000 00000000 00100000 <br>firmware-=
version =C2=A0 =C2=A0 =C2=A0 =C2=A0 17.00.00.00<br>mpt-version =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A02.00<br>local-wwid =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 50 00 00 e0 e0 47 49 18 <br>compatible =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pciex10cf,87<br>=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0pci10cf,87<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pciex1000,87<br>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pci1000,8=
7<br>model =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0LSI,2308_2<br>reg =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A000030000 00000000 00000000 00000000 00000000 <br=
>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A001030010 00000000 00000000 00000000 00000100 <br>=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A003030014 00000000 00000000 00000000 00010000 <br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A00303001c 00000000 00000000 00000000 00040000 <br>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0020300=
30 00000000 00000000 00000000 00100000 <br>version =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A01.00.56<br>wide =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 00000010 <br>device_type =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0scsi-sas<br>name =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 scsi<br>#addres=
s-cells =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 00000004 <br>port-type =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0PCIE-Endpoint<br>interrupts=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 00000001 <br>cache-line-s=
ize =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A000000010 <br>class-code =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 00010700 <br>subsystem-id =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0000177f <br>subsystem-vendor-id =C2=A0 =C2=A0=
 =C2=A0000010cf <br>revision-id =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A000000005 <br>device-id =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A000000087 <br>vendor-id =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A000001000 <br><br>{0} ok &quot; c,0&quot; decode-unit encode-un=
it type =C2=A0<br>c,0<br>{0} ok &quot; 11e,0&quot; decode-unit encode-unit =
type <br>11e,0<br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracle.=
com">eric.snowberg@oracle.com</a>&gt; =E4=BA=8E2019=E5=B9=B46=E6=9C=886=E6=
=97=A5=E5=91=A8=E5=9B=9B =E4=B8=8A=E5=8D=881:30=E5=86=99=E9=81=93=EF=BC=9A<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex"><br>
&gt; On Jun 5, 2019, at 9:42 AM, Sonnie Hook &lt;<a href=3D"mailto:sonnie.h=
ook@gmail.com" target=3D"_blank">sonnie.hook@gmail.com</a>&gt; wrote:<br>
&gt; <br>
&gt; This is an Fujitsu M10-4 machine.<br>
<br>
It could be we are not enumerating the disk correctly. What kind of HBA is =
in this system? <br>
<br>
&gt; DVD drive is installed on rear USB. Flash disk is installed on front U=
SB.<br>
&gt; <br>
&gt; cdrom is an alias of /pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/storage=
@1/disk<br>
&gt; <br>
&gt; When booting from cdrom, the first lines are pasted below. I&#39;m not=
 sure if this is a problem:<br>
&gt; [=C2=A0 =C2=A0 1.265722] pci_sun4v: pci_iotsb_conf failed error: 6<br>
&gt; [=C2=A0 =C2=A0 1.265754] pci_sun4v: Error creating ATU IOTSB<br>
&gt; [=C2=A0 =C2=A0 1.265760] pci_sun4v: ATU init failed, err=3D6<br>
&gt; [=C2=A0 =C2=A0 1.285642] pci_sun4v: pci_iotsb_conf failed error: 6<br>
&gt; [=C2=A0 =C2=A0 1.285672] pci_sun4v: Error creating ATU IOTSB<br>
&gt; [=C2=A0 =C2=A0 1.285676] pci_sun4v: ATU init failed, err=3D6<br>
&gt; [=C2=A0 =C2=A0 1.306054] pci_sun4v: pci_iotsb_conf failed error: 6<br>
&gt; [=C2=A0 =C2=A0 1.306085] pci_sun4v: Error creating ATU IOTSB<br>
&gt; [=C2=A0 =C2=A0 1.306090] pci_sun4v: ATU init failed, err=3D6<br>
&gt; [=C2=A0 =C2=A0 1.326480] pci_sun4v: pci_iotsb_conf failed error: 6<br>
&gt; [=C2=A0 =C2=A0 1.326512] pci_sun4v: Error creating ATU IOTSB<br>
&gt; [=C2=A0 =C2=A0 1.326517] pci_sun4v: ATU init failed, err=3D6<br>
&gt; <br>
&gt; The whole installation procedure is fine. After installing GRUB on /de=
v/sda1, I entered a shell and installed GRUB on /dev/sdb1 manually. Below a=
re some outputs of commands that might help.<br>
&gt; <br>
&gt; # archdetect<br>
&gt; sparc64/sun4v_gpt=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0<br>
&gt; <br>
&gt; # partmap /dev/sda<br>
&gt; gpt<br>
&gt; <br>
&gt; # parted /dev/sda print <br>
&gt; Model: LSI Logical Volume (scsi) <br>
&gt; Disk /dev/sda: 599GB <br>
&gt; Sector size (logical/physical): 512B/4096B<br>
&gt; Partition Table: gpt <br>
&gt; Disk Flags: <br>
&gt; <br>
&gt; Number=C2=A0 Start=C2=A0 =C2=A0End=C2=A0 =C2=A0 =C2=A0Size=C2=A0 =C2=
=A0 File system=C2=A0 =C2=A0 =C2=A0Name=C2=A0 Flags<br>
&gt;=C2=A0 1=C2=A0 =C2=A0 =C2=A0 1049kB=C2=A0 10.5MB=C2=A0 9437kB=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bios_grub=
<br>
&gt;=C2=A0 2=C2=A0 =C2=A0 =C2=A0 10.5MB=C2=A0 533GB=C2=A0 =C2=A0533GB=C2=A0=
 =C2=A0ext4<br>
&gt;=C2=A0 3=C2=A0 =C2=A0 =C2=A0 533GB=C2=A0 =C2=A0599GB=C2=A0 =C2=A066.4GB=
=C2=A0 linux-swap(v1)<br>
&gt; <br>
&gt; # parted /dev/sdb print<br>
&gt; Model: Generic Flash Disk (scsi)<br>
&gt; Disk /dev/sdb: 8179MB<br>
&gt; Sector size (logical/physical): 512B/512B<br>
&gt; Partition Table: gpt<br>
&gt; Disk Flags: <br>
&gt; <br>
&gt; Number=C2=A0 Start=C2=A0 =C2=A0End=C2=A0 =C2=A0 =C2=A0Size=C2=A0 =C2=
=A0 File system=C2=A0 Name=C2=A0 Flags<br>
&gt;=C2=A0 1=C2=A0 =C2=A0 =C2=A0 1049kB=C2=A0 30.4MB=C2=A0 29.4MB=C2=A0 ntf=
s=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bios_grub<br>
&gt;=C2=A0 <br>
&gt; # mount -o bind /dev /target/dev<br>
&gt; # mount -o bind /proc /target/proc<br>
&gt; # mount -o bind /sys /target/sys<br>
&gt; # chroot /target<br>
&gt; <br>
&gt; # grub-ofpathname /dev/sda1<br>
&gt; /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a<br>
&gt; # grub-ofpathname /dev/sdb1<br>
&gt; /pci@8000/pci@4/pci@0/pci@1/pci@0/usb@4,1/disk@0,0:a<br>
&gt; <br>
&gt; # grub-install --force-extra-removable &quot;/dev/sdb&quot;<br>
&gt; Installing for sparc64-ieee1275 platform.<br>
&gt; Installation finished. No error reported.<br>
&gt; <br>
&gt; -------<br>
&gt; <br>
&gt; {0} ok cd /packages/disk-label<br>
&gt; {0} ok .properties<br>
&gt; gpt<br>
&gt; supported-labels=C2=A0 =C2=A0 =C2=A0 gpt<br>
&gt; sun<br>
&gt; mbr<br>
&gt; name=C2=A0 disk-label<br>
&gt; <br>
&gt; {0} ok boot /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a<br>
&gt; Boot device: /pci@8000/pci@4/pci@0/pci@0/scsi@0/disk@w0,0:a=C2=A0 File=
 and args: <br>
&gt; <br>
&gt; Can&#39;t open boot device<br>
<br>
To find out, at this point in OBP, issue a probe-scsi-all<br>
<br>
{0} probe-scsi-all<br>
<br>
Please post the results.=C2=A0 It should return something like this:<br>
<br>
/pci@308/pci@1/usb@0/hub@5/device@4/storage@1<br>
=C2=A0 Unit 0=C2=A0 =C2=A0Removable Disk=C2=A0 =C2=A0 =C2=A0ATA=C2=A0 =C2=
=A0 =C2=A0TUSB9261<br>
<br>
/pci@306/pci@1/LSI,mrsas@0<br>
Target 0<br>
=C2=A0 Unit 0=C2=A0 =C2=A0Disk=C2=A0 =C2=A0LSI=C2=A0 =C2=A0 =C2=A0 MR9361-8=
i=C2=A0 =C2=A0 =C2=A0 =C2=A0 4.23=C2=A0 =C2=A0 Capacity 2994 GB<br>
<br>
Select the HBA containing the disk.=C2=A0 In my system it would be: <br>
<br>
{0} =E2=80=9C /pci@306/pci@1/LSI,mrsas@0=E2=80=9D select-dev<br>
<br>
(make sure to add a space after the first =E2=80=9C above)<br>
<br>
Now issue the .properties command to display the HBA information.<br>
{0} .properties<br>
<br>
Please post the results.<br>
<br>
Now lets see how your HBA enumerates disks, take the Target and the Unit re=
turned from probe-scsi-all and use it with the decode-unit command.=C2=A0 &=
quot;&lt;target&gt;, &lt;unit&gt;=E2=80=9D decode-unit.=C2=A0 In my system =
these are both 0.<br>
<br>
{0} =E2=80=9C 0,0=E2=80=9D decode-unit encode-unit type<br>
<br>
(make sure to add a space after the first =E2=80=9C above)<br>
<br>
This will return the true canonical name for the disk. Please post the resu=
lts for this as well.<br>
<br>
<br>
<br>
<br>
</blockquote></div>

--000000000000afc710058a9dfedc--

