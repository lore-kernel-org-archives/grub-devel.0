Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xc9H9-0001ZA-J2
	for mharc-grub-devel@gnu.org; Thu, 09 Oct 2014 04:40:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41143)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexzoidbergnikitenko@gmail.com>) id 1Xc9H6-0001Ys-Ka
	for grub-devel@gnu.org; Thu, 09 Oct 2014 04:40:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alexzoidbergnikitenko@gmail.com>) id 1Xc9H4-0003n4-IV
	for grub-devel@gnu.org; Thu, 09 Oct 2014 04:40:40 -0400
Received: from mail-wi0-x234.google.com ([2a00:1450:400c:c05::234]:33766)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexzoidbergnikitenko@gmail.com>) id 1Xc9H4-0003mz-8G
	for grub-devel@gnu.org; Thu, 09 Oct 2014 04:40:38 -0400
Received: by mail-wi0-f180.google.com with SMTP id em10so1079296wid.1
	for <grub-devel@gnu.org>; Thu, 09 Oct 2014 01:40:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=s6yP6Z2Oa8QmS5/xp5NjEBq7lb/SKiAdAOMRmZbI0AU=;
	b=fMQCD5Gg5N8aR5XXwDSOMEEv597+nxJK/k+lZIZoZLpdN9hPjHqw4upNZe9tBjmYh3
	DRq7HyYjUMKPVEFTGBTsr7GSRUWln+Zc17iB/uiW+QRy4cWe6e1aiq3CkcTWsvhcRmD1
	OfEqEmI73WHM/6sOXOAHy2oU/B4Jda0K71Q8BkshteT5citzdc5WmkBYKWNu6EDN0Mef
	kjIiqz6u76CfImS/lQoKutUWPC7n8hFfPHU1w5AzgJFTy9ugcrg23/ZX8hNLifekkAn1
	YOTo3Cuu1C/KnQVYSyDxuJoSHAw4cvyIW6riACnbTPfCc7DzG+7Z/mg+ol0cjp84dutP
	4b6Q==
MIME-Version: 1.0
X-Received: by 10.180.210.239 with SMTP id mx15mr39160570wic.29.1412844036866; 
	Thu, 09 Oct 2014 01:40:36 -0700 (PDT)
Received: by 10.180.184.228 with HTTP; Thu, 9 Oct 2014 01:40:36 -0700 (PDT)
Date: Thu, 9 Oct 2014 11:40:36 +0300
Message-ID: <CAJp2OCM8Dgm_SHsHSeq6iZd2cQ4fBjh13bgkWBZXo4nTCRFNUw@mail.gmail.com>
Subject: Openwrt x86_64 grub2 fallback feature
From: Alex Nikitenko <alexzoidbergnikitenko@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c32db2f0c7f10504f962c9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::234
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
X-List-Received-Date: Thu, 09 Oct 2014 08:40:42 -0000

--001a11c32db2f0c7f10504f962c9
Content-Type: text/plain; charset=UTF-8

Hello.

I was trying to bring up GRUB fallback feature on x86_64 based OpenWRT
build.
I used this article as a reference.
http://www.linuxscrew.com/2012/04/24/grub-fallback-boot-good-kernel-if-new-one-crashes/
It's for Fedora, but I hope, that I can do something similar for openwrt.

Here's my config:

serial --unit=0 --speed=38400 --word=8 --parity=no --stop=1
terminal_input console serial; terminal_output console serial


set default="saved"
set timeout="5"
set root='(hd0,msdos1)'
set fallback="0 1"

menuentry "OpenWrt" {
        linux /boot/vmlinuz root=/dev/sda2 rootfstype=ext4 rootwait
console=tty0 console=ttyS0,38400n8 noinitrd
        savedefault fallback
}

menuentry "OpenWrt-backup" {
        linux /boot/vmlinuz-backup root=/dev/sda3 rootfstype=ext4 rootwait
console=tty0 console=ttyS0,38400n8 noinitrd
        savedefault fallback
}

menuentry "OpenWrt (failsafe)" {
        linux /boot/vmlinuz failsafe=true root=/dev/sda2 rootfstype=ext4
rootwait console=tty0 console=ttyS0,38400n8 noinitrd
}

But, when I try to boot  openwrt with this config I get message, that
command is not recognized.

Booting `OpenWrt'
error: can't find command `savedefault'.
Press any key to continue...

I believe, that in order to make fallback feature work, I need loadenv
module enabled. I enabled it, but it didn't help.
I also found an information, that I might be getting troubles with
savedefault because my kernel and rootfs are stored on 4GB USB stick. Is
this a problem?
Can I reconfigure a grub somehow in order to have this feature?

Thanks,
Alex

--001a11c32db2f0c7f10504f962c9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div>Hello.<br><br></div>I was trying to br=
ing up GRUB fallback feature on x86_64 based OpenWRT build.<br></div>I used=
 this article as a reference. <a href=3D"http://www.linuxscrew.com/2012/04/=
24/grub-fallback-boot-good-kernel-if-new-one-crashes/" target=3D"_blank">ht=
tp://www.linuxscrew.com/2012/04/24/grub-fallback-boot-good-kernel-if-new-on=
e-crashes/</a><br></div>It&#39;s for Fedora, but I hope, that I can do some=
thing similar for openwrt. <br><br></div>Here&#39;s my config:<br><br><span=
 style=3D"color:rgb(0,0,255)">serial --unit=3D0 --speed=3D38400 --word=3D8 =
--parity=3Dno --stop=3D1<br>terminal_input console serial; terminal_output =
console serial<br><br><br>set default=3D&quot;saved&quot;<br>set timeout=3D=
&quot;5&quot;<br>set root=3D&#39;(hd0,msdos1)&#39;<br>set fallback=3D&quot;=
0 1&quot;<br><br>menuentry &quot;OpenWrt&quot; {<br>=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 linux /boot/vmlinuz root=3D/dev/sda2 rootfstype=3Dext=
4 rootwait console=3Dtty0 console=3DttyS0,38400n8 noinitrd<br>=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 savedefault fallback<br>}<br><br>menuentry &=
quot;OpenWrt-backup&quot; {<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 l=
inux /boot/vmlinuz-backup root=3D/dev/sda3 rootfstype=3Dext4 rootwait conso=
le=3Dtty0 console=3DttyS0,38400n8 noinitrd<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 savedefault fallback<br>}<br><br>menuentry &quot;OpenWrt (f=
ailsafe)&quot; {<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 linux /boot/=
vmlinuz failsafe=3Dtrue root=3D/dev/sda2 rootfstype=3Dext4 rootwait console=
=3Dtty0 console=3DttyS0,38400n8 noinitrd<br>}</span><br><br><div>But, when =
I try to boot=C2=A0 openwrt with this config I get message, that command is=
 not recognized. <br><br><span style=3D"color:rgb(0,0,255)">Booting `OpenWr=
t&#39;<br>error: can&#39;t find command `savedefault&#39;.<br>Press any key=
 to continue...</span><br><br>I believe, that in order to make fallback fea=
ture work, I need loadenv module enabled. I enabled it, but it didn&#39;t h=
elp.<br>I also found an information, that I might be getting troubles with =
savedefault because my kernel and rootfs are stored on 4GB USB stick. Is th=
is a problem?<br>Can I reconfigure a grub somehow in order to have this fea=
ture?<br></div><div><br></div><div>Thanks,<br></div>Alex</div>

--001a11c32db2f0c7f10504f962c9--

