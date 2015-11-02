Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zt6Eu-0000xL-U0
	for mharc-grub-devel@gnu.org; Sun, 01 Nov 2015 22:57:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57689)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Zt6Er-0000wD-NZ
	for grub-devel@gnu.org; Sun, 01 Nov 2015 22:56:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Zt6Eo-0005d5-Ew
	for grub-devel@gnu.org; Sun, 01 Nov 2015 22:56:57 -0500
Received: from mail-io0-f171.google.com ([209.85.223.171]:35662)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1Zt6Eo-0005d0-8e
	for grub-devel@gnu.org; Sun, 01 Nov 2015 22:56:54 -0500
Received: by iofz202 with SMTP id z202so131896276iof.2
	for <grub-devel@gnu.org>; Sun, 01 Nov 2015 19:56:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=g4JV1eISd/5kzsBAdex8DA3dgnfwp9fVIgg3xL/VqHM=;
	b=jfv/1zEXGAIrZKN1DsaROOd5iAj5He/W4TsG1PufAi4L+fV/A65hPEGuXa0yzSZ6u/
	Ll4+N0UgoOcjX3oHgcTVBjqwSkx94XKPBWbHwxDWr/mkBAULqeUnZflu3vYUynIczsAy
	P+AvbPfiBZOthJ3ojKD/rYVKgGH+bxlduAxv2NRIyvOLJX0yFMdKXTkJLvZ044GCNT7T
	Qf8wOxHe28t7Cy25UxT69CD/LJ6qWM7b/GlHDqj3wK4YWl7ru7NAdpX6OSNMH4pQ4g6I
	NnyC03kBVOkurdOqXlLrmpcIuu1ghn48Vg+mHe4iOEdRTucuTWZy+2+LP71XvGxq+Tej
	iNTg==
X-Gm-Message-State: ALoCoQlof4nideLFjijX/1c2mT+VHgnKjIX5P3hmd4ecbC1K0tC4cTrmD8Rg+Z+w+qZViLVRqPbB
MIME-Version: 1.0
X-Received: by 10.107.135.13 with SMTP id j13mr19905793iod.101.1446436613309; 
	Sun, 01 Nov 2015 19:56:53 -0800 (PST)
Received: by 10.36.37.208 with HTTP; Sun, 1 Nov 2015 19:56:53 -0800 (PST)
In-Reply-To: <e9fe91b3173a384d2fbfd6d3e99dbaf9@localhost>
References: <e9fe91b3173a384d2fbfd6d3e99dbaf9@localhost>
Date: Mon, 2 Nov 2015 10:56:53 +0700
Message-ID: <CAG1y0sddEbXK8Tund9zNonL0j7rsX-Xg5szR=S9z3cjCrryJZg@mail.gmail.com>
Subject: Re: Exercise: Booting from a LiveUSB ISO and contents on /dev/sda6
From: "Fajar A. Nugraha" <list@fajar.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113f8d2e8711c0052386c43a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.171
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
X-List-Received-Date: Mon, 02 Nov 2015 03:56:59 -0000

--001a113f8d2e8711c0052386c43a
Content-Type: text/plain; charset=UTF-8

On Mon, Nov 2, 2015 at 10:27 AM, Philip Rhoades <phil@pricom.com.au> wrote:

> People,
>
> I want to enlarge my root partition on a Fedora 23 x86_64 system and I
> know I can boot on a LiveUSB stick and use [g]parted from there to do what
> I want but I thought I would try creating a small partition with the ISO
> and its contents in it to see if I could do what I want without needing to
> use the USB stick.
>
>
Personally I find it easier to simply have a full linux "rescue"
installation instead of using a live one. It would take less than 4GB
space, faster, and have more features compared to a live system.



> The contents of /dev/sda6 is:
>
> dr-xr-xr-x   3 root root       4096 May 22 05:03 EFI
> dr-xr-xr-x   2 root root       4096 May 22 05:05 LiveOS
> dr-xr-xr-x   2 root root       4096 May 22 05:03 isolinux
> drwx------   2 root root      16384 Nov  2 06:08 lost+found
> -r--r--r--   1 root root       2460 May 22 05:04 Fedora-Legal-README.txt
> -rw-r-----   1 qemu qemu 1007681536 Oct  7 20:14
> Fedora-Live-Xfce-x86_64-22-3.iso
> -r--r--r--   1 root root       1063 May 22 05:04 LICENSE
>
>
> I have made a little progress but I still can't get a boot - here is the
> current state of the relevant section of my grub2.cfg (I have been trying
> various changes):
>
> menuentry "Fedora 22 XFCE ISO Boot (x86_64 bit)" {
>     insmod part_gpt
>     set isoname="Fedora-Live-Xfce-x86_64-22-3"
>     echo $isoname
>     set isofile="${isoname}.iso"
>     echo $isofile
>     loopback loop (hd0,gpt6)/$isofile
>     echo $loop
>     linux (loop)/isolinux/vmlinuz0 root=live:CDLABEL=${isoname}
> rootfstype=auto ro rd.live.image rd.luks=0 rd.md=0 rd.dm=0
> iso-scan/filename=${isofile}
>     initrd (loop)/isolinux/initrd0.img
> }
>
> During the attempted boot I see the first two "echo"s but then get
> messages that "linux" and "initrd" commands do not exist . . is it
> something simple I am missing?
>
>
IIRC in the past there was a requirement where the loopfile needed to be
unfragmented? Can't remember the details though.

Anyway, you can try:
- open a grub command prompt (press "c") instead of selecting the menu, and
execute the commands manually. It should be easy-enough since there's tab
completion.
- after the "loopback loop" command, you can try typing "ls (loop" and then
press tab. It should print out what partitions grub recognize inside the
loopback file, and what FS the partition contains. If that works, you can
verify whether the paths you wrote for kernel and initrd are correct using
tab completion.

Alternatively, since you pretty much only need the kernel and initrd
anyway, just copy it to your current system (e.g. /boot/live/kernel and
/boot/live/initrd) or a directory in your /dev/sda6. It should help
filter-out any grub-loop-related problems. The kernel and initrd will only
be needed by grub during startup, and can remain safely unmounted once
you're in the live environment.

-- 
Fajar

--001a113f8d2e8711c0052386c43a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On M=
on, Nov 2, 2015 at 10:27 AM, Philip Rhoades <span dir=3D"ltr">&lt;<a href=
=3D"mailto:phil@pricom.com.au" target=3D"_blank">phil@pricom.com.au</a>&gt;=
</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">People,<br>
<br>
I want to enlarge my root partition on a Fedora 23 x86_64 system and I know=
 I can boot on a LiveUSB stick and use [g]parted from there to do what I wa=
nt but I thought I would try creating a small partition with the ISO and it=
s contents in it to see if I could do what I want without needing to use th=
e USB stick.<br>
<br></blockquote><div><br></div><div>Personally I find it easier to simply =
have a full linux &quot;rescue&quot; installation instead of using a live o=
ne. It would take less than 4GB space, faster, and have more features compa=
red to a live system.</div><div><br></div><div>=C2=A0</div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
The contents of /dev/sda6 is:<br>
<br>
dr-xr-xr-x=C2=A0 =C2=A03 root root=C2=A0 =C2=A0 =C2=A0 =C2=A04096 May 22 05=
:03 EFI<br>
dr-xr-xr-x=C2=A0 =C2=A02 root root=C2=A0 =C2=A0 =C2=A0 =C2=A04096 May 22 05=
:05 LiveOS<br>
dr-xr-xr-x=C2=A0 =C2=A02 root root=C2=A0 =C2=A0 =C2=A0 =C2=A04096 May 22 05=
:03 isolinux<br>
drwx------=C2=A0 =C2=A02 root root=C2=A0 =C2=A0 =C2=A0 16384 Nov=C2=A0 2 06=
:08 lost+found<br>
-r--r--r--=C2=A0 =C2=A01 root root=C2=A0 =C2=A0 =C2=A0 =C2=A02460 May 22 05=
:04 Fedora-Legal-README.txt<br>
-rw-r-----=C2=A0 =C2=A01 qemu qemu 1007681536 Oct=C2=A0 7 20:14 Fedora-Live=
-Xfce-x86_64-22-3.iso<br>
-r--r--r--=C2=A0 =C2=A01 root root=C2=A0 =C2=A0 =C2=A0 =C2=A01063 May 22 05=
:04 LICENSE<br>
<br>
<br>
I have made a little progress but I still can&#39;t get a boot - here is th=
e current state of the relevant section of my grub2.cfg (I have been trying=
 various changes):<br>
<br>
menuentry &quot;Fedora 22 XFCE ISO Boot (x86_64 bit)&quot; {<br>
=C2=A0 =C2=A0 insmod part_gpt<br>
=C2=A0 =C2=A0 set isoname=3D&quot;Fedora-Live-Xfce-x86_64-22-3&quot;<br>
=C2=A0 =C2=A0 echo $isoname<br>
=C2=A0 =C2=A0 set isofile=3D&quot;${isoname}.iso&quot;<br>
=C2=A0 =C2=A0 echo $isofile<br>
=C2=A0 =C2=A0 loopback loop (hd0,gpt6)/$isofile<br>
=C2=A0 =C2=A0 echo $loop<br>
=C2=A0 =C2=A0 linux (loop)/isolinux/vmlinuz0 root=3Dlive:CDLABEL=3D${isonam=
e} rootfstype=3Dauto ro rd.live.image rd.luks=3D0 <a href=3D"http://rd.md" =
rel=3D"noreferrer" target=3D"_blank">rd.md</a>=3D0 <a href=3D"http://rd.dm"=
 rel=3D"noreferrer" target=3D"_blank">rd.dm</a>=3D0 iso-scan/filename=3D${i=
sofile}<br>
=C2=A0 =C2=A0 initrd (loop)/isolinux/initrd0.img<br>
}<br>
<br>
During the attempted boot I see the first two &quot;echo&quot;s but then ge=
t messages that &quot;linux&quot; and &quot;initrd&quot; commands do not ex=
ist . . is it something simple I am missing?<br>
<br></blockquote><div></div></div><br></div><div class=3D"gmail_extra">IIRC=
 in the past there was a requirement where the loopfile needed to be unfrag=
mented? Can&#39;t remember the details though.</div><div class=3D"gmail_ext=
ra"><br></div><div class=3D"gmail_extra">Anyway, you can try:</div><div cla=
ss=3D"gmail_extra">- open a grub command prompt (press &quot;c&quot;) inste=
ad of selecting the menu, and execute the commands manually. It should be e=
asy-enough since there&#39;s tab completion.</div><div class=3D"gmail_extra=
">- after the &quot;loopback loop&quot; command, you can try typing &quot;l=
s (loop&quot; and then press tab. It should print out what partitions grub =
recognize inside the loopback file, and what FS the partition contains. If =
that works, you can verify whether the paths you wrote for kernel and initr=
d are correct using tab completion.</div><div class=3D"gmail_extra"><br></d=
iv><div class=3D"gmail_extra">Alternatively, since you pretty much only nee=
d the kernel and initrd anyway, just copy it to your current system (e.g. /=
boot/live/kernel and /boot/live/initrd) or a directory in your /dev/sda6. I=
t should help filter-out any grub-loop-related problems. The kernel and ini=
trd will only be needed by grub during startup, and can remain safely unmou=
nted once you&#39;re in the live environment.</div><div class=3D"gmail_extr=
a"><br></div><div class=3D"gmail_extra">--=C2=A0</div><div class=3D"gmail_e=
xtra">Fajar</div></div>

--001a113f8d2e8711c0052386c43a--

