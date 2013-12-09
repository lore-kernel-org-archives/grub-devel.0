Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vq6pm-00044e-U3
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 14:49:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36920)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Vq6pj-00044X-G1
	for grub-devel@gnu.org; Mon, 09 Dec 2013 14:49:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Vq6ph-0001ZF-UC
	for grub-devel@gnu.org; Mon, 09 Dec 2013 14:49:35 -0500
Received: from mail-vc0-x231.google.com ([2607:f8b0:400c:c03::231]:58513)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Vq6ph-0001ZA-NQ
	for grub-devel@gnu.org; Mon, 09 Dec 2013 14:49:33 -0500
Received: by mail-vc0-f177.google.com with SMTP id hq11so662226vcb.8
	for <grub-devel@gnu.org>; Mon, 09 Dec 2013 11:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=C5JO5TsFDeS1ThDqqcwVHrq/DRupFq3Fe5Yh03zRKZI=;
	b=xk8Py8qz15JUYjMXZLR3r8PTORN9kRZynvxdH3iZ4RrabA097zczolsRlUGxvb2Brg
	oJJNyyLUmxTdil/W/yVvmfOOA2/oVWNtNqeW0cCoUoRZwVLIssoc7hBDwoKn/37J5eqc
	dI5B8Xr5S8o8A9WkTWH1RCuFkJp+SkWSq4l+LD80m27EJodQw50DNol0uTGEKE0poSx/
	Q/EBXLfg4JIJv3x2mwO0ChNIX9twgQGKTjd734a0UbQrE2MqclaPQ3GvqmtvdBC3JPHA
	GaiMXaG8mtILpbtEExKILsmNgG1KX2xG/JMIgu7O/yH2Tz7MElEBpcoDMfQ/6hVLcm0B
	0oXg==
X-Received: by 10.52.172.68 with SMTP id ba4mr50178vdc.66.1386618573063; Mon,
	09 Dec 2013 11:49:33 -0800 (PST)
MIME-Version: 1.0
Received: by 10.58.25.40 with HTTP; Mon, 9 Dec 2013 11:49:12 -0800 (PST)
In-Reply-To: <52A6175A.3020005@gmail.com>
References: <CAMPnHXzmETcfrRoot4KqpiqKWzSpYicZuVeC51pZ86WQ2cxwZg@mail.gmail.com>
	<52A6175A.3020005@gmail.com>
From: Keshav Padram Amburay <the.ridikulus.rat@gmail.com>
Date: Tue, 10 Dec 2013 01:19:12 +0530
Message-ID: <CAMPnHXzc4pgabJ6ti71Dmt8gZYeg0nsXFT8C_YL4WVaTaKJHZQ@mail.gmail.com>
Subject: Re: [PATCH] Arch Linux specific grub-mkconfig fixes
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0160bc6e7cba7004ed1f4bb7
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::231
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
X-List-Received-Date: Mon, 09 Dec 2013 19:49:37 -0000

--089e0160bc6e7cba7004ed1f4bb7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 10, 2013 at 12:47 AM, Vladimir '=CF=86-coder/phcoder' Serbinenk=
o <
phcoder@gmail.com> wrote:

> This patch clearly doesn't have right attributions, not split according
> to functional changes and some of parts were already discussed.  As-is
> patch is unacceptable, the biggest problem being the lack of right
> attribution. E.g. some parts are apparently by WIP patch by Alexander
> Kurtz yet he's never mentioned at all.
> Please never ever send patches to GRUB under wrong authorship acknowledge=
s.
>

I was not aware of WIP patch by Alexander Kurtz with respect to the
GRUB_COLOR_* changes.

Regarding the code adding detection of Arch Linux kernel and initramfs
files by grub-mkconfig, it is difficult to find out via the current Arch
Linux SVN based repo structure as to who was the original author of this
patch, and who all have contributed changes to it (apart from me, Tobias
Powalowski and Ronald Van Haren), so for now I withdraw this patch. Sorry
for the mistake.

On 09.12.2013 20:11, Keshav Padram Amburay wrote:
> > Hi,
> >
> > This patch has been used in Arch Linux's GRUB(2) package for quite some
> > time (ever since the release of grub 2.00).
> >
> > The main feature that distinguishes Arch Linux from other distros is
> > that its kernel and initramfs (core/linux pkg) are always installed at
> > /boot/vmlinuz-linux and /boot/initramfs-linux.img and this path does no=
t
> > contain the actual kernel version info and therefore does not change
> > with kernel updates, unlike other distros.
> >
> > Also Arch Linux includes a secondary (fallback) initramfs image
> > at /boot/initramfs-linux-fallback.img which contains modules, that are
> > excluded by autodetect hook in the normal initramfs image
> > at /boot/initramfs-linux.img . Thus if the user is unable to boot
> > using /boot/initramfs-linux.img, he/she may be able to boot
> > using /boot/initramfs-linux-fallback.img . Arch Linux and its
> > derivatives use this kind of fallback initramfs setup. This patch also
> > adds detection of this fallback initramfs image.
> >
> > I have attached the patch instead of sending this via git-send-mail,
> > because 1) I haven't setup git-send-mail, and 2) Mail program seems to
> > screw up the line indentation.
> >
> > With Best Regards,
> >
> > Keshav
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--089e0160bc6e7cba7004ed1f4bb7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On T=
ue, Dec 10, 2013 at 12:47 AM, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbi=
nenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"=
_blank">phcoder@gmail.com</a>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex">This patch clearly doesn&#39;t have right attributions, no=
t split according<br>


to functional changes and some of parts were already discussed. =C2=A0As-is=
<br>
patch is unacceptable, the biggest problem being the lack of right<br>
attribution. E.g. some parts are apparently by WIP patch by Alexander<br>
Kurtz yet he&#39;s never mentioned at all.<br>
Please never ever send patches to GRUB under wrong authorship acknowledges.=
<br></blockquote><div><br></div><div>I was not aware of WIP patch by Alexan=
der Kurtz with respect to the GRUB_COLOR_* changes.</div><div><br></div>

<div>Regarding the code adding detection of Arch Linux kernel and initramfs=
 files by grub-mkconfig, it is difficult to find out via the current Arch L=
inux SVN based repo structure as to who was the original author of this pat=
ch, and who all have contributed changes to it (apart from me, Tobias Powal=
owski and Ronald Van Haren), so for now I withdraw this patch. Sorry for th=
e mistake.</div>

<div><br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-lef=
t-style:solid;padding-left:1ex"><div><div class=3D"h5">On 09.12.2013 20:11,=
 Keshav Padram Amburay wrote:<br>


&gt; Hi,<br>
&gt;<br>
&gt; This patch has been used in Arch Linux&#39;s GRUB(2) package for quite=
 some<br>
&gt; time (ever since the release of grub 2.00).<br>
&gt;<br>
&gt; The main feature that distinguishes Arch Linux from other distros is<b=
r>
&gt; that its kernel and initramfs (core/linux pkg) are always installed at=
<br>
&gt; /boot/vmlinuz-linux and /boot/initramfs-linux.img and this path does n=
ot<br>
&gt; contain the actual kernel version info and therefore does not change<b=
r>
&gt; with kernel updates, unlike other distros.<br>
&gt;<br>
&gt; Also Arch Linux includes a secondary (fallback) initramfs image<br>
&gt; at /boot/initramfs-linux-fallback.img which contains modules, that are=
<br>
&gt; excluded by autodetect hook in the normal initramfs image<br>
&gt; at /boot/initramfs-linux.img . Thus if the user is unable to boot<br>
&gt; using /boot/initramfs-linux.img, he/she may be able to boot<br>
&gt; using /boot/initramfs-linux-fallback.img . Arch Linux and its<br>
&gt; derivatives use this kind of fallback initramfs setup. This patch also=
<br>
&gt; adds detection of this fallback initramfs image.<br>
&gt;<br>
&gt; I have attached the patch instead of sending this via git-send-mail,<b=
r>
&gt; because 1) I haven&#39;t setup git-send-mail, and 2) Mail program seem=
s to<br>
&gt; screw up the line indentation.<br>
&gt;<br>
&gt; With Best Regards,<br>
&gt;<br>
&gt; Keshav<br>
&gt;<br>
&gt;<br>
</div></div>&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div></div>

--089e0160bc6e7cba7004ed1f4bb7--

