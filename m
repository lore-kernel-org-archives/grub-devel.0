Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dWq6O-0002HZ-TG
	for mharc-grub-devel@gnu.org; Sun, 16 Jul 2017 16:25:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50331)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruno.doutriaux@gmail.com>) id 1dWq6K-0002F6-Nu
	for grub-devel@gnu.org; Sun, 16 Jul 2017 16:25:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruno.doutriaux@gmail.com>) id 1dWq6J-0004bH-3c
	for grub-devel@gnu.org; Sun, 16 Jul 2017 16:25:12 -0400
Received: from mail-it0-x22e.google.com ([2607:f8b0:4001:c0b::22e]:33782)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bruno.doutriaux@gmail.com>)
	id 1dWq6I-0004ZX-So
	for grub-devel@gnu.org; Sun, 16 Jul 2017 16:25:11 -0400
Received: by mail-it0-x22e.google.com with SMTP id 188so11613861itx.0
	for <grub-devel@gnu.org>; Sun, 16 Jul 2017 13:25:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=5S8LD/SWrzuVQxi2i36G4USC5hDihE4OZx26/V2za0E=;
	b=VGukopzQkMR3+1tsv75qUnenohDrtNAV6ybMnKTC7PjQOmfKGKZtv0rZ8JNexkIn6x
	zJOxl9a109rM7zUOf/nFOiYkQUQHYQmpVTRF6Fjx37MwVcgs2TzMr0yP10aObtsv+l03
	b3mqjrCgDLcccA/W3+w1L/QBFds+3et/5A6k2BamVqSZr1KSqXU8d0OZVNdM4NS3sAge
	DdqU70I4tS7RFxqah1ZlA+oIOLvNlzDt/nFknVfe1jGBr+91cIzUzktY49R26sm7R43+
	XJMeI3r7kGnBjQsj3348utoE6tZf9NNTIXwC7JLRQBzmfq1ZQlWmb5Z1xBh0djbWr7ry
	i6dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=5S8LD/SWrzuVQxi2i36G4USC5hDihE4OZx26/V2za0E=;
	b=RRcGS0+PQW3wLLDhyDwCFsCZfrKsb9Hakb8Y/KjH74IpzVxc3fHsEXKqQM3yzHCnBO
	iLbon8PQCyxNdMX4BJdumnKx20fdXz54Loei7l7rzOFSLvwKw+ZQf5ag7s8mrXDxHXIU
	D5HzkUGQ8iTwjfOi5FDh9mSlqUtaJZ3gboKqTSvX+3HMOMPHLiTH4Us9YlxQ2B4OJK13
	Pk0cfj92gjTTAdFQEuK2XUnvSP61smrWyvdiVp1ytZxPzUNqChTww+cUIPlLVy24iBlM
	sxRPwjmEnF78ZT822na7F2f/bQptZQDkX2VTFuvgZRQ2K7yYnOlOxI2K9NnVf0+Mfyif
	+Neg==
X-Gm-Message-State: AIVw110UMudlnEGlfACMdQ9mk03CSRnsg9rJiVFSKfQEh6nLVKUkMvkt
	tHXC4mLV8qr7X1EbQv88BDYPZbBC/g==
X-Received: by 10.36.110.23 with SMTP id w23mr2880707itc.24.1500236710028;
	Sun, 16 Jul 2017 13:25:10 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.107.17.66 with HTTP; Sun, 16 Jul 2017 13:25:09 -0700 (PDT)
In-Reply-To: <CAA1V=fH2mAft9qsPDB+pp_wyHgRkAQaLbqiF3O_uXanbM1KsXw@mail.gmail.com>
References: <15d46bd8a2c.ingegneriaforense@alice.it>
	<CAA1V=fE+Qu09tZfZr2yYOO-MRF3N5B+DgiLQ-YFrdYENMyr-cA@mail.gmail.com>
	<CAA1V=fH2mAft9qsPDB+pp_wyHgRkAQaLbqiF3O_uXanbM1KsXw@mail.gmail.com>
From: Bruno Doutriaux - ABCD Informatique <bruno.doutriaux@gmail.com>
Date: Sun, 16 Jul 2017 22:25:09 +0200
Message-ID: <CAA1V=fF4H1m46Liv5wwL8jj856QLQ7dkM2xTHMEDdcTqkfPUjQ@mail.gmail.com>
Subject: Re: USB, IDE and SATA: GRUB inizialitation
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a114aa0da2e303c0554751491"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::22e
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
X-List-Received-Date: Sun, 16 Jul 2017 20:25:14 -0000

--001a114aa0da2e303c0554751491
Content-Type: text/plain; charset="UTF-8"

if you are new to partitioning i could advise you minitool. because gparted
live is a bit difficult for first use

Cordialement,
-----------------------------
Bruno DOUTRIAUX
Ligne Domicile: 03 27 40 22 66
Mobile: 06 61 17 38 95
<http://depannages-informatique.herobo.com>

2017-07-16 22:23 GMT+02:00 Bruno Doutriaux - ABCD Informatique <
bruno.doutriaux@gmail.com>:

> or you can use "minitool partition wizard boot cd" to do the partioning if
> you find it more convenient
>
> Cordialement,
> -----------------------------
> Bruno DOUTRIAUX
> Ligne Domicile: 03 27 40 22 66
> Mobile: 06 61 17 38 95
> <http://depannages-informatique.herobo.com>
>
> 2017-07-16 22:22 GMT+02:00 Bruno Doutriaux - ABCD Informatique <
> bruno.doutriaux@gmail.com>:
>
>> You can choose when you install grub on which partition you want it to be
>> written. for example (just a question do you use a partition with a windows
>> filesytem or only linux ?) because in that case you should put the brub on
>> the linux filesytem partion. it is not necassary because you can either use
>> windows bootloader even to boot linux or use GRUB as your bootloader to
>> boot either windows or linux. or you could use a small partition for
>> example 100 Mb to install grub. you can use a gparted live cd to perform
>> the partitioning.
>>
>> Cordialement,
>> -----------------------------
>> Bruno DOUTRIAUX
>> Ligne Domicile: 03 27 40 22 66
>> Mobile: 06 61 17 38 95
>> <http://depannages-informatique.herobo.com>
>>
>> 2017-07-15 16:53 GMT+02:00 ingegneriaforense@alice.it <
>> ingegneriaforense@alice.it>:
>>
>>> Hello everybody,
>>>
>>> i'm new of this mailing list and is the first time i use it.
>>>
>>> I apologize in advance with you if i commit some errors doing my
>>> questions, because I don't know in details the steps processed by GRUB.
>>>
>>> 1- After a PC restart and the BIOS/UEFI gives the control to the GRUB,
>>> i'm interesting to know if GRUB implicitily (that is without an explicit
>>> command from a user) can write to a drive attached to a computer.
>>>       In other words if, during the boot  loader inizialization phase,
>>> the GRUB does, in some way, writing operations into the USB, IDE and SATA
>>> drives attached to the corresponding port .
>>>
>>> 2-  Moreover, can you tell me if there are case where the GRUB
>>> communicates with the USB, IDE and SATA periferal drives during the normal
>>> user activity, for examplke when a USB stick is attached to a PC ?
>>>
>>> If this happens, can you briefly tell me the source files where these
>>> writing operations are programmed in the source of GRUB ?
>>>
>>>
>>> Thanks very much in advance.
>>>
>>>
>>> Best Regards.
>>>
>>> Vincenzo.
>>>
>>> Forensic Consultant
>>> Tribunale di Lecce
>>>
>>> Studio: Strada di Garibaldi - Contrada Paradisi
>>> 73010 Lequile (LE)
>>>
>>> cell: 339.7968555
>>> skype: vincenzo.di_salvo
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
>

--001a114aa0da2e303c0554751491
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:comic sa=
ns ms,sans-serif;font-size:large;color:#0000ff">if you are new to partition=
ing i could advise you minitool. because gparted live is a bit difficult fo=
r first use</div></div><div class=3D"gmail_extra"><br clear=3D"all"><div><d=
iv class=3D"gmail_signature" data-smartmail=3D"gmail_signature"><div dir=3D=
"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><di=
v><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div di=
r=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"=
><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><di=
v><div><div dir=3D"ltr"><div dir=3D"ltr">Cordialement,<br>-----------------=
------------<br>Bruno DOUTRIAUX<br></div>Ligne Domicile: 03 27 40 22 66<br>=
</div><div>Mobile: 06 61 17 38 95<br></div></div></div>
<a href=3D"http://depannages-informatique.herobo.com" target=3D"_blank"></a=
></div></div></div></div></div></div></div></div></div></div></div></div></=
div></div></div></div></div></div></div></div></div></div></div></div></div=
></div></div></div></div></div>
<br><div class=3D"gmail_quote">2017-07-16 22:23 GMT+02:00 Bruno Doutriaux -=
 ABCD Informatique <span dir=3D"ltr">&lt;<a href=3D"mailto:bruno.doutriaux@=
gmail.com" target=3D"_blank">bruno.doutriaux@gmail.com</a>&gt;</span>:<br><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_default"=
 style=3D"font-family:comic sans ms,sans-serif;font-size:large;color:#0000f=
f">or you can use &quot;minitool partition wizard boot cd&quot; to do the p=
artioning if you find it more convenient</div></div><div class=3D"gmail_ext=
ra"><span class=3D""><br clear=3D"all"><div><div class=3D"m_-10983992841086=
58459gmail_signature" data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><=
div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div =
dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"lt=
r"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><=
div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div><div>=
<div dir=3D"ltr"><div dir=3D"ltr">Cordialement,<br>------------------------=
-----<br>Bruno DOUTRIAUX<br></div>Ligne Domicile: <a href=3D"tel:03%2027%20=
40%2022%2066" value=3D"+33327402266" target=3D"_blank">03 27 40 22 66</a><b=
r></div><div>Mobile: <a href=3D"tel:06%2061%2017%2038%2095" value=3D"+33661=
173895" target=3D"_blank">06 61 17 38 95</a><br></div></div></div>
<a href=3D"http://depannages-informatique.herobo.com" target=3D"_blank"></a=
></div></div></div></div></div></div></div></div></div></div></div></div></=
div></div></div></div></div></div></div></div></div></div></div></div></div=
></div></div></div></div></div>
<br></span><div><div class=3D"h5"><div class=3D"gmail_quote">2017-07-16 22:=
22 GMT+02:00 Bruno Doutriaux - ABCD Informatique <span dir=3D"ltr">&lt;<a h=
ref=3D"mailto:bruno.doutriaux@gmail.com" target=3D"_blank">bruno.doutriaux@=
gmail.com</a>&gt;</span>:<br><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr=
"><div class=3D"gmail_default" style=3D"font-family:comic sans ms,sans-seri=
f;font-size:large;color:#0000ff">You can choose when you install grub on wh=
ich partition you want it to be written. for example (just a question do yo=
u use a partition with a windows filesytem or only linux ?) because in that=
 case you should put the brub on the linux filesytem partion. it is not nec=
assary because you can either use windows bootloader even to boot linux or =
use GRUB as your bootloader to boot either windows or linux. or you could u=
se a small partition for example 100 Mb to install grub. you can use a gpar=
ted live cd to perform the partitioning.=C2=A0</div></div><div class=3D"gma=
il_extra"><br clear=3D"all"><div><div class=3D"m_-1098399284108658459m_4084=
323880121880284gmail_signature" data-smartmail=3D"gmail_signature"><div dir=
=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr">=
<div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div=
 dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"l=
tr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div>=
<div><div><div dir=3D"ltr"><div dir=3D"ltr">Cordialement,<br>--------------=
---------------<br>Bruno DOUTRIAUX<br></div>Ligne Domicile: <a href=3D"tel:=
03%2027%2040%2022%2066" value=3D"+33327402266" target=3D"_blank">03 27 40 2=
2 66</a><br></div><div>Mobile: <a href=3D"tel:06%2061%2017%2038%2095" value=
=3D"+33661173895" target=3D"_blank">06 61 17 38 95</a><br></div></div></div=
>
<a href=3D"http://depannages-informatique.herobo.com" target=3D"_blank"></a=
></div></div></div></div></div></div></div></div></div></div></div></div></=
div></div></div></div></div></div></div></div></div></div></div></div></div=
></div></div></div></div></div>
<br><div class=3D"gmail_quote"><div><div class=3D"m_-1098399284108658459h5"=
>2017-07-15 16:53 GMT+02:00 <a href=3D"mailto:ingegneriaforense@alice.it" t=
arget=3D"_blank">ingegneriaforense@alice.it</a> <span dir=3D"ltr">&lt;<a hr=
ef=3D"mailto:ingegneriaforense@alice.it" target=3D"_blank">ingegneriaforens=
e@alice.it</a>&gt;</span>:<br></div></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><d=
iv><div class=3D"m_-1098399284108658459h5">Hello everybody, <br><blockquote=
>i&#39;m new of this mailing list and is the first time i use it.
<br><br>I apologize in advance with you if i commit some errors doing my qu=
estions, because I don&#39;t know in details the steps processed by GRUB.<b=
r><br>1- After a PC restart and the BIOS/UEFI gives the control to the GRUB=
, i&#39;m interesting to know if GRUB implicitily (that is without an expli=
cit command from a user) can write to a drive attached to a computer. <br>=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 In other words if, during the boot=C2=A0 loa=
der inizialization phase, the GRUB does, in some way, writing operations in=
to the USB, IDE and SATA=20
drives attached to the corresponding port .<br><br>2-=C2=A0 Moreover, can y=
ou tell me if there are case where the GRUB communicates with the=20
USB, IDE and SATA periferal drives during the normal user activity, for exa=
mplke when a USB stick is attached to a PC ?<br><br>If this happens, can yo=
u briefly tell me the source files where these writing operations are progr=
ammed in the source of GRUB ?<br>=C2=A0<br>
<br>Thanks very much in advance.
<br>
<br>
<br>Best Regards.
<br>
<br>Vincenzo.
<br><br>Forensic Consultant<br>Tribunale di Lecce<br><br>Studio: Strada di =
Garibaldi - Contrada Paradisi<br>73010 Lequile (LE)<br><br>cell: 339.796855=
5<br>skype: vincenzo.di_salvo<br><br>
</blockquote><br>
<br></div></div>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div>
</blockquote></div><br></div></div></div>
</blockquote></div><br></div>

--001a114aa0da2e303c0554751491--

