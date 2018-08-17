Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fqhNK-0008OO-8G
	for mharc-grub-devel@gnu.org; Fri, 17 Aug 2018 12:13:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40741)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fqhNI-0008LV-BQ
	for grub-devel@gnu.org; Fri, 17 Aug 2018 12:13:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fqhLa-0005TT-Cw
	for grub-devel@gnu.org; Fri, 17 Aug 2018 12:11:35 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534]:41218)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1fqhLa-0005T4-5t
	for grub-devel@gnu.org; Fri, 17 Aug 2018 12:11:34 -0400
Received: by mail-ed1-x534.google.com with SMTP id s24-v6so4817029edr.8
	for <grub-devel@gnu.org>; Fri, 17 Aug 2018 09:11:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=cWc+m1f6+8FD6hAPrIGjmUf1e/XKKaIy1XVaGIm2iHw=;
	b=iMLG1Xp5AZK2SNYT5ufuy9aA6KWrGM8MPgF96rIkcDBnTx+U7Iuuuu7hxSgR6zMs2I
	ZCTy91jR8VTYKeajKTDKrKJuXeWr5hJTIyj+oRVCOkC8JdaZArHiTiNCZuRLIDJHD36N
	3uu9NHUetiGrO8XZrHk4KzBRMffOOFybVadWtmxG034jgpjZaHdUL9xBGm4z2Vp+nTz0
	JfFIBj5Hu8f9ST6LOcImvhhGmLxFb6A43Xip47xy0apwGS1w42KH9SbR1Ql8awOxGn52
	Hxw6ZJuGQoM3niT+ICfX5ZRDX12tm4lTjT0zPMAbs702WR204so3/5iXo/xWzmR79GBt
	nG3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=cWc+m1f6+8FD6hAPrIGjmUf1e/XKKaIy1XVaGIm2iHw=;
	b=ruF27YHPNnLzX6Pn9wOlrZS6TiHJDiqfxi630EEc7Y0LDTaMl7wNfm31RHEam2LjKw
	1Hg1lU+uHQRoF9lbyjdoJ0jLmpXgGi7EPMVGWc3H2cItoKZjMWFNEQe7zXgqxcW6WIwV
	i6NIzRwXQAmouMUWastdNRMPqvD7gAMCxhOcpEjg34lpG71dnGQmeLqSfZrz8UkjO6VT
	5uBkn3jqkMQrEFjwTlusPAlOe9CSYNG5atPGU7JGqMA+atp1oW9QDEha5FgHTQ3JV3zf
	K6PP+vKjoeH8Beaz9aB6qd3zMIHnvvno588899rN+k8x8biLdm7uf1R/agYV7F5ocwGl
	z8vg==
X-Gm-Message-State: AOUpUlFeLpfXjc14fyHrHEDeSNLQdbA1XJIoo5HaVshR/K4VBQCFrzv6
	ZwLbdVqc0j/+hS7AI6hjf5F5dl/d0x2dWqVEJ8XB55QU
X-Google-Smtp-Source: AA+uWPxV4e52XNbt/1ysvIklbhVFEO8qQeWBfmLToPsZYWSBLiuJ8S61PHjiefd5EXede7jqt7lASJRojvylU3xx4Vo=
X-Received: by 2002:a50:b306:: with SMTP id
	q6-v6mr41927862edd.264.1534522292660; 
	Fri, 17 Aug 2018 09:11:32 -0700 (PDT)
MIME-Version: 1.0
References: <171d135e-4f54-5253-e06c-60d09b64e7aa@ionic.de>
In-Reply-To: <171d135e-4f54-5253-e06c-60d09b64e7aa@ionic.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 17 Aug 2018 18:11:21 +0200
Message-ID: <CAEaD8JNum6fhS1JZ6Vt99n=GHmmQ7kP1wo3rjy=ObTMgg+i2fA@mail.gmail.com>
Subject: Re: Legacy Firmware/INT 13H supporting >512 byte sectors?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000276f540573a3d0f3"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::534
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
X-List-Received-Date: Fri, 17 Aug 2018 16:13:21 -0000

--000000000000276f540573a3d0f3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 17 =D0=B0=D0=B2=D0=B3. 2018 =D0=B3., 17:14 Mihai Moldovan <io=
nic@ionic.de>:

> Hi
>
>
> Just a quick question: did anyone ever come up a BIOS firmware that
> supports
> sector sizes higher than 512 bytes (say 4096 bytes)?
>
Sure. Any BIOS able to read CD supports 2K sectors.
If you mean HDD then I have never seen one. I wrote support for non-512B
sectors in GRUB but so far it's untested as I couldn't find such a BIOS

>
>
>
> Mihai
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000276f540573a3d0f3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">=D0=BF=D1=82, 17 =D0=B0=
=D0=B2=D0=B3. 2018 =D0=B3., 17:14 Mihai Moldovan &lt;<a href=3D"mailto:ioni=
c@ionic.de">ionic@ionic.de</a>&gt;:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>Hi<br>
<br>
<br>
Just a quick question: did anyone ever come up a BIOS firmware that support=
s<br>
sector sizes higher than 512 bytes (say 4096 bytes)?<br></blockquote></div>=
<div>Sure. Any BIOS able to read CD supports 2K sectors.</div><div>If you m=
ean HDD then I have never seen one. I wrote support for non-512B sectors in=
 GRUB but so far it&#39;s untested as I couldn&#39;t find such a BIOS</div>=
<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
<br>
<br>
Mihai<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--000000000000276f540573a3d0f3--

