Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z6Fs7-0001fe-6r
	for mharc-grub-devel@gnu.org; Sat, 20 Jun 2015 06:19:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37781)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z6Fs3-0001fH-7k
	for grub-devel@gnu.org; Sat, 20 Jun 2015 06:19:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z6Fs0-0000Nh-Gv
	for grub-devel@gnu.org; Sat, 20 Jun 2015 06:19:31 -0400
Received: from mail-wg0-x231.google.com ([2a00:1450:400c:c00::231]:36784)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z6Fs0-0000Mw-1v
	for grub-devel@gnu.org; Sat, 20 Jun 2015 06:19:28 -0400
Received: by wguu7 with SMTP id u7so34428534wgu.3
	for <grub-devel@gnu.org>; Sat, 20 Jun 2015 03:19:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=WVPefLofD0y4+0KxQl2sweSME4uzTDKEC4z1zO2ZGx8=;
	b=FVi4fF+1FWIKDo2XoXyqmo+Vo9LAlsXgs2S4YQ7coAnQ4ojoQKd9nhrzqd81Tdzfaz
	7TVmw1NqjfAE9yBS2YONT/h26u638v95INXs5rtnrDYmTFJsSbnSZPO6vbB4+XxIj53g
	ym51XIpzdy2keFHUFrJ888dxVJ8XSaJXUq/Py60UcTZmi7MkaiUphg8zpfEHtGYM0BgP
	YGzNH/IHJxnj2a0AUV8+cnFUf9mQGosEpFq4o+CmtGKkdGzbqOS/FXP2GYtiw5of9DGH
	45eL79RGEZnPvvtZxiskTG3D+lvSt/vDYsf6urXqrNaHMZD+mFKAS7jRrpxMJSDOkzQ4
	mdTg==
MIME-Version: 1.0
X-Received: by 10.194.82.38 with SMTP id f6mr20520751wjy.16.1434795566913;
	Sat, 20 Jun 2015 03:19:26 -0700 (PDT)
Received: by 10.27.175.106 with HTTP; Sat, 20 Jun 2015 03:19:26 -0700 (PDT)
Received: by 10.27.175.106 with HTTP; Sat, 20 Jun 2015 03:19:26 -0700 (PDT)
In-Reply-To: <20150620101647.GA5671@hobo.lan>
References: <1433672686-774-1-git-send-email-rosslagerwall@gmail.com>
	<20150608195144.69ed708c@opensuse.site>
	<20150608173106.GA9456@hobo.lan>
	<20150608205048.6f36750a@opensuse.site>
	<20150608182512.GA10375@hobo.lan>
	<20150608220117.5d8ce61e@opensuse.site>
	<20150620101647.GA5671@hobo.lan>
Date: Sat, 20 Jun 2015 12:19:26 +0200
Message-ID: <CAEaD8JNnxucOgQXQWV=Vdx+6DjxL0uahk7LALE6zGHBCED4-Cg@mail.gmail.com>
Subject: Re: [PATCH] core/partmap: Add El Torito boot catalog parsing
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bf0bfc2175f3c0518f060c1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::231
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 20 Jun 2015 10:19:34 -0000

--047d7bf0bfc2175f3c0518f060c1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I agree with Andrei. El torito catalog contains bootable binaries. The fact
that this binary follows FAT format is purely tangential and we should not
put additional files there or access it either
Le 20 juin 2015 13:17, "Ross Lagerwall" <rosslagerwall@gmail.com> a =C3=A9c=
rit :

> On Mon, Jun 08, 2015 at 10:01:17PM +0300, Andrei Borzenkov wrote:
> > =D0=92 Mon, 8 Jun 2015 19:25:12 +0100
> > Ross Lagerwall <rosslagerwall@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82=
:
> >
> > > On Mon, Jun 08, 2015 at 08:50:48PM +0300, Andrei Borzenkov wrote:
> > > > =D0=92 Mon, 8 Jun 2015 18:31:06 +0100
> > > > Ross Lagerwall <rosslagerwall@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > > >
> > > > > On Mon, Jun 08, 2015 at 07:51:44PM +0300, Andrei Borzenkov wrote:
> > > > > > =D0=92 Sun,  7 Jun 2015 11:24:46 +0100
> > > > > > Ross Lagerwall <rosslagerwall@gmail.com> =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:
> > > > > >
> > > > > > > Add a module, part_eltorito, to allow parsing of the El Torit=
o
> boot
> > > > > > > catalog into partitions. This follows the El Torito Bootable
> CD-ROM
> > > > > > > Format Specification Version 1.0 and the UEFI Specification
> 2.5.
> > > > > > > In cases where the specification is unclear, the code follows
> the UEFI
> > > > > > > reference implementation.
> > > > > > >
> > > > > > > This is useful when booting CDs in UEFI mode. Before, GRUB
> would not be
> > > > > > > able to use the embedded ESP from which it was executed, so i=
t
> would
> > > > > > > have a root and prefix set to the top level of the CD. This
> could result
> > > > > > > in subtle configuration bugs, because the same ISO booted fro=
m
> a USB
> > > > > > > disk (using isohybrid) would have its root and prefix set to
> the
> > > > > > > embedded ESP because it can find it through the MBR.
> > > > > >
> > > > > > You can already access ESP on hybrid image using e.g.
> (cd0,msdos1); why
> > > > > > is it not enough?
> > > > >
> > > > > This is about booting a CD in UEFI mode; it may not be a hybrid
> disc in
> > > > > which case it doesn't have an MBR.
> > > > >
> > > >
> > > > So you need to either add partition label or add additional driver =
to
> > > > grub.efi. The former works already and does not require any new cod=
e.
> > > >
> > > > > Also, in the case of a hybrid image booted using a CD, the
> mismatch between
> > > > > the 2048 byte sectors of the CD and the 512 byte sector values
> used in the
> > > > > MBR means that GRUB is not able to access the correctly ESP anywa=
y.
> > > > >
> > > >
> > > > It may depend on how you create partition table. Neither openSUSE D=
VD
> > > > nor images created by grub-mkrescue have problems. Did you actually
> try
> > > > it?
> > > >
> > > > As example
> > > >
> > > > bor@opensuse:~/src/grub> xorriso --indev
> /datastore/iso/openSUSE-13.2-DVD-x86_64.iso --report-el-torito plain
> --report-system-area plain
> > > > xorriso 1.3.8 : RockRidge filesystem manipulator, libburnia project=
.
> > > >
> > > > xorriso : NOTE : Loading ISO image tree from LBA 0
> > > > xorriso : UPDATE : 6102 nodes read in 1 seconds
> > > > xorriso : NOTE : Detected El-Torito boot information which currentl=
y
> is set to be discarded
> > > > Drive current: -indev '/datastore/iso/openSUSE-13.2-DVD-x86_64.iso'
> > > > Media current: stdio file, overwriteable
> > > > Media status : is written , is appendable
> > > > Boot record  : El Torito , MBR isohybrid cyl-align-off
> > > > Media summary: 1 session, 2284287 data blocks, 4461m data, 31.5g fr=
ee
> > > > Volume id    : 'openSUSE-13.2-DVD-x86_640051'
> > > > El Torito catalog  : 20  1
> > > > El Torito images   :   N  Pltf  B   Emul  Ld_seg  Hdpt  Ldsiz
>  LBA
> > > > El Torito boot img :   1  BIOS  y   none  0x0000  0x00      4
> 5826
> > > > El Torito boot img :   2  UEFI  y   none  0x0000  0x00      1
>  896
> > > > El Torito img path :   1  /boot/x86_64/loader/isolinux.bin
> > > > El Torito img opts :   1  boot-info-table isohybrid-suitable
> > > > El Torito img path :   2  /boot/x86_64/efi
> > > > System area options: 0x00000202
> > > > System area summary: MBR isohybrid cyl-align-off
> > > > ISO image size/512 : 9137148
> > > > Partition offset   : 0
> > > > MBR heads per cyl  : 0
> > > > MBR secs per head  : 0
> > > > MBR partition table:   N Status  Type        Start       Blocks
> > > > MBR partition      :   1   0x00  0xef         3584         8064
> > > > MBR partition      :   2   0x80  0x17        11648      9126528
> > > > MBR partition path :   1  /boot/x86_64/efi
> > > > bor@opensuse:~/src/grub>
> > > >
> > > > You may consider using xorriso to create image, it does quite good
> job
> > > > with hybrid images.
> > >
> > > Yes I have tried, and I made a video of it :-)
> > > https://rossl.org/junk/grub.webm
> > >
> > > See that GRUB is not able to access (cd0,msdos2), which is the embedd=
ed
> > > FAT partition.
> > >
> >
> > OK. What about using GPT? it definitely works, just tested.
> >
> > > >
> > > > > For these reasons, I think it is useful to parse the El Torito bo=
ot
> > > > > catalog.
> > > > >
> > > >
> > > > I'm not entirely opposed to it, I just do not see compelling reason=
s
> to
> > > > do it :)
> > > >
> > > > I actually think that viewing ESP as opaque binary executable and
> using
> > > > ISO as primary data location is more generic and useful. This way y=
ou
> > > > can have any amount of different platform binaries all sharing comm=
on
> > > > /boot/grub on ISO with common configuration. Also information in El
> > > > Torito boot image (as grub.cfg) is not as easily accessible as
> > > > information on ISO. Making it hard to understand what image actuall=
y
> > > > does.
> > > >
> > >
> > > Except that the ESP isn't a binary executable, the firmware presents =
it
> > > as a file system and gives it to GRUB as the boot location.
> > >
> > > As it currently stands, the configurations are not shared, because
> > > currently when booting the image using a CD it will look for the cfg =
at
> > > (cd0)/..., and when booting the same image off a USB, it will look at
> > > the FAT partition (hd0,msdos2)/... because it knows how to find it.
> > >
> >
> > Image created by grub-mkrescue looks at the same place whatever way it
> > is booted. You need to set prefix to ()/path/to/grub then it will be
> > auto-filled with correct boot device name.
>
> GRUB calculates a boot device based on the device path given by the
> firmware so:
> With a normal CD, the firmware gives it something like
> /ACPI(a3401d0,0)/PCI(1,1)/ATAPI(0,0,0)/CD,1,899,1838) which points to
> the embedded ESP. GRUB doesn't know how to use that because it doesn't
> know how to read the El Torito catalog so it just uses the root of the
> CD as the boot device, i.e. (cd0), so the prefix becomes
> (cd0)/path/to/grub.
> With a hybrid USB, the firmware gives it something like
> /ACPI(a3401d0,0)/PCI(1,1)/ATA(0)/HD(1,MBR,0x769FCE30,172,63488) which
> GRUB finds and matches with the embedded ESP pointed to by the MBR e.g.
> (hd0,msdos2), so the prefix becomes (hd0,msdos2)/path/to/grub. In other
> words, the image will _not_ look at the same place whichever way it is
> booted.
>
> While Thomas's suggestion [1] does work around the issue, I think
> reading the catalog is a better-engineered solution.
>
> [1]:
> "A user once explained me his setup and mentioned
> he runs grub-mkimage with "--config=3D", "iso9660" and
> and that the "embedded grub.cfg" looks like
> search.fs_label RECOVERY root
> set prefix=3D($root)/boot/grub"
>
> Regards
> --
> Ross Lagerwall
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--047d7bf0bfc2175f3c0518f060c1
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">I agree with Andrei. El torito catalog contains bootable bin=
aries. The fact that this binary follows FAT format is purely tangential an=
d we should not put additional files there or access it either</p>
<div class=3D"gmail_quote">Le=C2=A020 juin 2015 13:17, &quot;Ross Lagerwall=
&quot; &lt;<a href=3D"mailto:rosslagerwall@gmail.com">rosslagerwall@gmail.c=
om</a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">On Mon, Jun 08, 2015 at 10:01:17PM +0300, Andrei Borzenkov wrote=
:<br>
&gt; =D0=92 Mon, 8 Jun 2015 19:25:12 +0100<br>
&gt; Ross Lagerwall &lt;<a href=3D"mailto:rosslagerwall@gmail.com">rosslage=
rwall@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt; &gt; On Mon, Jun 08, 2015 at 08:50:48PM +0300, Andrei Borzenkov wrote:=
<br>
&gt; &gt; &gt; =D0=92 Mon, 8 Jun 2015 18:31:06 +0100<br>
&gt; &gt; &gt; Ross Lagerwall &lt;<a href=3D"mailto:rosslagerwall@gmail.com=
">rosslagerwall@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; On Mon, Jun 08, 2015 at 07:51:44PM +0300, Andrei Borzen=
kov wrote:<br>
&gt; &gt; &gt; &gt; &gt; =D0=92 Sun,=C2=A0 7 Jun 2015 11:24:46 +0100<br>
&gt; &gt; &gt; &gt; &gt; Ross Lagerwall &lt;<a href=3D"mailto:rosslagerwall=
@gmail.com">rosslagerwall@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:=
<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; Add a module, part_eltorito, to allow parsing=
 of the El Torito boot<br>
&gt; &gt; &gt; &gt; &gt; &gt; catalog into partitions. This follows the El =
Torito Bootable CD-ROM<br>
&gt; &gt; &gt; &gt; &gt; &gt; Format Specification Version 1.0 and the UEFI=
 Specification 2.5.<br>
&gt; &gt; &gt; &gt; &gt; &gt; In cases where the specification is unclear, =
the code follows the UEFI<br>
&gt; &gt; &gt; &gt; &gt; &gt; reference implementation.<br>
&gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt; This is useful when booting CDs in UEFI mode.=
 Before, GRUB would not be<br>
&gt; &gt; &gt; &gt; &gt; &gt; able to use the embedded ESP from which it wa=
s executed, so it would<br>
&gt; &gt; &gt; &gt; &gt; &gt; have a root and prefix set to the top level o=
f the CD. This could result<br>
&gt; &gt; &gt; &gt; &gt; &gt; in subtle configuration bugs, because the sam=
e ISO booted from a USB<br>
&gt; &gt; &gt; &gt; &gt; &gt; disk (using isohybrid) would have its root an=
d prefix set to the<br>
&gt; &gt; &gt; &gt; &gt; &gt; embedded ESP because it can find it through t=
he MBR.<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; You can already access ESP on hybrid image using e=
.g. (cd0,msdos1); why<br>
&gt; &gt; &gt; &gt; &gt; is it not enough?<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; This is about booting a CD in UEFI mode; it may not be =
a hybrid disc in<br>
&gt; &gt; &gt; &gt; which case it doesn&#39;t have an MBR.<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; So you need to either add partition label or add additional =
driver to<br>
&gt; &gt; &gt; grub.efi. The former works already and does not require any =
new code.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Also, in the case of a hybrid image booted using a CD, =
the mismatch between<br>
&gt; &gt; &gt; &gt; the 2048 byte sectors of the CD and the 512 byte sector=
 values used in the<br>
&gt; &gt; &gt; &gt; MBR means that GRUB is not able to access the correctly=
 ESP anyway.<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; It may depend on how you create partition table. Neither ope=
nSUSE DVD<br>
&gt; &gt; &gt; nor images created by grub-mkrescue have problems. Did you a=
ctually try<br>
&gt; &gt; &gt; it?<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; As example<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; bor@opensuse:~/src/grub&gt; xorriso --indev /datastore/iso/o=
penSUSE-13.2-DVD-x86_64.iso --report-el-torito plain --report-system-area p=
lain<br>
&gt; &gt; &gt; xorriso 1.3.8 : RockRidge filesystem manipulator, libburnia =
project.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; xorriso : NOTE : Loading ISO image tree from LBA 0<br>
&gt; &gt; &gt; xorriso : UPDATE : 6102 nodes read in 1 seconds<br>
&gt; &gt; &gt; xorriso : NOTE : Detected El-Torito boot information which c=
urrently is set to be discarded<br>
&gt; &gt; &gt; Drive current: -indev &#39;/datastore/iso/openSUSE-13.2-DVD-=
x86_64.iso&#39;<br>
&gt; &gt; &gt; Media current: stdio file, overwriteable<br>
&gt; &gt; &gt; Media status : is written , is appendable<br>
&gt; &gt; &gt; Boot record=C2=A0 : El Torito , MBR isohybrid cyl-align-off<=
br>
&gt; &gt; &gt; Media summary: 1 session, 2284287 data blocks, 4461m data, 3=
1.5g free<br>
&gt; &gt; &gt; Volume id=C2=A0 =C2=A0 : &#39;openSUSE-13.2-DVD-x86_640051&#=
39;<br>
&gt; &gt; &gt; El Torito catalog=C2=A0 : 20=C2=A0 1<br>
&gt; &gt; &gt; El Torito images=C2=A0 =C2=A0:=C2=A0 =C2=A0N=C2=A0 Pltf=C2=
=A0 B=C2=A0 =C2=A0Emul=C2=A0 Ld_seg=C2=A0 Hdpt=C2=A0 Ldsiz=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0LBA<br>
&gt; &gt; &gt; El Torito boot img :=C2=A0 =C2=A01=C2=A0 BIOS=C2=A0 y=C2=A0 =
=C2=A0none=C2=A0 0x0000=C2=A0 0x00=C2=A0 =C2=A0 =C2=A0 4=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 5826<br>
&gt; &gt; &gt; El Torito boot img :=C2=A0 =C2=A02=C2=A0 UEFI=C2=A0 y=C2=A0 =
=C2=A0none=C2=A0 0x0000=C2=A0 0x00=C2=A0 =C2=A0 =C2=A0 1=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0896<br>
&gt; &gt; &gt; El Torito img path :=C2=A0 =C2=A01=C2=A0 /boot/x86_64/loader=
/isolinux.bin<br>
&gt; &gt; &gt; El Torito img opts :=C2=A0 =C2=A01=C2=A0 boot-info-table iso=
hybrid-suitable<br>
&gt; &gt; &gt; El Torito img path :=C2=A0 =C2=A02=C2=A0 /boot/x86_64/efi<br=
>
&gt; &gt; &gt; System area options: 0x00000202<br>
&gt; &gt; &gt; System area summary: MBR isohybrid cyl-align-off<br>
&gt; &gt; &gt; ISO image size/512 : 9137148<br>
&gt; &gt; &gt; Partition offset=C2=A0 =C2=A0: 0<br>
&gt; &gt; &gt; MBR heads per cyl=C2=A0 : 0<br>
&gt; &gt; &gt; MBR secs per head=C2=A0 : 0<br>
&gt; &gt; &gt; MBR partition table:=C2=A0 =C2=A0N Status=C2=A0 Type=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 Start=C2=A0 =C2=A0 =C2=A0 =C2=A0Blocks<br>
&gt; &gt; &gt; MBR partition=C2=A0 =C2=A0 =C2=A0 :=C2=A0 =C2=A01=C2=A0 =C2=
=A00x00=C2=A0 0xef=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A03584=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A08064<br>
&gt; &gt; &gt; MBR partition=C2=A0 =C2=A0 =C2=A0 :=C2=A0 =C2=A02=C2=A0 =C2=
=A00x80=C2=A0 0x17=C2=A0 =C2=A0 =C2=A0 =C2=A0 11648=C2=A0 =C2=A0 =C2=A0 912=
6528<br>
&gt; &gt; &gt; MBR partition path :=C2=A0 =C2=A01=C2=A0 /boot/x86_64/efi<br=
>
&gt; &gt; &gt; bor@opensuse:~/src/grub&gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; You may consider using xorriso to create image, it does quit=
e good job<br>
&gt; &gt; &gt; with hybrid images.<br>
&gt; &gt;<br>
&gt; &gt; Yes I have tried, and I made a video of it :-)<br>
&gt; &gt; <a href=3D"https://rossl.org/junk/grub.webm" rel=3D"noreferrer" t=
arget=3D"_blank">https://rossl.org/junk/grub.webm</a><br>
&gt; &gt;<br>
&gt; &gt; See that GRUB is not able to access (cd0,msdos2), which is the em=
bedded<br>
&gt; &gt; FAT partition.<br>
&gt; &gt;<br>
&gt;<br>
&gt; OK. What about using GPT? it definitely works, just tested.<br>
&gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; For these reasons, I think it is useful to parse the El=
 Torito boot<br>
&gt; &gt; &gt; &gt; catalog.<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; I&#39;m not entirely opposed to it, I just do not see compel=
ling reasons to<br>
&gt; &gt; &gt; do it :)<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; I actually think that viewing ESP as opaque binary executabl=
e and using<br>
&gt; &gt; &gt; ISO as primary data location is more generic and useful. Thi=
s way you<br>
&gt; &gt; &gt; can have any amount of different platform binaries all shari=
ng common<br>
&gt; &gt; &gt; /boot/grub on ISO with common configuration. Also informatio=
n in El<br>
&gt; &gt; &gt; Torito boot image (as grub.cfg) is not as easily accessible =
as<br>
&gt; &gt; &gt; information on ISO. Making it hard to understand what image =
actually<br>
&gt; &gt; &gt; does.<br>
&gt; &gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; Except that the ESP isn&#39;t a binary executable, the firmware p=
resents it<br>
&gt; &gt; as a file system and gives it to GRUB as the boot location.<br>
&gt; &gt;<br>
&gt; &gt; As it currently stands, the configurations are not shared, becaus=
e<br>
&gt; &gt; currently when booting the image using a CD it will look for the =
cfg at<br>
&gt; &gt; (cd0)/..., and when booting the same image off a USB, it will loo=
k at<br>
&gt; &gt; the FAT partition (hd0,msdos2)/... because it knows how to find i=
t.<br>
&gt; &gt;<br>
&gt;<br>
&gt; Image created by grub-mkrescue looks at the same place whatever way it=
<br>
&gt; is booted. You need to set prefix to ()/path/to/grub then it will be<b=
r>
&gt; auto-filled with correct boot device name.<br>
<br>
GRUB calculates a boot device based on the device path given by the<br>
firmware so:<br>
With a normal CD, the firmware gives it something like<br>
/ACPI(a3401d0,0)/PCI(1,1)/ATAPI(0,0,0)/CD,1,899,1838) which points to<br>
the embedded ESP. GRUB doesn&#39;t know how to use that because it doesn&#3=
9;t<br>
know how to read the El Torito catalog so it just uses the root of the<br>
CD as the boot device, i.e. (cd0), so the prefix becomes<br>
(cd0)/path/to/grub.<br>
With a hybrid USB, the firmware gives it something like<br>
/ACPI(a3401d0,0)/PCI(1,1)/ATA(0)/HD(1,MBR,0x769FCE30,172,63488) which<br>
GRUB finds and matches with the embedded ESP pointed to by the MBR e.g.<br>
(hd0,msdos2), so the prefix becomes (hd0,msdos2)/path/to/grub. In other<br>
words, the image will _not_ look at the same place whichever way it is<br>
booted.<br>
<br>
While Thomas&#39;s suggestion [1] does work around the issue, I think<br>
reading the catalog is a better-engineered solution.<br>
<br>
[1]:<br>
&quot;A user once explained me his setup and mentioned<br>
he runs grub-mkimage with &quot;--config=3D&quot;, &quot;iso9660&quot; and<=
br>
and that the &quot;embedded grub.cfg&quot; looks like<br>
search.fs_label RECOVERY root<br>
set prefix=3D($root)/boot/grub&quot;<br>
<br>
Regards<br>
--<br>
Ross Lagerwall<br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br></blockquote></div>

--047d7bf0bfc2175f3c0518f060c1--

