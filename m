Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ad2JK-0006SX-6p
	for mharc-grub-devel@gnu.org; Mon, 07 Mar 2016 16:03:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46373)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad2JH-0006Ow-4H
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:03:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad2JF-0004z2-4i
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:03:23 -0500
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:36980)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad2JE-0004yl-Qc
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:03:21 -0500
Received: by mail-wm0-x229.google.com with SMTP id p65so2231044wmp.0
	for <grub-devel@gnu.org>; Mon, 07 Mar 2016 13:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=tO3KBM6hx2FPEUkJsCtN01M6zQ0u7lKX23Qd1/JyhdU=;
	b=ltCKj2ImmJRRSpK45rhmZfUJUGSIjC8Ihd6EJZH5WPda2SeoaGL9PEl259OQJL316+
	uszDvcU2FKIXAy6Rd+NDLIF+02boA2IcF9CcGe0TIWL2n86FWnyH+L946eMoT97FHGDP
	b0S51341V65HkaQKXLHZ+fWSbGjDgHuWXrWP2pW5eRzNnjks6MOzf/AkEvl7LKsXp2uM
	FH/bM3U+Wx+V/uQUB8UgVDUAstpPwCxhh83FLEFSEuqjHo7KLqKMt09J2Ua6VPiN9g4n
	mo4w1nY3Zh2fDg0NoPHpbf2k77sWBQhAcj6akfCVToHhAdJScvKIMjfyK2X5RC8CpOXi
	PiFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=tO3KBM6hx2FPEUkJsCtN01M6zQ0u7lKX23Qd1/JyhdU=;
	b=YRCe2mPD0gBFBQc7bbfOIrvdJXLPg3+77iKAQDxIbe6JYJTaxHQQPd5/fPh/UOZFVc
	n+L83dDomu5WSE4s18DnlttccFBz6jNHTPBeB9cFoa95SZ1bvcyOEqwy3wMUaDr3mxYj
	DLSgsh0KEvMAybo6eXs1wzCl569cO0rKw3RYjJ6FrN8YCtyYly1HZ10FeiPrYLhPcBnM
	GH683YvNQVpUWNLrWh4fzJXC20Vi16I+55LP8LwpVwCQ2LVy1/VlqYPkIyUBF/Iv02g3
	aUTbMbZXRqHu1ZmljgDZFAiZ8CfQwpc3P8KwaZGh+IanhG3BkRY/f1Gxw4qOgRyjBIYR
	/Ncw==
X-Gm-Message-State: AD7BkJLxbsesNWN0vPOGG+YVI6lCol26IGiNE5uBFc8B7XB9d4cQcHiWSzRNCaaX3DGSDaIONetP35RdYun7jg==
X-Received: by 10.28.177.132 with SMTP id a126mr14471690wmf.86.1457384599997; 
	Mon, 07 Mar 2016 13:03:19 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com>
	<CAEaD8JOWrxf3pytScdZdzcrF1sLR4Fu1VVKgJd5ct3zDg3V4fw@mail.gmail.com>
	<56DDE5B0.6080002@gmail.com>
	<CAEaD8JPuZq1Qqh43ZxOQa-gsY3fQkd_vpU4N_cDCU4BEBLPbHg@mail.gmail.com>
	<56DDEB3D.4010505@gmail.com>
In-Reply-To: <56DDEB3D.4010505@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Mar 2016 21:03:10 +0000
Message-ID: <CAEaD8JPUmf8PaAFQgbZtz_vy-YXe4qx_T5Oj_=4h1MBvraFjkQ@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Andrei Borzenkov <arvidjaar@gmail.com>, Peter Jones <pjones@redhat.com>
Content-Type: multipart/alternative; boundary=001a114534c66253ec052d7bcbbf
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>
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
X-List-Received-Date: Mon, 07 Mar 2016 21:03:25 -0000

--001a114534c66253ec052d7bcbbf
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le lun. 7 mars 2016 21:57, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=A9c=
rit :

> 07.03.2016 23:40, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > Le lun. 7 mars 2016 21:33, Andrei Borzenkov <arvidjaar@gmail.com> a
> =C3=A9crit :
> >
> >> 07.03.2016 22:57, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:
> >>>>
> >>>>>>> I would also appreciate if distros would tell which patches they
> >> would
> >>>>>>> carry if 2.02 was released as it is now. If some patches are in
> more
> >>>> than 1
> >>>>>>> distro we probably need to look into including them.
> >>>>>>
> >>>>>> Well, I have a bunch of patches that need to be clean up (or even
> >>>>>> re-examined), and I've also got the secure-boot branch here:
> >>>>>>
> >>>>>> https://github.com/vathpela/grub2-fedora/tree/sb
> >>>>>>
> >>>>>> Which is all the patches distros should be carrying to work with
> >> Secure
> >>>>>> Boot correctly.  This branch is also recently rebased against
> master,
> >>>>>> though I'm not sure what the current thinking is regarding their
> path
> >>>>>> upstream.
> >>>>>>
> >>>>>
> >>>>> Personally I'd rather include support for it. I'm tired of linux vs=
.
> >>>>> linuxefi nightmare, and patches have been in the wild long enough.
> >>>>
> >>>> So what's the path forward, then?  Just make all efi use linuxefi,
> like
> >>>> linux vs linux16?  That's pretty close to what I've got already,
> except
> >>>> on arm where it's just "linux" in EFI mode as well.  But we could ma=
ke
> >>>> those aliases for the same thing on that platform easily enough.  Or
> do
> >>>> you have something else in mind?
> >>>
> >>> RedHat/Fedora config is too platform-dependent and platform is detect=
ed
> >> at
> >>> mkconfig time rather than at runtime. This is a problem as runtime an=
d
> >>> mkconfig can be different. Case that I see often is coreboot failing
> due
> >> to
> >>> use of Linux16 (which is a valid protocol for coreboot and is used fo=
r
> >>> memtest but Linux crashes with it) but other cases exist, like enabli=
ng
> >> or
> >>> disabling of SCM or moving disk to another computer. Can we fix this =
by
> >>> introducing some helper to detect it on runtime? It can either be a
> >>> function or a real command
> >>>
> >>
> >> Yes, of course, that was what I actually mean - get rid of special
> >> linuxefi and just fold processing into standard linux command. We can
> >> simply always call shim protocol if available on EFI; it should return
> >> success if secure boot is disabled so should be transparent.
> >>
> > Can you point to some patch to estimate code size of this change? What =
if
>
> Here are patches from SUSE tree.
>
>
> https://build.opensuse.org/package/view_file/Base:System/grub2/grub2-secu=
reboot-add-linuxefi.patch?expand=3D1
>
> Note that it duplicates quite a bit of standard linux code. What we
> mostly are interested in is grub_linuxefi_secure_validate(). Also it
> reloads kernel after verification, which feels wrong, it should keep
> verified image in memory.
>
>
> https://build.opensuse.org/package/view_file/Base:System/grub2/grub2-secu=
reboot-chainloader.patch?expand=3D1
>
> This one is likely needed in full.
>
>
> https://build.opensuse.org/package/view_file/Base:System/grub2/grub2-secu=
reboot-no-insmod-on-sb.patch?expand=3D1
>
> Variant of it is needed - we cannot allow arbitrary module loading from
> untrusted location.
>
> > shim is not available?
>
> I suppose we need to check whether secure boot is enabled. If yes, we
> should fail boot because we cannot verify signature.
>
> > How big part of it is related to secure boot? Just
> > changing Linux boot protocol doesn't need FSF involvement. Accepting
> secure
>
> Patches currently use EFI stub to launch kernel but I think this is done
> simply to make code easier. We can continue to use the same load
> protocol as before, just add image verification.
>
> > boot might. I'd rather make verification framework and make secure boot
> > just one client, so module for it can be easily carried by whoever
> chooses
> > to implement it.
>
> How do you decide what verification method to use?
>
By embedding the right parameters in the image, probably by embedding the
right module, same as we do now for verify module for gnupg signatures.
I'll try to get another stab at verification framework to see how much code
it is

>
> > But this is probably 2.03 material
> >
> >>
> >> What is really a problem (or at least rather more involved) is
> >> chainloader. If secure boot is enabled, we effectively need to impleme=
nt
> >> complete relocation of PE binary, bypassing EFI. I remember several
> >> interesting bugs in this code in openSUSE :)
> >>
> >> One more thing is module load. Currently patches disable it and use on=
ly
> >> modules included in core.img. I think we could relax it and allow modu=
le
> >> loading from internal memory disk. This will allow distribute signed
> >> image as grub-mkstanalone, making available full GRUB functionality.
> >>
> > Again, I feel like it's something for verification framework
> >
> >>
> >>
> >>
> >>
> >
>
>

--001a114534c66253ec052d7bcbbf
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le lun. 7 mars 2016 21:=
57, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@g=
mail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">07.03.2016 23:40, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=
=88=D0=B5=D1=82:<br>
&gt; Le lun. 7 mars 2016 21:33, Andrei Borzenkov &lt;<a href=3D"mailto:arvi=
djaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=
 :<br>
&gt;<br>
&gt;&gt; 07.03.2016 22:57, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; I would also appreciate if distros would tell =
which patches they<br>
&gt;&gt; would<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; carry if 2.02 was released as it is now. If so=
me patches are in more<br>
&gt;&gt;&gt;&gt; than 1<br>
&gt;&gt;&gt;&gt;&gt;&gt;&gt; distro we probably need to look into including=
 them.<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt; Well, I have a bunch of patches that need to be cl=
ean up (or even<br>
&gt;&gt;&gt;&gt;&gt;&gt; re-examined), and I&#39;ve also got the secure-boo=
t branch here:<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://github.com/vathpela/grub2-fedor=
a/tree/sb" rel=3D"noreferrer" target=3D"_blank">https://github.com/vathpela=
/grub2-fedora/tree/sb</a><br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt; Which is all the patches distros should be carryin=
g to work with<br>
&gt;&gt; Secure<br>
&gt;&gt;&gt;&gt;&gt;&gt; Boot correctly.=C2=A0 This branch is also recently=
 rebased against master,<br>
&gt;&gt;&gt;&gt;&gt;&gt; though I&#39;m not sure what the current thinking =
is regarding their path<br>
&gt;&gt;&gt;&gt;&gt;&gt; upstream.<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Personally I&#39;d rather include support for it. I&#3=
9;m tired of linux vs.<br>
&gt;&gt;&gt;&gt;&gt; linuxefi nightmare, and patches have been in the wild =
long enough.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; So what&#39;s the path forward, then?=C2=A0 Just make all =
efi use linuxefi, like<br>
&gt;&gt;&gt;&gt; linux vs linux16?=C2=A0 That&#39;s pretty close to what I&=
#39;ve got already, except<br>
&gt;&gt;&gt;&gt; on arm where it&#39;s just &quot;linux&quot; in EFI mode a=
s well.=C2=A0 But we could make<br>
&gt;&gt;&gt;&gt; those aliases for the same thing on that platform easily e=
nough.=C2=A0 Or do<br>
&gt;&gt;&gt;&gt; you have something else in mind?<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; RedHat/Fedora config is too platform-dependent and platform is=
 detected<br>
&gt;&gt; at<br>
&gt;&gt;&gt; mkconfig time rather than at runtime. This is a problem as run=
time and<br>
&gt;&gt;&gt; mkconfig can be different. Case that I see often is coreboot f=
ailing due<br>
&gt;&gt; to<br>
&gt;&gt;&gt; use of Linux16 (which is a valid protocol for coreboot and is =
used for<br>
&gt;&gt;&gt; memtest but Linux crashes with it) but other cases exist, like=
 enabling<br>
&gt;&gt; or<br>
&gt;&gt;&gt; disabling of SCM or moving disk to another computer. Can we fi=
x this by<br>
&gt;&gt;&gt; introducing some helper to detect it on runtime? It can either=
 be a<br>
&gt;&gt;&gt; function or a real command<br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; Yes, of course, that was what I actually mean - get rid of special=
<br>
&gt;&gt; linuxefi and just fold processing into standard linux command. We =
can<br>
&gt;&gt; simply always call shim protocol if available on EFI; it should re=
turn<br>
&gt;&gt; success if secure boot is disabled so should be transparent.<br>
&gt;&gt;<br>
&gt; Can you point to some patch to estimate code size of this change? What=
 if<br>
<br>
Here are patches from SUSE tree.<br>
<br>
<a href=3D"https://build.opensuse.org/package/view_file/Base:System/grub2/g=
rub2-secureboot-add-linuxefi.patch?expand=3D1" rel=3D"noreferrer" target=3D=
"_blank">https://build.opensuse.org/package/view_file/Base:System/grub2/gru=
b2-secureboot-add-linuxefi.patch?expand=3D1</a><br>
<br>
Note that it duplicates quite a bit of standard linux code. What we<br>
mostly are interested in is grub_linuxefi_secure_validate(). Also it<br>
reloads kernel after verification, which feels wrong, it should keep<br>
verified image in memory.<br>
<br>
<a href=3D"https://build.opensuse.org/package/view_file/Base:System/grub2/g=
rub2-secureboot-chainloader.patch?expand=3D1" rel=3D"noreferrer" target=3D"=
_blank">https://build.opensuse.org/package/view_file/Base:System/grub2/grub=
2-secureboot-chainloader.patch?expand=3D1</a><br>
<br>
This one is likely needed in full.<br>
<br>
<a href=3D"https://build.opensuse.org/package/view_file/Base:System/grub2/g=
rub2-secureboot-no-insmod-on-sb.patch?expand=3D1" rel=3D"noreferrer" target=
=3D"_blank">https://build.opensuse.org/package/view_file/Base:System/grub2/=
grub2-secureboot-no-insmod-on-sb.patch?expand=3D1</a><br>
<br>
Variant of it is needed - we cannot allow arbitrary module loading from<br>
untrusted location.<br>
<br>
&gt; shim is not available?<br>
<br>
I suppose we need to check whether secure boot is enabled. If yes, we<br>
should fail boot because we cannot verify signature.<br>
<br>
&gt; How big part of it is related to secure boot? Just<br>
&gt; changing Linux boot protocol doesn&#39;t need FSF involvement. Accepti=
ng secure<br>
<br>
Patches currently use EFI stub to launch kernel but I think this is done<br=
>
simply to make code easier. We can continue to use the same load<br>
protocol as before, just add image verification.<br>
<br>
&gt; boot might. I&#39;d rather make verification framework and make secure=
 boot<br>
&gt; just one client, so module for it can be easily carried by whoever cho=
oses<br>
&gt; to implement it.<br>
<br>
How do you decide what verification method to use?<br></blockquote></div><d=
iv>By embedding the right parameters in the image, probably by embedding th=
e right module, same as we do now for verify module for gnupg signatures. I=
&#39;ll try to get another stab at verification framework to see how much c=
ode it is</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt; But this is probably 2.03 material<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt; What is really a problem (or at least rather more involved) is<br>
&gt;&gt; chainloader. If secure boot is enabled, we effectively need to imp=
lement<br>
&gt;&gt; complete relocation of PE binary, bypassing EFI. I remember severa=
l<br>
&gt;&gt; interesting bugs in this code in openSUSE :)<br>
&gt;&gt;<br>
&gt;&gt; One more thing is module load. Currently patches disable it and us=
e only<br>
&gt;&gt; modules included in core.img. I think we could relax it and allow =
module<br>
&gt;&gt; loading from internal memory disk. This will allow distribute sign=
ed<br>
&gt;&gt; image as grub-mkstanalone, making available full GRUB functionalit=
y.<br>
&gt;&gt;<br>
&gt; Again, I feel like it&#39;s something for verification framework<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;<br>
<br>
</blockquote></div>

--001a114534c66253ec052d7bcbbf--

