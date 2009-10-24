Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1cCd-0005Hr-EQ
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 04:42:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1cCb-0005HV-Hp
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:42:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1cCW-0005Gl-SE
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:42:20 -0400
Received: from [199.232.76.173] (port=41094 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1cCW-0005Gi-MV
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:42:16 -0400
Received: from mail-px0-f192.google.com ([209.85.216.192]:59592)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nando4eva@gmail.com>) id 1N1cCW-0000r3-7d
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:42:16 -0400
Received: by pxi30 with SMTP id 30so2401533pxi.14
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 01:42:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=8xwfbVZMKNY2uanZGpFjWgveOaPQa5ENQxBW/OWmd/M=;
	b=O3FUdI+anfHwjVa4hBfye8Kt7NP/JiSzJwTuQVNXBXkUsdWopD8hXmE7sIbSfwrr5l
	cpCYOUiuRLMmCj2Ovya69O9Bf4BdhKmfh0YjRpNtGULzkh8YHRDL+joAzPNhiciydHWB
	55elEcvvqls7aJR+k2dwUaOm3rvLqJaqD7mZs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Kx8FN2ifcnztQwXosg2TTdOFlK9dyK8B/cd/+s/GAFFyyi53Phv0ZG8g1And4rA8cr
	UC1HFFbHnU4olMjzG788lRwVAQV1AbLzT/8JHV3CRNi/gEeH8gAvyG/pNW8N8J4li28M
	5dIqkMRAIFTPXZG57kIyodYWwzpgOxtsHql78=
MIME-Version: 1.0
Received: by 10.142.250.21 with SMTP id x21mr121255wfh.169.1256373735449; Sat, 
	24 Oct 2009 01:42:15 -0700 (PDT)
In-Reply-To: <4AE1C0E3.1090506@gmail.com>
References: <4116f8730910220433ga7d2237q8a72589713c13d94@mail.gmail.com>
	<4AE0475F.2050107@gmail.com>
	<4116f8730910230653s5f7e2bfatb17668ce91716ec@mail.gmail.com>
	<4AE1C0E3.1090506@gmail.com>
Date: Sat, 24 Oct 2009 19:42:15 +1100
Message-ID: <4116f8730910240142l35f0c204t1c6d5dcb0ca7bcd6@mail.gmail.com>
From: Nando <nando4eva@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636ed657c34e7f80476aa4e04
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Feature Request: 32-bit mem write and 'setpci -s' type command
	in menu.lst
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
X-List-Received-Date: Sat, 24 Oct 2009 08:42:22 -0000

--001636ed657c34e7f80476aa4e04
Content-Type: text/plain; charset=ISO-8859-1

Hi Vlad,

> able to do the equivalent of setpci by calculating the addresses
> > needing memory writes.
>
Except pciconf space
>

Are you saying that write_dword will not write to pciconf space?


> >
> > write_dump ADDRESS FILE
> > eg: write_dump 0xF8000000  dump_file
> >
> This has already been discussed and conclusion that it's too dangerous
> to write to FS from grub2. If it's one time operation you can just boot
> FreeDOS for it. IF it's not explain why do you need it on every boot
>
>
I've like *read* a dump file into pciexbar memory space to overcome my wifi
whitelisting. Currently doing this via a grub2 DOS Image entry explained at
http://www.wimsbios.com/phpBB2/topic9388-135.html#53650 . To have such an
ability would mean I could just add another menuitem "Ubunto [reverse
whitelisting]" and bypass the need for the DOS bootimage. This ability would
be further enhanced if a compressed dump file could be used to speed up the
process.

So I guess it should be a request for:

- 'read_dump ADDRESS FILE' for mPCIe wifi whitelsting could be done within
grub2. .
- a 'setpci' type command  to do pci-e pci-port bridge window fixups,
amongst other things.

Nando

--001636ed657c34e7f80476aa4e04
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi Vlad,<br><br><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote=
" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0=
.8ex; padding-left: 1ex;"><div>
&gt; able to do the equivalent of setpci by calculating the addresses<br>
&gt; needing memory writes. <br></div></blockquote><blockquote class=3D"gma=
il_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0=
pt 0pt 0.8ex; padding-left: 1ex;">Except pciconf space<br></blockquote><div=
>
<br>Are you saying that write_dword will not write to pciconf space?=A0 <br=
>=A0<br></div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px s=
olid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im">&gt;<br>
&gt; write_dump ADDRESS FILE<br>
&gt; eg: write_dump 0xF8000000 =A0dump_file<br>
&gt;<br>
</div>This has already been discussed and conclusion that it&#39;s too dang=
erous<br>
to write to FS from grub2. If it&#39;s one time operation you can just boot=
<br>
FreeDOS for it. IF it&#39;s not explain why do you need it on every boot<br=
><br></blockquote><div><br>
I&#39;ve like *read* a dump file into pciexbar memory space to overcome my =
wifi whitelisting. Currently doing this via a grub2 DOS Image entry explain=
ed at <a href=3D"http://www.wimsbios.com/phpBB2/topic9388-135.html#53650">h=
ttp://www.wimsbios.com/phpBB2/topic9388-135.html#53650</a> . To have such a=
n ability would mean I could just add another menuitem &quot;Ubunto [revers=
e whitelisting]&quot; and bypass the need for the DOS bootimage. This abili=
ty would be further enhanced if a compressed dump file could be used to spe=
ed up the process.<br>
<br>So I guess it should be a request for:<br><br>- &#39;read_dump ADDRESS =
FILE&#39; for mPCIe wifi whitelsting could be done within grub2. . <br>- a =
&#39;setpci&#39; type command=A0 to do pci-e pci-port bridge window fixups,=
 amongst other things.<br>
<br>Nando<br></div></div>

--001636ed657c34e7f80476aa4e04--


