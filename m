Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dNHSM-0004Xk-3M
	for mharc-grub-devel@gnu.org; Tue, 20 Jun 2017 07:36:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58439)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dNHSK-0004Xe-0Q
	for grub-devel@gnu.org; Tue, 20 Jun 2017 07:36:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dNHSI-0005jW-AB
	for grub-devel@gnu.org; Tue, 20 Jun 2017 07:36:24 -0400
Received: from mail-yb0-x234.google.com ([2607:f8b0:4002:c09::234]:33643)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dNHSI-0005jP-47
	for grub-devel@gnu.org; Tue, 20 Jun 2017 07:36:22 -0400
Received: by mail-yb0-x234.google.com with SMTP id 84so36312311ybe.0
	for <grub-devel@gnu.org>; Tue, 20 Jun 2017 04:36:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=I8JH7av3xCnLgqsWcFhv5nNP8mKYr4IZXHqZrN0dXqU=;
	b=NGPkV2WhMGtwibRK49z2eW85jtMn1e4o8tkKnONybxpNUgJOOuwKhVvwGosRNOBgQ9
	7YDRfCKWOoVsI8hC0EPO8VO/oWlUqORUNBsepjCzgJv6OHyWufQjkQV/wDUG+VkzgGza
	Y6IZWrmaOxbO+uDenkZn6BziK9zxEEmJ9ZM8H8wSO4Nny3oEblHGjWgbFI3a8hE8OZsA
	YTcfA1c544lxnVKvkuOhcSFBk7xZQVOzk5Ef7I1SWqadgqQhaXSFVj2qmcFI1ByKL/XY
	oLP6O8ETHJ03Y4JRbjJEnL7I+P7ubVRFmqvlMQZck0tQkQB1tCqDN5aUvDBrV7EJiaOO
	SsBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=I8JH7av3xCnLgqsWcFhv5nNP8mKYr4IZXHqZrN0dXqU=;
	b=HLbiZKbP2eaA+GAjqVR1MKs9GwcBQk5waYX4VRmuD1+fB7Mma/Bg6hvQA250sa9QOl
	07JKcwH5ZCdKP3FUJwUMWXueCUS3cX7Wj7y9aq3W5qwAyuEHwr60JW4ISy5833AWQX+D
	VDCyMg3NNTFKmHOsuS6VUQPN3EL5qjkO/+v5B2COpuIYRlCAuEhszTx9+6IwHbfSFtlI
	VBmot2BiJAhTobpoP/2jqjIx462DazT8mwySQ1Z+IpYNHdos0zENWnF9qR8DpZxe2jL+
	OiCq9roVV5+5t78k/CLPXaGUQaH5+tISzgIQMZ2VAQkrnIHgScfiglWn3xABF7lV9aHi
	sUnA==
X-Gm-Message-State: AKS2vOwe8rS6Tf4cvWT04FBIwwGO03VRcc9KHnx/yqNEXZLMXLHt919p
	Rzo2GoTa+OobpFJTHcQhAYyE6vl6t1ft
X-Received: by 10.37.234.77 with SMTP id o13mr23509343ybe.61.1497958580860;
	Tue, 20 Jun 2017 04:36:20 -0700 (PDT)
MIME-Version: 1.0
References: <2069177045238142622@scdbackup.webframe.org>
In-Reply-To: <2069177045238142622@scdbackup.webframe.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 20 Jun 2017 11:36:09 +0000
Message-ID: <CAEaD8JPRovdXMXMxfoXuL+LBsZfTd3WMQnuoOiNFLHb=FAzTPw@mail.gmail.com>
Subject: Re: Problems with recent Debian GNU/Hurd ISO GRUB menu graphics
To: The development of GRUB 2 <grub-devel@gnu.org>
Cc: sthibault@debian.org
Content-Type: multipart/alternative; boundary="f403045da35c19df5f055262a943"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::234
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
X-List-Received-Date: Tue, 20 Jun 2017 11:36:25 -0000

--f403045da35c19df5f055262a943
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=B2=D1=82, 20 =D0=B8=D1=8E=D0=BD. 2017 =D0=B3., 13:02 Thomas Schmitt <sc=
dbackup@gmx.net>:

> Hi,
>
> i am discussing with Samuel Thibault two riddling issues of the new
> Debian GNU/Hurd ISOs, e.g. this one of about 160 MB:
>
>
> http://ftp.ports.debian.org/debian-ports-cd/hurd-i386/debian-hurd-2017/de=
bian-hurd-2017-i386-NETINST-1.iso
>
> Those ISOs are among the very few which use GRUB for booting via BIOS.
> So i think the problems are worth to be discussed here.
> I assume that Debian maintainers of GRUB are around, too.
>
> My discussion with Samuel begins at:
>   https://lists.debian.org/debian-hurd/2017/06/msg00019.html
>
> ----------------------------------------------------------------------
> Issue 1:
>
> There is an MBR with probably x86 code after byte 446 where normally
> the partition table is located. This yields of course weird results with
> partition editors and would expose the code for being damaged by editors.
>
> The MBR is a 1:1 copy of what my Debian 8 amd64 has as
>   /usr/lib/grub/i386-pc/boot.img
>
> It gets appended a grub-mkimage result in line 53 of
>
> https://anonscm.debian.org/cgit/d-i/debian-installer.git/tree/build/util/=
x86-image
>
> The concatenated result is then submitted to xorrisofs by option -G witho=
ut
> any options to write a partition table.
>
> Questions:
>
> - Is the state of i386-pc/boot.img intentional ?
>   If yes:
>   - With what use case is it useful to have an MBR with garbled partition
>     table ?
>   - Are the bytes 446 to 509 indeed intended to be executed as x86 code ?
>
Those are only for floppies with old BIOS. If your image is over 2.88 MiB
and thus never useful on floppies, it's safe to overwrite.

>     If yes:
>     - Are there other MBR templates which do not have code in bytes 446 t=
o
>       509 but would nevertheless be suitable for getting appended a resul=
t
>       from grub-mkimage ?
>   If no:
>   - What might have went wrong with the production of i386-pc/boot.img ?
>
>
> ----------------------------------------------------------------------
> Issue 2:
>
> The GRUB menu of the ISOs when started on Debian 8 amd64 by
>
>   qemu-system-i386 -enable-kvm -m 1024 -hda
> debian-hurd-2017-i386-NETINST-1.iso
>
> appears with wrong color, pushed up by about 30 percent of image size,
> and rolled over horizontally by about 45 percent. Same effect with qemu
> option -cdrom rather than -hda.
>
> I can post an image if this cannot be reproduced easily.
>
> The first arrow key press repairs the graphics, but the second arrow key
> press brings it back into wrong state. So every second menu choice is
> visible and every other item has to be chosen blindly.
> (A nice trick is to navigate to the last item and to press arrow once
>  in vain. When moving up, the previously bad screens become good and the
>  good ones go bad.)
>
>
> The problem with qemu + SeaBIOS seems well reproducible.
> But only some versions of OVMF seem not to work well with the GRUB softwa=
re
> of the Debian 9.0.0 amd64 netinst ISO.
> Samuel posted a PNG of a garbled menu which he gets from his local OVMF,
> which the debian-hurd mailing list seems to have rejected. It's not to se=
e
> in the archives, i fear.
> My local OVMF shows the menu ok.
>
> Questions:
> - Is it known that GRUB graphics and SeaBIOS or OVMF do not go well
>   together ?
>
Never had such problems but it sounds like a problem with doublebuffering.
Can you disable double buffering and try again

> - Any ideas how to give the GNU/Hurd ISO a flawlessly working menu
>   on SeaBIOS ? (VMs are the main installation target of GNU/Hurd.)
>
>
> ----------------------------------------------------------------------
>
> Have a nice day :)
>
> Thomas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f403045da35c19df5f055262a943
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">=D0=B2=D1=82, 20 =D0=B8=
=D1=8E=D0=BD. 2017 =D0=B3., 13:02 Thomas Schmitt &lt;<a href=3D"mailto:scdb=
ackup@gmx.net">scdbackup@gmx.net</a>&gt;:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">Hi,<br>
<br>
i am discussing with Samuel Thibault two riddling issues of the new<br>
Debian GNU/Hurd ISOs, e.g. this one of about 160 MB:<br>
<br>
=C2=A0 <a href=3D"http://ftp.ports.debian.org/debian-ports-cd/hurd-i386/deb=
ian-hurd-2017/debian-hurd-2017-i386-NETINST-1.iso" rel=3D"noreferrer" targe=
t=3D"_blank">http://ftp.ports.debian.org/debian-ports-cd/hurd-i386/debian-h=
urd-2017/debian-hurd-2017-i386-NETINST-1.iso</a><br>
<br>
Those ISOs are among the very few which use GRUB for booting via BIOS.<br>
So i think the problems are worth to be discussed here.<br>
I assume that Debian maintainers of GRUB are around, too.<br>
<br>
My discussion with Samuel begins at:<br>
=C2=A0 <a href=3D"https://lists.debian.org/debian-hurd/2017/06/msg00019.htm=
l" rel=3D"noreferrer" target=3D"_blank">https://lists.debian.org/debian-hur=
d/2017/06/msg00019.html</a><br>
<br>
----------------------------------------------------------------------<br>
Issue 1:<br>
<br>
There is an MBR with probably x86 code after byte 446 where normally<br>
the partition table is located. This yields of course weird results with<br=
>
partition editors and would expose the code for being damaged by editors.<b=
r>
<br>
The MBR is a 1:1 copy of what my Debian 8 amd64 has as<br>
=C2=A0 /usr/lib/grub/i386-pc/boot.img<br>
<br>
It gets appended a grub-mkimage result in line 53 of<br>
=C2=A0 <a href=3D"https://anonscm.debian.org/cgit/d-i/debian-installer.git/=
tree/build/util/x86-image" rel=3D"noreferrer" target=3D"_blank">https://ano=
nscm.debian.org/cgit/d-i/debian-installer.git/tree/build/util/x86-image</a>=
<br>
<br>
The concatenated result is then submitted to xorrisofs by option -G without=
<br>
any options to write a partition table.<br>
<br>
Questions:<br>
<br>
- Is the state of i386-pc/boot.img intentional ?<br>
=C2=A0 If yes:<br>
=C2=A0 - With what use case is it useful to have an MBR with garbled partit=
ion<br>
=C2=A0 =C2=A0 table ?<br>
=C2=A0 - Are the bytes 446 to 509 indeed intended to be executed as x86 cod=
e ?<br></blockquote></div><div>Those are only for floppies with old BIOS. I=
f your image is over 2.88 MiB and thus never useful on floppies, it&#39;s s=
afe to overwrite.</div><div class=3D"gmail_quote"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">
=C2=A0 =C2=A0 If yes:<br>
=C2=A0 =C2=A0 - Are there other MBR templates which do not have code in byt=
es 446 to<br>
=C2=A0 =C2=A0 =C2=A0 509 but would nevertheless be suitable for getting app=
ended a result<br>
=C2=A0 =C2=A0 =C2=A0 from grub-mkimage ?<br>
=C2=A0 If no:<br>
=C2=A0 - What might have went wrong with the production of i386-pc/boot.img=
 ?<br>
<br>
<br>
----------------------------------------------------------------------<br>
Issue 2:<br>
<br>
The GRUB menu of the ISOs when started on Debian 8 amd64 by<br>
<br>
=C2=A0 qemu-system-i386 -enable-kvm -m 1024 -hda debian-hurd-2017-i386-NETI=
NST-1.iso<br>
<br>
appears with wrong color, pushed up by about 30 percent of image size,<br>
and rolled over horizontally by about 45 percent. Same effect with qemu<br>
option -cdrom rather than -hda.<br>
<br>
I can post an image if this cannot be reproduced easily.<br>
<br>
The first arrow key press repairs the graphics, but the second arrow key<br=
>
press brings it back into wrong state. So every second menu choice is<br>
visible and every other item has to be chosen blindly.<br>
(A nice trick is to navigate to the last item and to press arrow once<br>
=C2=A0in vain. When moving up, the previously bad screens become good and t=
he<br>
=C2=A0good ones go bad.)<br>
<br>
<br>
The problem with qemu + SeaBIOS seems well reproducible.<br>
But only some versions of OVMF seem not to work well with the GRUB software=
<br>
of the Debian 9.0.0 amd64 netinst ISO.<br>
Samuel posted a PNG of a garbled menu which he gets from his local OVMF,<br=
>
which the debian-hurd mailing list seems to have rejected. It&#39;s not to =
see<br>
in the archives, i fear.<br>
My local OVMF shows the menu ok.<br>
<br>
Questions:<br>
- Is it known that GRUB graphics and SeaBIOS or OVMF do not go well<br>
=C2=A0 together ?<br></blockquote></div><div>Never had such problems but it=
 sounds like a problem with doublebuffering. Can you disable double bufferi=
ng and try again</div><div class=3D"gmail_quote"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
- Any ideas how to give the GNU/Hurd ISO a flawlessly working menu<br>
=C2=A0 on SeaBIOS ? (VMs are the main installation target of GNU/Hurd.)<br>
<br>
<br>
----------------------------------------------------------------------<br>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--f403045da35c19df5f055262a943--

