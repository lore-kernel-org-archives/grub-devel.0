Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dQZEe-0002gH-RM
	for mharc-grub-devel@gnu.org; Thu, 29 Jun 2017 09:11:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42637)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dQZEY-0002ck-Sy
	for grub-devel@gnu.org; Thu, 29 Jun 2017 09:11:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dQZER-00082j-Sg
	for grub-devel@gnu.org; Thu, 29 Jun 2017 09:11:46 -0400
Received: from mail-yw0-x231.google.com ([2607:f8b0:4002:c05::231]:36689)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dQZER-0007zg-Jq
	for grub-devel@gnu.org; Thu, 29 Jun 2017 09:11:39 -0400
Received: by mail-yw0-x231.google.com with SMTP id t127so36652736ywc.3
	for <grub-devel@gnu.org>; Thu, 29 Jun 2017 06:11:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=42MJn1/vnys+vjkYSPupuiwiB9TGemBe0RuctRvuhYQ=;
	b=W0eG9c3Pl5BWEvPgHzF8AvJb3/Is32gTkwQtJX172B0/GEECD69Y0rIoPVlYWRpAq9
	ws4/tbDNxG4BVisKHFjd2iDg5tCW0T4AggFt2rhXpkrbWXaGHxWa/lG6rBAWc+ZDOtla
	xlNFl+N+2evUzSARUFvNK+9vqx7PkIzTUw7EfWiB4F4ZyhOLk5ms3nBRUasiaGiYxJV2
	5QyzZS7+OEhsZf4zH/m7zt4k4D+hFTG6Ol2eC07ELmaf4TV95Gmye+kqLrcaREj5wz9b
	TTrAca628YofOG+3O35w4Ltfax9wPME3P3/gwOM3cgAo4f6AQO7dK88PBNlD4x43+SPw
	f7BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=42MJn1/vnys+vjkYSPupuiwiB9TGemBe0RuctRvuhYQ=;
	b=bVfpmq+DbRq8+wDBx6c3EGb5OKhK8sA/QYTatdil5oVsRkQPs+h/V49bqdyg5+A8R9
	MPX0T8onM2czP55cbUGQFRhfEy3AtWynFnKLs/yZGsuvNQjHT88lkElVKTouRc4233wU
	e4Hki6dLp9D8KNCdeJIriMm1eKJFnYmFtYkBbvuxBaBvzLWMFFcxvdqAoCSE+QREUNOn
	7MMgKkW0d0Bnrp21QJ9EvgDuGKUP2YRVHZmPyNLAGOni7fEVY5N3KXmAkOBN3Ts68oic
	FzY8n1E8S7fPDicdEjbJLq/9ZVVYIDQmwkUwUfTwokH0iGYQKpqKZm9V5Ke0ebdEh13q
	psCg==
X-Gm-Message-State: AKS2vOxDPgyvIIHyENLqARlBP8+1miMWp2gL7GRi15zQ2DRn8tP+aNDn
	zAqy5h9sIezv9IglximmA1Qk2i4oeS59
X-Received: by 10.13.217.12 with SMTP id b12mr12598324ywe.105.1498741897465;
	Thu, 29 Jun 2017 06:11:37 -0700 (PDT)
MIME-Version: 1.0
References: <9EFDF862436D5041AD8D822C06211F1501477A17@PTW-EX-36.PEGA.CORP.PEGATRON>
In-Reply-To: <9EFDF862436D5041AD8D822C06211F1501477A17@PTW-EX-36.PEGA.CORP.PEGATRON>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 29 Jun 2017 13:11:26 +0000
Message-ID: <CAEaD8JMm2bLkMrUqiyScxP1Y+e=aE9XWjTr+KZX4QsM0xPRGXQ@mail.gmail.com>
Subject: Re: no login prompt for the serial com port
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?B?SmFjazMgSHVhbmco6buD5rC45YKRX1BlZ2F0cm9uKQ==?=
	<Jack3_Huang@pegatroncorp.com>
Content-Type: multipart/alternative; boundary="001a114fd7746895e40553190a1c"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::231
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
X-List-Received-Date: Thu, 29 Jun 2017 13:11:52 -0000

--001a114fd7746895e40553190a1c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=B2=D1=82, 27 =D0=B8=D1=8E=D0=BD. 2017 =D0=B3., 16:02 Hilbert Tu(=E6=9D=
=9C=E7=9D=BF=E5=93=B2_Pegatron) <
Hilbert_Tu@pegatroncorp.com>:

> Hi there,
>
>
>
> I use grub as coreboot=E2=80=99s payload and successfully get the =E2=80=
=9Cgrub>=E2=80=9D prompt.
> Then I use following commands try to bring-up my linux kernel:
>

>
> *set isofile=3D"/core-image-minimal-mohonpeak64.iso"*
>
> *loopback loop (usb0,1)$isofile*
>
> *linux (loop)/vmlinuz root=3D/dev/ram0 iso-scan/filename=3D${isofile}
> console=3Dtty1 console=3DttyS1,115200n8  ramdisk_size=3D102400*
>
> *initrd (loop)/initrd*
>
> *boot*
>
>
>
> The boot process was successful until the last step and before displaying
> login prompt, only one blinking cursor left
>
This is outside of grub scope. I suggest googling inittab and getty

> . I expect it was redirected to other serial port but I don=E2=80=99t kno=
w how to
> connect to it. Following is my grub.cfg:
>
>
>
> *serial --unit=3D1 --speed=3D115200 --word=3D8 --parity=3Dno --stop=3D1*
>
> *terminal_input --append  serial*
>
> *terminal_output --append serial*
>
>
>
> *#*
>
> *# Sample GRUB configuration file*
>
> *#*
>
>
>
> *echo 'Hello world!'*
>
> *# Boot automatically after 30 secs.*
>
> *set timeout=3D30*
>
>
>
> Is there someone that can help? Thanks.
>
>
>
> -Hilbert
> This e-mail and its attachment may contain PEGATRON Corp information that
> is confidential or privileged, and are solely for the use of the individu=
al
> to whom this e-mail is addressed. If you are not the intended recipient o=
r
> have received it accidentally, please immediately notify the sender by
> reply e-mail and destroy all copies of this email and its attachment.
> Please be advised that any unauthorized use, disclosure, distribution or
> copying of this email or its attachment is strictly prohibited.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114fd7746895e40553190a1c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">=D0=B2=D1=82, 27 =D0=B8=
=D1=8E=D0=BD. 2017 =D0=B3., 16:02 Hilbert Tu(=E6=9D=9C=E7=9D=BF=E5=93=B2_Pe=
gatron) &lt;<a href=3D"mailto:Hilbert_Tu@pegatroncorp.com">Hilbert_Tu@pegat=
roncorp.com</a>&gt;:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">





<div lang=3D"ZH-TW" link=3D"blue" vlink=3D"purple">
<div class=3D"m_-5825552993414839010WordSection1">
<p class=3D"MsoNormal"><span lang=3D"EN-US">Hi there,<u></u><u></u></span><=
/p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">I use grub as coreboot=E2=80=99=
s payload and successfully get the =E2=80=9Cgrub&gt;=E2=80=9D prompt. Then =
I use following commands try to bring-up my linux kernel:</span></p></div><=
/div></blockquote></div><div class=3D"gmail_quote"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex"><div lang=3D"ZH-TW" link=3D"blue" vlink=3D"purple"><div class=3D"m_-=
5825552993414839010WordSection1"><p class=3D"MsoNormal"><span lang=3D"EN-US=
"><u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">set isofile=3D&quot;/core-im=
age-minimal-mohonpeak64.iso&quot;<u></u><u></u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">loopback loop (usb0,1)$isofi=
le<u></u><u></u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">linux (loop)/vmlinuz root=3D=
/dev/ram0 iso-scan/filename=3D${isofile} console=3Dtty1 console=3DttyS1,115=
200n8=C2=A0 ramdisk_size=3D102400<u></u><u></u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">initrd (loop)/initrd<u></u><=
u></u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">boot<u></u><u></u></span></i=
></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">The boot process was successful=
 until the last step and before displaying login prompt, only one blinking =
cursor left</span></p></div></div></blockquote></div><div>This is outside o=
f grub scope. I suggest googling inittab and getty</div><div class=3D"gmail=
_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex"><div lang=3D"ZH-TW" link=3D"blue" vl=
ink=3D"purple"><div class=3D"m_-5825552993414839010WordSection1"><p class=
=3D"MsoNormal"><span lang=3D"EN-US">. I expect it was redirected to other s=
erial port but I don=E2=80=99t know how to connect to it. Following is
 my grub.cfg:<u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">serial --unit=3D1 --speed=3D=
115200 --word=3D8 --parity=3Dno --stop=3D1<u></u><u></u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">terminal_input --append=C2=
=A0 serial<u></u><u></u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">terminal_output --append ser=
ial<u></u><u></u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US"><u></u>=C2=A0<u></u></span><=
/i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">#<u></u><u></u></span></i></=
p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US"># Sample GRUB configuration =
file<u></u><u></u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">#<u></u><u></u></span></i></=
p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US"><u></u>=C2=A0<u></u></span><=
/i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">echo &#39;Hello world!&#39;<=
u></u><u></u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US"># Boot automatically after 3=
0 secs.<u></u><u></u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US">set timeout=3D30<u></u><u></=
u></span></i></p>
<p class=3D"MsoNormal"><i><span lang=3D"EN-US"><u></u>=C2=A0<u></u></span><=
/i></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">Is there someone that can help?=
 Thanks.<u></u><u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US"><u></u>=C2=A0<u></u></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-US">-Hilbert<u></u><u></u></span></=
p>
</div>
This e-mail and its attachment may contain PEGATRON Corp information that i=
s confidential or privileged, and are solely for the use of the individual =
to whom this e-mail is addressed. If you are not the intended recipient or =
have received it accidentally, please
 immediately notify the sender by reply e-mail and destroy all copies of th=
is email and its attachment. Please be advised that any unauthorized use, d=
isclosure, distribution or copying of this email or its attachment is stric=
tly prohibited.
</div>

_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114fd7746895e40553190a1c--

