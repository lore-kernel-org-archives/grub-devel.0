Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XcFU0-0005K9-Ph
	for mharc-grub-devel@gnu.org; Thu, 09 Oct 2014 11:18:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39268)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexzoidbergnikitenko@gmail.com>) id 1XcFTx-0005K2-0g
	for grub-devel@gnu.org; Thu, 09 Oct 2014 11:18:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alexzoidbergnikitenko@gmail.com>) id 1XcFTq-0000Lg-MV
	for grub-devel@gnu.org; Thu, 09 Oct 2014 11:18:20 -0400
Received: from mail-wg0-x232.google.com ([2a00:1450:400c:c00::232]:48867)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexzoidbergnikitenko@gmail.com>) id 1XcFTq-0000LY-Ai
	for grub-devel@gnu.org; Thu, 09 Oct 2014 11:18:14 -0400
Received: by mail-wg0-f50.google.com with SMTP id a1so1600945wgh.9
	for <grub-devel@gnu.org>; Thu, 09 Oct 2014 08:18:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=7CcBZVLWaCHAG9IpUPkAVikahG+LZJ/0FUTTErIOkOo=;
	b=u8d88NH7ybg+sGe63UJE6qx5mytSN9c1YB04fmnLmXaUc98PJOZ35aYkfG42RTk2xV
	KP/KSAt8AFc3cH+xMkfFHrZJpNgDb8wDMnnZn19cyS/kuiKQhEm0bAarVgjtQAyPathA
	mQu2FtBW/vDe6cEWocci3Wanutz+Q7SOtqI/2RKSlaSVY9ABB886oTJV1PJ/53FoQYfM
	HKUY932P8l5g/5Js5tlCRHQ5MT06NZjmp5dU9TDkmwxVjiFxYdmCBazjAcjX+RfNQVEi
	BKqBbHQrS7pYFHjknA4N0WGN9bE9Yf28LvGcgjX3Ttv6deZlbJBX4SPdvaB7tgsGN7cD
	lfdA==
MIME-Version: 1.0
X-Received: by 10.180.83.134 with SMTP id q6mr42039767wiy.12.1412867893565;
	Thu, 09 Oct 2014 08:18:13 -0700 (PDT)
Received: by 10.180.184.228 with HTTP; Thu, 9 Oct 2014 08:18:13 -0700 (PDT)
In-Reply-To: <CAA91j0UPczeqmH1jKqZuq_KR6N8--VfMPgYauD_j+ryOvLsMgw@mail.gmail.com>
References: <CAJp2OCM8Dgm_SHsHSeq6iZd2cQ4fBjh13bgkWBZXo4nTCRFNUw@mail.gmail.com>
	<CAA91j0UPczeqmH1jKqZuq_KR6N8--VfMPgYauD_j+ryOvLsMgw@mail.gmail.com>
Date: Thu, 9 Oct 2014 18:18:13 +0300
Message-ID: <CAJp2OCM=EF_JNsNwSi4N88a1eJ4TS7OFhiDPNHjV6KN5Y5vQ6w@mail.gmail.com>
Subject: Re: Openwrt x86_64 grub2 fallback feature
From: Alex Nikitenko <alexzoidbergnikitenko@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d04440192e91fc60504fef017
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::232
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
X-List-Received-Date: Thu, 09 Oct 2014 15:18:23 -0000

--f46d04440192e91fc60504fef017
Content-Type: text/plain; charset=UTF-8

Hello, Andrei.

Thank you for you fast reply. I was able to copy this function to grub.cfg.
It worked for me with save_env.

Thanks a lot.
Alex





2014-10-09 12:02 GMT+03:00 Andrei Borzenkov <arvidjaar@gmail.com>:

> On Thu, Oct 9, 2014 at 12:40 PM, Alex Nikitenko
> <alexzoidbergnikitenko@gmail.com> wrote:
> > Hello.
> >
> > I was trying to bring up GRUB fallback feature on x86_64 based OpenWRT
> > build.
> > I used this article as a reference.
> >
> http://www.linuxscrew.com/2012/04/24/grub-fallback-boot-good-kernel-if-new-one-crashes/
> > It's for Fedora, but I hope, that I can do something similar for openwrt.
> >
> > Here's my config:
> >
> > serial --unit=0 --speed=38400 --word=8 --parity=no --stop=1
> > terminal_input console serial; terminal_output console serial
> >
> >
> > set default="saved"
> > set timeout="5"
> > set root='(hd0,msdos1)'
> > set fallback="0 1"
> >
> > menuentry "OpenWrt" {
> >         linux /boot/vmlinuz root=/dev/sda2 rootfstype=ext4 rootwait
> > console=tty0 console=ttyS0,38400n8 noinitrd
> >         savedefault fallback
> > }
> >
> > menuentry "OpenWrt-backup" {
> >         linux /boot/vmlinuz-backup root=/dev/sda3 rootfstype=ext4
> rootwait
> > console=tty0 console=ttyS0,38400n8 noinitrd
> >         savedefault fallback
> > }
> >
> > menuentry "OpenWrt (failsafe)" {
> >         linux /boot/vmlinuz failsafe=true root=/dev/sda2 rootfstype=ext4
> > rootwait console=tty0 console=ttyS0,38400n8 noinitrd
> > }
> >
> > But, when I try to boot  openwrt with this config I get message, that
> > command is not recognized.
> >
> > Booting `OpenWrt'
> > error: can't find command `savedefault'.
>
> savedefault is function defined in /etc/grub.d/00_header which is used
> by grub-mkconfig. If you do not use grub-mkconfig, you need to simply
> use save_env explicitly or copy function in your grub.cfg.
>
> > Press any key to continue...
> >
> > I believe, that in order to make fallback feature work, I need loadenv
> > module enabled. I enabled it, but it didn't help.
> > I also found an information, that I might be getting troubles with
> > savedefault because my kernel and rootfs are stored on 4GB USB stick. Is
> > this a problem?
> > Can I reconfigure a grub somehow in order to have this feature?
> >
> > Thanks,
> > Alex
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

--f46d04440192e91fc60504fef017
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div>Hello, Andrei.<br><br></div>Thank you =
for you fast reply. I was able to copy this function to grub.cfg. It worked=
 for me with save_env.<br><br></div><div>Thanks a lot.<br>Alex<br></div><di=
v><br><br><br></div></div></div><div><br></div></div><div class=3D"gmail_ex=
tra"><br><div class=3D"gmail_quote">2014-10-09 12:02 GMT+03:00 Andrei Borze=
nkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D=
"_blank">arvidjaar@gmail.com</a>&gt;</span>:<br><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex"><div class=3D"HOEnZb"><div class=3D"h5">On Thu, Oct 9, 2014 at 12:40 PM=
, Alex Nikitenko<br>
&lt;<a href=3D"mailto:alexzoidbergnikitenko@gmail.com">alexzoidbergnikitenk=
o@gmail.com</a>&gt; wrote:<br>
&gt; Hello.<br>
&gt;<br>
&gt; I was trying to bring up GRUB fallback feature on x86_64 based OpenWRT=
<br>
&gt; build.<br>
&gt; I used this article as a reference.<br>
&gt; <a href=3D"http://www.linuxscrew.com/2012/04/24/grub-fallback-boot-goo=
d-kernel-if-new-one-crashes/" target=3D"_blank">http://www.linuxscrew.com/2=
012/04/24/grub-fallback-boot-good-kernel-if-new-one-crashes/</a><br>
&gt; It&#39;s for Fedora, but I hope, that I can do something similar for o=
penwrt.<br>
&gt;<br>
&gt; Here&#39;s my config:<br>
&gt;<br>
&gt; serial --unit=3D0 --speed=3D38400 --word=3D8 --parity=3Dno --stop=3D1<=
br>
&gt; terminal_input console serial; terminal_output console serial<br>
&gt;<br>
&gt;<br>
&gt; set default=3D&quot;saved&quot;<br>
&gt; set timeout=3D&quot;5&quot;<br>
&gt; set root=3D&#39;(hd0,msdos1)&#39;<br>
&gt; set fallback=3D&quot;0 1&quot;<br>
&gt;<br>
&gt; menuentry &quot;OpenWrt&quot; {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0linux /boot/vmlinuz root=3D/dev/sda2 =
rootfstype=3Dext4 rootwait<br>
&gt; console=3Dtty0 console=3DttyS0,38400n8 noinitrd<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0savedefault fallback<br>
&gt; }<br>
&gt;<br>
&gt; menuentry &quot;OpenWrt-backup&quot; {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0linux /boot/vmlinuz-backup root=3D/de=
v/sda3 rootfstype=3Dext4 rootwait<br>
&gt; console=3Dtty0 console=3DttyS0,38400n8 noinitrd<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0savedefault fallback<br>
&gt; }<br>
&gt;<br>
&gt; menuentry &quot;OpenWrt (failsafe)&quot; {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0linux /boot/vmlinuz failsafe=3Dtrue r=
oot=3D/dev/sda2 rootfstype=3Dext4<br>
&gt; rootwait console=3Dtty0 console=3DttyS0,38400n8 noinitrd<br>
&gt; }<br>
&gt;<br>
&gt; But, when I try to boot=C2=A0 openwrt with this config I get message, =
that<br>
&gt; command is not recognized.<br>
&gt;<br>
&gt; Booting `OpenWrt&#39;<br>
&gt; error: can&#39;t find command `savedefault&#39;.<br>
<br>
</div></div>savedefault is function defined in /etc/grub.d/00_header which =
is used<br>
by grub-mkconfig. If you do not use grub-mkconfig, you need to simply<br>
use save_env explicitly or copy function in your grub.cfg.<br>
<span class=3D""><br>
&gt; Press any key to continue...<br>
&gt;<br>
&gt; I believe, that in order to make fallback feature work, I need loadenv=
<br>
&gt; module enabled. I enabled it, but it didn&#39;t help.<br>
&gt; I also found an information, that I might be getting troubles with<br>
&gt; savedefault because my kernel and rootfs are stored on 4GB USB stick. =
Is<br>
&gt; this a problem?<br>
&gt; Can I reconfigure a grub somehow in order to have this feature?<br>
&gt;<br>
&gt; Thanks,<br>
&gt; Alex<br>
&gt;<br>
</span>&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br></div>

--f46d04440192e91fc60504fef017--

