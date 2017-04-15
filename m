Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1czR4x-0001r1-QG
	for mharc-grub-devel@gnu.org; Sat, 15 Apr 2017 13:01:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36729)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1czR4v-0001qu-8j
	for grub-devel@gnu.org; Sat, 15 Apr 2017 13:01:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1czR4u-0000E7-7K
	for grub-devel@gnu.org; Sat, 15 Apr 2017 13:01:41 -0400
Received: from mail-yw0-x232.google.com ([2607:f8b0:4002:c05::232]:35219)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1czR4u-0000Ds-21
	for grub-devel@gnu.org; Sat, 15 Apr 2017 13:01:40 -0400
Received: by mail-yw0-x232.google.com with SMTP id u70so1942183ywe.2
	for <grub-devel@gnu.org>; Sat, 15 Apr 2017 10:01:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=RaAwTCtUtE2WoPzOz20FGGta8a1TJgeVbDDlNISPpRk=;
	b=hfwSRgLVD/HKqKNAx2yiVtE2sLDVFyIyZ1GtDEKNzoF5pzJuIjyohMy1CAeoMUbTeu
	BBioZVfvQSITdhTuSvn/vEF8hCTYvdkwqtM1fUEr/brbV9i56o7CpfUS+x7anCoQ4qoY
	aJdTxTvkLPmausRSOIBVvtOZPBA+WmFmeDfjbgQXxlQIkmqmZJnbeMbm4mttqeNytnQ9
	iZdclEBMaJ2k04TIVuc9jALtJZCOmfiJB45EQv6oPSB/k3YrbhaNGy8SVS0Iizxe1VJ+
	nv7btyiZoh0deo4Loj6tH1MDG0tajq1USoqbWAd68xrD9o3fNrmMJvcHul1Zn/LgWgWS
	wJww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=RaAwTCtUtE2WoPzOz20FGGta8a1TJgeVbDDlNISPpRk=;
	b=YBJ9qPfR/rs1G6K16t8/kMnkwTMb11GjYBSGNoDgYmuIP4mbDM8dAiTFLx1g2m7BrG
	1S0vs3nLujwP3tz2OZznHL/INsx2eQ6BHyJ+8X3OGWtDiGZi4yX0bftT3Om9NwicvQil
	MOYFKvN5PJPFLMkICD9zl+4EieR4iQDhM9T8JFkQ3SwyOouOk+VjokmsRAg08ibxfvkW
	LvAff1Sqr0ihy3ZFcKfj0mtgi79gmUxpddA4ZH6VacK/qwoJfaE0qqvXo2vtiyG4Y6k/
	T2Hkdqwo6YkH003mkQ04DuuX+Gwo5nkvTyeKYTeGDYJVgM1lACKlBzgVgsEegWTdQUnX
	tMag==
X-Gm-Message-State: AN3rC/4DI8s40TyixQ7/WC0sZVxHWX2co1bgz8bikZh3haBWGKNhoJD8
	7WKUN+idmHgkL2Vj7PhvdTmKMr1Hm55h
X-Received: by 10.129.4.134 with SMTP id 128mr11356871ywe.109.1492275699207;
	Sat, 15 Apr 2017 10:01:39 -0700 (PDT)
MIME-Version: 1.0
References: <1492274848.2222.118.camel@users.sourceforge.net>
In-Reply-To: <1492274848.2222.118.camel@users.sourceforge.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 15 Apr 2017 17:01:28 +0000
Message-ID: <CAEaD8JMjZGdzq5G_1iLRX1ETmHfWvDtnwbEbFfyAB4qZP-JPoA@mail.gmail.com>
Subject: Re: How to deal with `multiboot` and compressed files
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113f572af5541c054d37823c
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::232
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
X-List-Received-Date: Sat, 15 Apr 2017 17:01:42 -0000

--001a113f572af5541c054d37823c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, Apr 16, 2017, 02:48 Paul Menzel <paulepanter@users.sourceforge.net>
wrote:

> Dear GRUB folks,
>
>
> The payloads for coreboot are normally LZMA compressed, as there is
> only little room on a flash ROM chip. Vladimir adapted SeaBIOS so it=E2=
=80=99s
> Multiboot compatible, so that SeaBIOS and the VGA Option can be easily
> loaded from the hard disk, and not the flash ROM chip.
>
> Trying to load such a compressed with the multiboot command=C2=B9, it doe=
s
> abort with the message, that the Multiboot header cannot be found.
>
Coreboot SELF format is not multiboot-compatible.

>
> Is the the multiboot command supposed to be able to deal with
> compressed files?
>
> If not, could you please tell me, if there is a way to load such a
> compressed file, and how?
>
>
> Thanks,
>
> Paul
>
>
> =C2=B9 By the way, the command `multiboot` and `multiboot2` are not liste=
d
> in the overview of the GRUB manual [1].
>
>
> [1]
> https://www.gnu.org/software/grub/manual/html_node/Command_002dline-and-m=
enu-entry-commands.html#Command_002dline-and-menu-entry-commands
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113f572af5541c054d37823c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sun, Apr 16, 2017, 0=
2:48 Paul Menzel &lt;<a href=3D"mailto:paulepanter@users.sourceforge.net">p=
aulepanter@users.sourceforge.net</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">Dear GRUB folks,<br>
<br>
<br>
The payloads for coreboot are normally LZMA compressed, as there is<br>
only little room on a flash ROM chip. Vladimir adapted SeaBIOS so it=E2=80=
=99s<br>
Multiboot compatible, so that SeaBIOS and the VGA Option can be easily<br>
loaded from the hard disk, and not the flash ROM chip.<br>
<br>
Trying to load such a compressed with the multiboot command=C2=B9, it does<=
br>
abort with the message, that the Multiboot header cannot be found.<br></blo=
ckquote></div><div>Coreboot SELF format is not multiboot-compatible.</div><=
div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Is the the multiboot command supposed to be able to deal with<br>
compressed files?<br>
<br>
If not, could you please tell me, if there is a way to load such a<br>
compressed file, and how?<br>
<br>
<br>
Thanks,<br>
<br>
Paul<br>
<br>
<br>
=C2=B9 By the way, the command `multiboot` and `multiboot2` are not listed<=
br>
in the overview of the GRUB manual [1].<br>
<br>
<br>
[1] <a href=3D"https://www.gnu.org/software/grub/manual/html_node/Command_0=
02dline-and-menu-entry-commands.html#Command_002dline-and-menu-entry-comman=
ds" rel=3D"noreferrer" target=3D"_blank">https://www.gnu.org/software/grub/=
manual/html_node/Command_002dline-and-menu-entry-commands.html#Command_002d=
line-and-menu-entry-commands</a>___________________________________________=
____<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a113f572af5541c054d37823c--

