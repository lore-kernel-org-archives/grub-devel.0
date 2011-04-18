Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QBlX5-0003w2-Kt
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2011 06:18:15 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48430)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elhamrastgoo@gmail.com>) id 1QBlWz-0003vv-Bs
	for grub-devel@gnu.org; Mon, 18 Apr 2011 06:18:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elhamrastgoo@gmail.com>) id 1QBlWr-0006xJ-AU
	for grub-devel@gnu.org; Mon, 18 Apr 2011 06:18:09 -0400
Received: from mail-vx0-f169.google.com ([209.85.220.169]:47142)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elhamrastgoo@gmail.com>) id 1QBlWr-0006x6-5W
	for grub-devel@gnu.org; Mon, 18 Apr 2011 06:18:01 -0400
Received: by vxk20 with SMTP id 20so4555196vxk.0
	for <grub-devel@gnu.org>; Mon, 18 Apr 2011 03:18:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:from:date:message-id:subject:to
	:content-type; bh=4E5j/k8LSXd1HgoSe2iAtKDk2794cJ1yWXKxN+wymhw=;
	b=UAwBIzSwOO2AKtPSOTlHPyAJIZd6a+gcS3rU8CbK7D6RrVd+mCq0+HbLVJ09OEuSp5
	Mo9ZXavTp/TRf5ucZnlWhAQIqrNmmWACPJ5bMpAPUWJA8znhxXBRgbwH/lCKa5gaZVNa
	zypc4WCSa7z1PaWa5sUQ38ieX/aSSelivMIH8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=Tc1PqGX/fO4GWIfhG8fuPV1E5XlvVFC8xnDgacrD1n13gtWoXlA7IttXUjlGMcfUPN
	qdVrDcIx485mRSInwQbpW5NYAFxlpLVKirrTTgGDH/TazGCrN+5kZF60K0MZ9WgII5s5
	OgGkTehJg6kTcUnHjSFY/VEShzp2tPyHj1eXM=
Received: by 10.52.100.5 with SMTP id eu5mr1614751vdb.268.1303121782103; Mon,
	18 Apr 2011 03:16:22 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.52.155.34 with HTTP; Mon, 18 Apr 2011 03:16:02 -0700 (PDT)
From: Elham Rastgoo <elhamrastgoo@gmail.com>
Date: Mon, 18 Apr 2011 11:16:02 +0100
Message-ID: <BANLkTimrTgPAK0dkH-i77Kytf0ph+M=X_A@mail.gmail.com>
Subject: How can write the menu grub on the right in arabic language?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=20cf3071cf9aebdea104a12eae5e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Apr 2011 10:18:14 -0000

--20cf3071cf9aebdea104a12eae5e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

>  When I write the menu grub in arabic language and move title to  the
> right
>    in grub.cfg , it just stays on  the left :(
>    Whereas I can move english title to the left or right !!!
>    why??
What exactly do you do? Can you attach your configfile/themes in question?
>    I use grub-1.99~rc

my config(grub.cfg) file is :
function load_video {
  insmod vbe
  insmod vga
  insmod video_bochs
  insmod video_cirrus
}

insmod part_msdos
insmod ext2
set root=3D'(hd1,msdos5)'
search --no-floppy --fs-uuid --set=3Droot 48702a16-46c1-4096-9b37-e391d675b=
03e
if loadfont /grub/unifont.pf2 ; then
  set gfxmode=3D640x480
  load_video
  insmod gfxterm
fi
terminal_output gfxterm
insmod part_msdos
insmod ext2
set root=3D'(hd1,msdos5)'
search --no-floppy --fs-uuid --set=3Droot 48702a16-46c1-4096-9b37-e391d675b=
03e
insmod tga
insmod gfxmenu
insmod png
set theme=3D($root)/grub/themes/winter/theme.txt
insmod part_msdos
insmod ext2
set root=3D'(hd1,msdos5)'
search --no-floppy --fs-uuid --set=3Droot 48702a16-46c1-4096-9b37-e391d675b=
03e
set locale_dir=3D($root)/grub/locale
set lang=3Dar
insmod gettext
set timeout=3D5

menuentry"
=D9=81=D8=AF=D9=88=D8=B1=D8=A7" --class gnu-linux --class gnu --class os { =
load_video
    set gfxpayload=3Dkeep
    insmod part_msdos
    insmod ext2
    set root=3D'(hd0,msdos5)'
    search --no-floppy --fs-uuid --set=3Droot
014b53c2-f654-4346-ace0-be9a8c5344aa
    echo    'Loading Linux-2.6.31.5-127-fedora.i686.PAE ...'
    linux /vmlinuz-2.6.31.5-127.fc12.i686.PAE root=3D/dev/sda6
    echo    'Loading initial ramdisk ...'
    initrd /initramfs-2.6.31.5-127.fc12.i686.PAE.img
}

At first I wanted to write arabic fedora on the right, but it just stayed o=
n
the left in menu grub,
so I tryed to attach theme to grub, I wanted to write arabic fedora on the
write by align label in theme
but themes attached didn't work (show black page without anything)
I've download themes from
 http://download.savannah.gnu.org/releases/grub-extras/
when I remove all of theme's line except terminal-box and desktop-image
it work and grub shows just desktop image
I'm confused :(



--=20
Best Regards
E.R

--20cf3071cf9aebdea104a12eae5e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">&gt; =C2=A0When I write the menu grub in arabic language a=
nd move title to =C2=A0the<br>
&gt; right<br>
&gt; =C2=A0 =C2=A0in grub.cfg , it just stays on =C2=A0the left :(<br>
&gt; =C2=A0 =C2=A0Whereas I can move english title to the left or right !!!=
<br>
&gt; =C2=A0 =C2=A0why??<br>
What exactly do you do? Can you attach your configfile/themes in question?<=
br>
&gt; =C2=A0 =C2=A0I use grub-1.99~rc<br>=C2=A0 <br>my config(grub.cfg) file=
 is :<br>function load_video {<br>=C2=A0 insmod vbe<br>=C2=A0 insmod vga<br=
>=C2=A0 insmod video_bochs<br>=C2=A0 insmod video_cirrus<br>}<br><br>insmod=
 part_msdos<br>insmod ext2<br>

set root=3D&#39;(hd1,msdos5)&#39;<br>search --no-floppy --fs-uuid --set=3Dr=
oot 48702a16-46c1-4096-9b37-e391d675b03e<br>if loadfont /grub/unifont.pf2 ;=
 then<br>=C2=A0 set gfxmode=3D640x480<br>=C2=A0 load_video<br>=C2=A0 insmod=
 gfxterm<br>fi<br>

terminal_output gfxterm<br>insmod part_msdos<br>insmod ext2<br>set root=3D&=
#39;(hd1,msdos5)&#39;<br>search --no-floppy --fs-uuid --set=3Droot 48702a16=
-46c1-4096-9b37-e391d675b03e<br>insmod tga<br>insmod gfxmenu<br>insmod png<=
br>

set theme=3D($root)/grub/themes/winter/theme.txt<br>insmod part_msdos<br>in=
smod ext2<br>set root=3D&#39;(hd1,msdos5)&#39;<br>search --no-floppy --fs-u=
uid --set=3Droot 48702a16-46c1-4096-9b37-e391d675b03e<br>set locale_dir=3D(=
$root)/grub/locale<br>

set lang=3Dar<br>insmod gettext<br>set timeout=3D5<br>=C2=A0=C2=A0=C2=A0 <b=
r>menuentry&quot; =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =D9=81=D8=AF=D9=88=D8=B1=D8=A7&quot; --class gnu-linux --class gnu --cl=
ass os { load_video<br>=C2=A0=C2=A0=C2=A0 set gfxpayload=3Dkeep<br>


=C2=A0=C2=A0=C2=A0 insmod part_msdos<br>=C2=A0=C2=A0=C2=A0 insmod ext2<br>=
=C2=A0=C2=A0=C2=A0 set root=3D&#39;(hd0,msdos5)&#39;<br>=C2=A0=C2=A0=C2=A0 =
search --no-floppy --fs-uuid --set=3Droot 014b53c2-f654-4346-ace0-be9a8c534=
4aa<br>=C2=A0=C2=A0=C2=A0 echo=C2=A0=C2=A0=C2=A0 &#39;Loading Linux-2.6.31.=
5-127-fedora.i686.PAE ...&#39;<br>

=C2=A0=C2=A0=C2=A0 linux /vmlinuz-2.6.31.5-127.fc12.i686.PAE root=3D/dev/sd=
a6<br>=C2=A0=C2=A0=C2=A0 echo=C2=A0=C2=A0=C2=A0 &#39;Loading initial ramdis=
k ...&#39;<br>=C2=A0=C2=A0=C2=A0 initrd /initramfs-2.6.31.5-127.fc12.i686.P=
AE.img<br>}<br><br>At first I wanted to write arabic fedora on the right, b=
ut it just stayed on the left in menu grub, <br>

so I tryed to attach theme to grub, I wanted to write arabic fedora on the =
write by align label in theme<br>but themes attached didn&#39;t work (show =
black page without anything)<br><span id=3D"result_box" class=3D"long_text =
short_text" lang=3D"en"><span title=3D"=DA=A9=D9=84=DB=8C=DA=A9 =D8=A8=D8=
=B1=D8=A7=DB=8C =D8=AA=D8=B1=D8=AC=D9=85=D9=87 =D9=87=D8=A7=DB=8C =D8=AF=DB=
=8C=DA=AF=D8=B1" class=3D"hps">I</span><span class=3D"" title=3D"=DA=A9=D9=
=84=DB=8C=DA=A9 =D8=A8=D8=B1=D8=A7=DB=8C =D8=AA=D8=B1=D8=AC=D9=85=D9=87 =D9=
=87=D8=A7=DB=8C =D8=AF=DB=8C=DA=AF=D8=B1">&#39;ve download</span></span> th=
emes from<br>

=C2=A0<a href=3D"http://download.savannah.gnu.org/releases/grub-extras/">ht=
tp://download.savannah.gnu.org/releases/grub-extras/</a><br>when I remove a=
ll of theme&#39;s line <span id=3D"result_box" class=3D"long_text short_tex=
t" lang=3D"en"><span title=3D"=DA=A9=D9=84=DB=8C=DA=A9 =D8=A8=D8=B1=D8=A7=
=DB=8C =D8=AA=D8=B1=D8=AC=D9=85=D9=87 =D9=87=D8=A7=DB=8C =D8=AF=DB=8C=DA=AF=
=D8=B1" class=3D"hps">except terminal-box and </span></span>desktop-image<b=
r>

it work and grub shows just desktop image<br><span id=3D"result_box" class=
=3D"long_text short_text" lang=3D"en"><span title=3D"=DA=A9=D9=84=DB=8C=DA=
=A9 =D8=A8=D8=B1=D8=A7=DB=8C =D8=AA=D8=B1=D8=AC=D9=85=D9=87 =D9=87=D8=A7=DB=
=8C =D8=AF=DB=8C=DA=AF=D8=B1" class=3D"hps">I</span><span class=3D"" title=
=3D"=DA=A9=D9=84=DB=8C=DA=A9 =D8=A8=D8=B1=D8=A7=DB=8C =D8=AA=D8=B1=D8=AC=D9=
=85=D9=87 =D9=87=D8=A7=DB=8C =D8=AF=DB=8C=DA=AF=D8=B1">&#39;m</span> <span =
title=3D"=DA=A9=D9=84=DB=8C=DA=A9 =D8=A8=D8=B1=D8=A7=DB=8C =D8=AA=D8=B1=D8=
=AC=D9=85=D9=87 =D9=87=D8=A7=DB=8C =D8=AF=DB=8C=DA=AF=D8=B1" class=3D"hps">=
confused :(<br>

<br></span></span><br><br>-- <br><div dir=3D"ltr">Best Regards<br>E.R</div>=
<br>
</div>

--20cf3071cf9aebdea104a12eae5e--

