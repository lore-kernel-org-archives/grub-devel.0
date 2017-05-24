Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dDYC4-00006H-Kp
	for mharc-grub-devel@gnu.org; Wed, 24 May 2017 11:27:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38541)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1dDYC1-0008Vl-J7
	for grub-devel@gnu.org; Wed, 24 May 2017 11:27:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1dDYC0-0000fX-FD
	for grub-devel@gnu.org; Wed, 24 May 2017 11:27:21 -0400
Received: from mail-yw0-x236.google.com ([2607:f8b0:4002:c05::236]:36126)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <adrian15sgd@gmail.com>)
	id 1dDYC0-0000eS-9Q
	for grub-devel@gnu.org; Wed, 24 May 2017 11:27:20 -0400
Received: by mail-yw0-x236.google.com with SMTP id b68so90891220ywe.3
	for <grub-devel@gnu.org>; Wed, 24 May 2017 08:27:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=HarAzsx3NcmG8kXBF7DVOLMpejUN9pvc8aoXyw8xhFE=;
	b=ScZYvPhrDHfdKwlGOkacoL7bo1SLbTHUfQ/KIPfGfKacSQ1HBb8xehb8MDOTGKFFOE
	5duRxDKOtqqV6mmhXRXIypQk3NeoA+sE6H8fvtQClDiqXL4Bb+DliASe200GnoqNsFCe
	BUjKLOmjeE9/GqIu5ZHd1wku8Q/J2inJr83OWV29mIKLKWT/c4IPcyUnoq4s2EhofHlX
	TtLHfWowB92Pd9GKaFMz+JNH6GxY5Nc67cmkYet+Rx6DnnuR8CN7tM1AjXPExaliLT5J
	gYspUb5FtauWCX5pHMa+0d5xHa4xlYZmPVn5WTe+hxnqHZEeLMkkFwGFmZZDnoRLD99C
	O/FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=HarAzsx3NcmG8kXBF7DVOLMpejUN9pvc8aoXyw8xhFE=;
	b=eVPafE4as6+J5ifs2WuJGaR31NQPRSiERm3YGy0fsRFhj7nJu4C32CE0PPq9BiLsgL
	Sif7aJ96zC1gDrqlIhr0ktDyRs7ujW+zUpf9ywY2cypEfDX8J8VpstZmkxwZzRgumr+8
	K7Q5RIYuZUTCYuq/F2UBywk3U/v/DlBVnFeFuedTJcBvPcTCA88p+VvwhzVNXijLL/Yu
	b3HaapDahg5ivUo8oo0d0Ry/580YmFGvuOHMNm8YJ7sxBbAO01x7zkUndivqGRg3uqBa
	9OAmLECh6m12PeVuc9TqRoCHoqT901i51lCz5QEb71kzc7HcR3UYiS0JAygkADzxtqJl
	gf3w==
X-Gm-Message-State: AODbwcAZtQpEj3bSeoVfAHHMn1dli5ujtvUwrBUFA/x3Htry2Jjj8kW9
	rve1GmkXdf4lcyJAqQldSKFV0ba0SgGM
X-Received: by 10.129.145.69 with SMTP id i66mr27045279ywg.229.1495639639198; 
	Wed, 24 May 2017 08:27:19 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.129.153.85 with HTTP; Wed, 24 May 2017 08:27:18 -0700 (PDT)
In-Reply-To: <CAOv0b7mLCjnpnx3Q+NWRn5-5av6cPh5yOBs1PwRywY2Lg0g4fA@mail.gmail.com>
References: <CAOv0b7mgZT0jWyVdsiWyB6huFNSS7oX=JaHBwat_y72fY0giZQ@mail.gmail.com>
	<CAOv0b7=Y+QcTnyk1RSdHH-AViDsBVOXuPpPPEtVGPk7B6mjb8A@mail.gmail.com>
	<CAOv0b7mzxgEKUQ-DNRNzMvkWLBpJC-N8NytzbCd6-VfdJNaO5g@mail.gmail.com>
	<CAOv0b7=gFq=OMCc26bH2rU8vksdfz=UWrfS4ouT5sZHNCCB3Yw@mail.gmail.com>
	<CAOv0b7=qzZTxsDRamL0WZ4zgSE19WQcwNay8EDyCGxgOM=69zw@mail.gmail.com>
	<CAOv0b7ki1pit5HXHDnt3+JD_N-sqFETcoj6_4=K2C7+p6M6sdw@mail.gmail.com>
	<CAOv0b7nRdsG3Jo8qmWPBS00x_Yo1K6oSL+9Mga8svzEftQw38Q@mail.gmail.com>
	<CAOv0b7=jzD3XrmrbVCE=DHiPw6EPoPGVhsvRiY=s4Rx=GTPNzw@mail.gmail.com>
	<CAOv0b7k2PKmGuj3Tno0L8pyG-80jwAR1afw4=+hnx89eSCPdLA@mail.gmail.com>
	<CAOv0b7nMgs6Rckf9Cu7Vm0Eh1mHVVy1C=87ETE3ObLZO5KkFnQ@mail.gmail.com>
	<CAOv0b7k3vojft09vnwy59BOPyh+WN2zLDL_OK3u4GP0xqmSWcg@mail.gmail.com>
	<CAOv0b7ninTJ4v=p=45dv52zG-L-nRs5oriu5WiJeJqH2K6k6Sg@mail.gmail.com>
	<CAOv0b7moEWmK2P7z9DKjG-C_GZYZdjZ8jRZY=AifCsqT8pxxbQ@mail.gmail.com>
	<CAOv0b7nKyQgwcek0LWsGfaxxKLNoZm5ADw=jx7acB+ytDi2rvA@mail.gmail.com>
	<CAOv0b7mLCjnpnx3Q+NWRn5-5av6cPh5yOBs1PwRywY2Lg0g4fA@mail.gmail.com>
From: adrian15 adrian15 <adrian15sgd@gmail.com>
Date: Wed, 24 May 2017 17:27:18 +0200
Message-ID: <CAGkQCM0FQoCsPry9Ke=hxhSLQ-Cyzt4xB+OrT5=iPyORHQvYow@mail.gmail.com>
Subject: Re: Adding spoken lenguages to the menu
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a114f8f5a68175d055046bd25"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::236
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
X-List-Received-Date: Wed, 24 May 2017 15:27:22 -0000

--001a114f8f5a68175d055046bd25
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pol,

  I think we already do this in Super Grub2 Disk (
https://github.com/supergrub/supergrub ) .

I did not implement the translation system myself so I don't know how
exactly you would apply to a bare GNU/Grub system. Our translation
documentation is here:
https://github.com/supergrub/supergrub/blob/master/TRANSLATION .
As far as I understand GNU/GRUB supports the use of PO files and by using
$"some text" you make that text translatable depending on the $lang
variable value.

Probably the GNU/GRUB documentation has a chapter on menues translation too=
.


2017-05-23 11:18 GMT+02:00 Pol Destroyerrocket <polmarcetsarda@gmail.com>:

> Hi everyone who's taking the time to read this.
>
> First I should say that this is just an idea and I haven't read the whole
> code yet
>
> The idea is to add a option to grub.cfg to select a language (default
> English USA) to change the text displayed on the default menu.
>
> I will start working=E2=80=8B actively on it when summer arrives, because=
 I'm a
> student without any time for projects during the year.
>
> Any kind of help, documentation or advice will be appreciated=E2=80=8B!
>
> Thank you for your time!
>
> Pol M.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>


--=20
Support free software. Donate to Super Grub Disk. Apoya el software libre.
Dona a Super Grub Disk. http://www.supergrubdisk.org/index.php?pid=3D10

--001a114f8f5a68175d055046bd25
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Pol,<div><br></div><div>=C2=A0 I think we already do th=
is in Super Grub2 Disk (=C2=A0<a href=3D"https://github.com/supergrub/super=
grub">https://github.com/supergrub/supergrub</a> ) .</div><div><br></div><d=
iv>I did not implement the translation system myself so I don&#39;t know ho=
w exactly you would apply to a bare GNU/Grub system. Our translation docume=
ntation is here:=C2=A0<a href=3D"https://github.com/supergrub/supergrub/blo=
b/master/TRANSLATION">https://github.com/supergrub/supergrub/blob/master/TR=
ANSLATION</a> .</div><div>As far as I understand GNU/GRUB supports the use =
of PO files and by using $&quot;some text&quot; you make that text translat=
able depending on the $lang variable value.</div><div><br></div><div>Probab=
ly the GNU/GRUB documentation has a chapter on menues translation too.</div=
><div><br></div></div><div class=3D"gmail_extra"><br><div class=3D"gmail_qu=
ote">2017-05-23 11:18 GMT+02:00 Pol Destroyerrocket <span dir=3D"ltr">&lt;<=
a href=3D"mailto:polmarcetsarda@gmail.com" target=3D"_blank">polmarcetsarda=
@gmail.com</a>&gt;</span>:<br><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"au=
to">Hi everyone who&#39;s taking the time to read this.<div dir=3D"auto"><b=
r></div><div dir=3D"auto">First I should say that this is just an idea and =
I haven&#39;t read the whole code yet</div><div dir=3D"auto"><br></div><div=
 dir=3D"auto">The idea is to add a option to grub.cfg to select a language =
(default English USA) to change the text displayed on the default menu.</di=
v><div dir=3D"auto"><br></div><div dir=3D"auto">I will start working=E2=80=
=8B actively on it when summer arrives, because I&#39;m a student without a=
ny time for projects during the year.</div><div dir=3D"auto"><br></div><div=
 dir=3D"auto">Any kind of help, documentation or advice will be appreciated=
=E2=80=8B!</div><div dir=3D"auto"><br></div><div dir=3D"auto">Thank you for=
 your time!</div><div dir=3D"auto"><br></div><div dir=3D"auto">Pol M.</div>=
</div>
<br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br><br clear=3D"all"><div><br></div>-- <br><div cla=
ss=3D"gmail_signature" data-smartmail=3D"gmail_signature">Support free soft=
ware. Donate to Super Grub Disk. Apoya el software libre. Dona a Super Grub=
 Disk. <a href=3D"http://www.supergrubdisk.org/index.php?pid=3D10" target=
=3D"_blank">http://www.supergrubdisk.org/index.php?pid=3D10</a></div>
</div>

--001a114f8f5a68175d055046bd25--

