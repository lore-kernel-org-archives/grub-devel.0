Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TrSE3-0004cR-8o
	for mharc-grub-devel@gnu.org; Sat, 05 Jan 2013 06:47:43 -0500
Received: from eggs.gnu.org ([208.118.235.92]:40514)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1TrSE1-0004bo-7w
	for grub-devel@gnu.org; Sat, 05 Jan 2013 06:47:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1TrSE0-0005XX-4h
	for grub-devel@gnu.org; Sat, 05 Jan 2013 06:47:41 -0500
Received: from mail-pa0-f49.google.com ([209.85.220.49]:39223)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1TrSDz-0005XN-Sw
	for grub-devel@gnu.org; Sat, 05 Jan 2013 06:47:40 -0500
Received: by mail-pa0-f49.google.com with SMTP id bi1so9738504pad.22
	for <grub-devel@gnu.org>; Sat, 05 Jan 2013 03:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=SWiCZXHkXpkgH+nB3lLV/bHbWWRAbWEGrtEGUjIf0KU=;
	b=acX0bfuX//ii/n2XLjI12CFWKUbynfinYK6t3JbQ/SOJSKjL49itNbkCFBaJ6912GB
	x0YC/4MXkGnfgEsJb1I/AB77N8upTg63HFl3wRrYAFCIoLPBPyX+4jhijxBzhLmyq4cZ
	8QLG7xld/BuBrAeMWyHH/pJlbFGkl3hUZ2Y8NiPO6LvTTs8n0EKFwnSYv0Tyd4ZLukjD
	n7coVbTi9X0BXg6nF6LQ7ELJwLC9jSgLtq+bfvn1mUWXoNqv+dIBfqlVMapuWC6Xy8g+
	qpumHEL+NgvAnIph393nNgi7UXi8j5Ls4x+vzXPQTKTKLXnpN/IB3dVl1GZAYGnB//8a
	GoVw==
Received: by 10.66.76.6 with SMTP id g6mr162422262paw.61.1357386458330; Sat,
	05 Jan 2013 03:47:38 -0800 (PST)
MIME-Version: 1.0
Received: by 10.66.193.195 with HTTP; Sat, 5 Jan 2013 03:47:18 -0800 (PST)
In-Reply-To: <20130105132855.3ec74e3a@opensuse.site>
References: <20130105132855.3ec74e3a@opensuse.site>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Sat, 5 Jan 2013 17:17:18 +0530
Message-ID: <CAMPnHXzkoux95+4SABShTsTddN6Z4R0qaGamPb8EXt30_zWFkg@mail.gmail.com>
Subject: Re: Detecting running platform (specifically EFI) during runtime?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d042f9c28abf70004d289292d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.220.49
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
X-List-Received-Date: Sat, 05 Jan 2013 11:47:42 -0000

--f46d042f9c28abf70004d289292d
Content-Type: text/plain; charset=UTF-8

On Sat, Jan 5, 2013 at 2:58 PM, Andrey Borzenkov <arvidjaar@gmail.com>wrote:

> Is it possible to check at run-time on which platform we are running.
> Specifically, any way to distinguish between EFI and legacy BIOS?
>
> TIA
>
> -andrey
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

Something like below should work (requires grub 2.00, not 1.99):

[CODE - part of grub.cfg]
if [ "${grub_platform}" == "efi" ]; then
    set _GRUB_PLATFORM="UEFI"

    if [ "${grub_cpu}" == "x86_64" ]; then
        set _UEFI_ARCH="x64"
    fi

    if [ "${grub_cpu}" == "i386" ]; then
        set _UEFI_ARCH="ia32"
    fi

    insmod efi_gop
    insmod efi_uga
fi

if [ "${grub_platform}" == "pc" ]; then
    set _GRUB_PLATFORM="BIOS"

    insmod vbe
    insmod vga
fi
[/CODE]

Regards.

Keshav

--f46d042f9c28abf70004d289292d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">On Sat, Jan 5, 2013 at 2:58 PM, Andrey Borzenkov <span dir=
=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvid=
jaar@gmail.com</a>&gt;</span> wrote:<br><div class=3D"gmail_extra"><div cla=
ss=3D"gmail_quote">

<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex">Is it possible to check at run-time on which platform we a=
re running.<br>


Specifically, any way to distinguish between EFI and legacy BIOS?<br>
<br>
TIA<br>
<br>
-andrey<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br></div><div class=3D"gmail_extra" style>Something lik=
e below should work (requires grub 2.00, not 1.99):</div><div class=3D"gmai=
l_extra" style><br></div><div class=3D"gmail_extra" style>[CODE - part of g=
rub.cfg]</div>

<div class=3D"gmail_extra" style><div class=3D"gmail_extra">if [ &quot;${gr=
ub_platform}&quot; =3D=3D &quot;efi&quot; ]; then</div><div class=3D"gmail_=
extra" style>=C2=A0 =C2=A0 set _GRUB_PLATFORM=3D&quot;UEFI&quot;</div><div =
class=3D"gmail_extra" style>

=C2=A0 =C2=A0=C2=A0</div><div class=3D"gmail_extra">=C2=A0 =C2=A0 if [ &quo=
t;${grub_cpu}&quot; =3D=3D &quot;x86_64&quot; ]; then</div><div class=3D"gm=
ail_extra">=C2=A0 =C2=A0 =C2=A0 =C2=A0 set _UEFI_ARCH=3D&quot;x64&quot;</di=
v><div class=3D"gmail_extra">=C2=A0 =C2=A0 fi</div><div class=3D"gmail_extr=
a">

=C2=A0 =C2=A0=C2=A0</div><div class=3D"gmail_extra"><div class=3D"gmail_ext=
ra">=C2=A0 =C2=A0 if [ &quot;${grub_cpu}&quot; =3D=3D &quot;i386&quot; ]; t=
hen</div><div class=3D"gmail_extra">=C2=A0 =C2=A0 =C2=A0 =C2=A0 set _UEFI_A=
RCH=3D&quot;ia32&quot;</div><div class=3D"gmail_extra">

=C2=A0 =C2=A0 fi</div></div><div class=3D"gmail_extra">=C2=A0 =C2=A0=C2=A0<=
/div><div class=3D"gmail_extra">=C2=A0 =C2=A0 insmod efi_gop</div><div clas=
s=3D"gmail_extra">=C2=A0 =C2=A0 insmod efi_uga</div><div class=3D"gmail_ext=
ra">fi</div><div class=3D"gmail_extra"><br></div><div class=3D"gmail_extra"=
>

if [ &quot;${grub_platform}&quot; =3D=3D &quot;pc&quot; ]; then</div><div c=
lass=3D"gmail_extra" style>=C2=A0 =C2=A0 set _GRUB_PLATFORM=3D&quot;BIOS&qu=
ot;</div><div class=3D"gmail_extra" style>=C2=A0 =C2=A0=C2=A0</div><div cla=
ss=3D"gmail_extra" style>=C2=A0 =C2=A0 insmod vbe</div>

<div class=3D"gmail_extra">=C2=A0 =C2=A0 insmod vga</div><div class=3D"gmai=
l_extra" style>fi</div><div class=3D"gmail_extra" style>[/CODE]</div><div c=
lass=3D"gmail_extra" style><br></div><div class=3D"gmail_extra" style>Regar=
ds.</div><div class=3D"gmail_extra" style>

<br></div><div class=3D"gmail_extra" style>Keshav</div></div></div>

--f46d042f9c28abf70004d289292d--

