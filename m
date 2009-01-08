Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKj3A-0006J6-7v
	for mharc-grub-devel@gnu.org; Wed, 07 Jan 2009 19:47:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKj39-0006Iy-16
	for grub-devel@gnu.org; Wed, 07 Jan 2009 19:47:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKj35-0006Im-Ij
	for grub-devel@gnu.org; Wed, 07 Jan 2009 19:47:01 -0500
Received: from [199.232.76.173] (port=41016 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKj35-0006Ij-Cb
	for grub-devel@gnu.org; Wed, 07 Jan 2009 19:46:59 -0500
Received: from fk-out-0910.google.com ([209.85.128.189]:4987)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LKj34-00055h-OY
	for grub-devel@gnu.org; Wed, 07 Jan 2009 19:46:59 -0500
Received: by fk-out-0910.google.com with SMTP id 18so4580703fkq.10
	for <grub-devel@gnu.org>; Wed, 07 Jan 2009 16:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=XSVLBymJjMMEt93PNpY0QDz7FVlaG4or9dMAgd1oUWI=;
	b=UBoUI1xQgw7B+zBR76TVkewXAuurHtK2RxhNlycOPMzikudMaK0arn6yULH6EwYTnq
	OmyoU3QnI6X6efEG+bL5VmVQCwTvbL+9Dx3Kt0+IZW5lv31Wu6pgmVXBr7tx+FHmSSus
	xtU3wWIVGZIbJSyuAJSmB03t/tnVnxLjvibC0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=BsTomcKte47Hh35Zlcpjmlz6Qyu5R90r19y9Wb5OCHPtDBKFTV+WwLUVnl6q0M7W9Z
	5EWZ9QSdg0pS5AzSPVKihpUyXvGXfZrcfhqK56w7iM8w+GShn5SKcGcfWWTyOFyF1Pmd
	HhM8dmUFIWvqOFoJq4mvlnOhgYRcB/2Jy8Cl8=
Received: by 10.181.135.5 with SMTP id m5mr9090164bkn.171.1231375615877;
	Wed, 07 Jan 2009 16:46:55 -0800 (PST)
Received: by 10.181.5.11 with HTTP; Wed, 7 Jan 2009 16:46:55 -0800 (PST)
Message-ID: <48f46e890901071646m73fc04c3v6c0f6120373db204@mail.gmail.com>
Date: Thu, 8 Jan 2009 11:46:55 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200901071534.04049.turkersezer@tsdesign.info>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_36381_1808296.1231375615867"
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901062054i3bfbcf52l17320cecc540b6b1@mail.gmail.com>
	<200901071534.04049.turkersezer@tsdesign.info>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 08 Jan 2009 00:47:03 -0000

------=_Part_36381_1808296.1231375615867
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

If not using refit, but using 'bless' from macosx - then grub.efi needs to
be in an hfsplus partition on the usb stick.

The built grub efi i386 tarball I use for macbook2,1 is on the ubuntu forum
site, should suffice to show if you need x86_64.

grub2 EFI boot loader
http://ubuntuforums.org/showthread.php?t=3D995704


On Thu, Jan 8, 2009 at 12:34 AM, T=FCrker SEZER <turkersezer@tsdesign.info>=
wrote:

> On Wednesday 07 January 2009 06:54:47 peter cros wrote:
> > grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1
> > MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks, b=
ut
> > no reports   for Apple xserver, Imac or Mac Pro.
>
> I have a clean xserve 8-core. I havent installed any service on it, yet. =
So
> i
> can test grub2, x86_64-efi etc.
>
> I tried to use steps at http://grub.enbug.org/TestingOnEFI address. But
> xserve
> doesnt accept my usb stick as a bootable media. (at startup, i hold optio=
n
> key, there is only my harddisks)
>
> If you tell me more way about testing grub2 on efi, i can do these tests.
>
>
> T=FCrker Sezer
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_36381_1808296.1231375615867
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<div>If not using refit, but using &#39;bless&#39; from macosx - then grub.=
efi needs to be in an hfsplus partition on the usb stick.</div><div><br></d=
iv><div>The built grub efi i386 tarball I use for macbook2,1 is on the ubun=
tu forum site, should suffice to show if you need x86_64.&nbsp;</div>
<div><br></div><div>grub2 EFI boot loader</div><div><a href=3D"http://ubunt=
uforums.org/showthread.php?t=3D995704">http://ubuntuforums.org/showthread.p=
hp?t=3D995704</a></div><div><br></div><br><div class=3D"gmail_quote">On Thu=
, Jan 8, 2009 at 12:34 AM, T=FCrker SEZER <span dir=3D"ltr">&lt;<a href=3D"=
mailto:turkersezer@tsdesign.info">turkersezer@tsdesign.info</a>&gt;</span> =
wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;"><div class=3D"Ih2E3d">On Wednesday 07 Janua=
ry 2009 06:54:47 peter cros wrote:<br>
&gt; grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1<br>
&gt; MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks, =
but<br>
&gt; no reports &nbsp; for Apple xserver, Imac or Mac Pro.<br>
<br>
</div>I have a clean xserve 8-core. I havent installed any service on it, y=
et. So i<br>
can test grub2, x86_64-efi etc.<br>
<br>
I tried to use steps at <a href=3D"http://grub.enbug.org/TestingOnEFI" targ=
et=3D"_blank">http://grub.enbug.org/TestingOnEFI</a> address. But xserve<br=
>
doesnt accept my usb stick as a bootable media. (at startup, i hold option<=
br>
key, there is only my harddisks)<br>
<br>
If you tell me more way about testing grub2 on efi, i can do these tests.<b=
r>
<font color=3D"#888888"><br>
<br>
T=FCrker Sezer<br>
</font><div><div></div><div class=3D"Wj3C7c"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

------=_Part_36381_1808296.1231375615867--


