Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dWq3n-00087p-6t
	for mharc-grub-devel@gnu.org; Sun, 16 Jul 2017 16:22:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49699)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruno.doutriaux@gmail.com>) id 1dWq3k-00085n-GG
	for grub-devel@gnu.org; Sun, 16 Jul 2017 16:22:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruno.doutriaux@gmail.com>) id 1dWq3j-0003Gk-6Q
	for grub-devel@gnu.org; Sun, 16 Jul 2017 16:22:32 -0400
Received: from mail-io0-x22e.google.com ([2607:f8b0:4001:c06::22e]:34441)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bruno.doutriaux@gmail.com>)
	id 1dWq3i-0003Fx-Vk
	for grub-devel@gnu.org; Sun, 16 Jul 2017 16:22:31 -0400
Received: by mail-io0-x22e.google.com with SMTP id r36so34443024ioi.1
	for <grub-devel@gnu.org>; Sun, 16 Jul 2017 13:22:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=rovmEihY4ObBegFXU5Y6vUEAt6GUuWziriWc17PX1NU=;
	b=R0c3A9SMNqIhFiPOAxVP3eUAjTdN9ipzB2HCHZZLanS38g1cSlF7jKJJjBMh/6jcrn
	qX/9QyMCAa/SPQlD4SuoWKraEY1kn94s892T+CXxxKj6q0Vecu8CXfiyIO3x/xJNOPaY
	r9QrKhNdiIynDx4d06D5vexskYjA7UnPCfvizdePs5qzZIIjPAPZVy5xHz98gaR13UfI
	VP94vVAegcdr6XRkC6tzcibr5tnOcuY7YUmmNJnbOJ27Bj5cXCXKZBGrEmDnsQzxcIsH
	RvxrXqniq1MtQ2w9jQ/AhJP0kEKTYvjkorzJyPrF4MpyOIwjQ3GEUdy/iQLMgZv3hMGY
	xjag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=rovmEihY4ObBegFXU5Y6vUEAt6GUuWziriWc17PX1NU=;
	b=p1WzuVAv65tdnue9bqKfpSDPj+hwdSFF+T/RL/sJVearm9ZKKyf119kT/f7MJ2eS8V
	u7hYeybRsVVXdqYgr+2bBmJElS0PD7Q5cN4od/KrTdBpQEHkDtYBj52PURaMMejT+E3U
	5Y7AXy/yuwt6M8huSY9cIXKgoWNQmvNFtGgi4vWvIFGwqjt8gY3iQT695sMZdbOh7X7g
	9sDOAn9PAVLQ16spgxnanIHJYWF5n9l7S6YUOHI+Mj5HrblO/xVrlvmY5CnOWzVh/iXq
	CbxxNQRBt4FXF6h5LJHeor84oBmy38Lq1QaAXd+UOw9bVC5Lb/SVfWtK4aDGXLTUTnut
	ld/Q==
X-Gm-Message-State: AIVw112pGGFc9uLzvkk9YiFBrak09upr5NYJVrY6afYLKWhWwrBx8P8h
	Dqqo2MgbjW6LSIjGsbcbDUsBc16daw==
X-Received: by 10.107.33.205 with SMTP id h196mr18936745ioh.1.1500236548546;
	Sun, 16 Jul 2017 13:22:28 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.107.17.66 with HTTP; Sun, 16 Jul 2017 13:22:28 -0700 (PDT)
In-Reply-To: <15d46bd8a2c.ingegneriaforense@alice.it>
References: <15d46bd8a2c.ingegneriaforense@alice.it>
From: Bruno Doutriaux - ABCD Informatique <bruno.doutriaux@gmail.com>
Date: Sun, 16 Jul 2017 22:22:28 +0200
Message-ID: <CAA1V=fE+Qu09tZfZr2yYOO-MRF3N5B+DgiLQ-YFrdYENMyr-cA@mail.gmail.com>
Subject: Re: USB, IDE and SATA: GRUB inizialitation
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a1140a0e48e290d0554750aae"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::22e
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
X-List-Received-Date: Sun, 16 Jul 2017 20:22:34 -0000

--001a1140a0e48e290d0554750aae
Content-Type: text/plain; charset="UTF-8"

You can choose when you install grub on which partition you want it to be
written. for example (just a question do you use a partition with a windows
filesytem or only linux ?) because in that case you should put the brub on
the linux filesytem partion. it is not necassary because you can either use
windows bootloader even to boot linux or use GRUB as your bootloader to
boot either windows or linux. or you could use a small partition for
example 100 Mb to install grub. you can use a gparted live cd to perform
the partitioning.

Cordialement,
-----------------------------
Bruno DOUTRIAUX
Ligne Domicile: 03 27 40 22 66
Mobile: 06 61 17 38 95
<http://depannages-informatique.herobo.com>

2017-07-15 16:53 GMT+02:00 ingegneriaforense@alice.it <
ingegneriaforense@alice.it>:

> Hello everybody,
>
> i'm new of this mailing list and is the first time i use it.
>
> I apologize in advance with you if i commit some errors doing my
> questions, because I don't know in details the steps processed by GRUB.
>
> 1- After a PC restart and the BIOS/UEFI gives the control to the GRUB, i'm
> interesting to know if GRUB implicitily (that is without an explicit
> command from a user) can write to a drive attached to a computer.
>       In other words if, during the boot  loader inizialization phase, the
> GRUB does, in some way, writing operations into the USB, IDE and SATA
> drives attached to the corresponding port .
>
> 2-  Moreover, can you tell me if there are case where the GRUB
> communicates with the USB, IDE and SATA periferal drives during the normal
> user activity, for examplke when a USB stick is attached to a PC ?
>
> If this happens, can you briefly tell me the source files where these
> writing operations are programmed in the source of GRUB ?
>
>
> Thanks very much in advance.
>
>
> Best Regards.
>
> Vincenzo.
>
> Forensic Consultant
> Tribunale di Lecce
>
> Studio: Strada di Garibaldi - Contrada Paradisi
> 73010 Lequile (LE)
>
> cell: 339.7968555
> skype: vincenzo.di_salvo
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a1140a0e48e290d0554750aae
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:comic sa=
ns ms,sans-serif;font-size:large;color:#0000ff">You can choose when you ins=
tall grub on which partition you want it to be written. for example (just a=
 question do you use a partition with a windows filesytem or only linux ?) =
because in that case you should put the brub on the linux filesytem partion=
. it is not necassary because you can either use windows bootloader even to=
 boot linux or use GRUB as your bootloader to boot either windows or linux.=
 or you could use a small partition for example 100 Mb to install grub. you=
 can use a gparted live cd to perform the partitioning.=C2=A0</div></div><d=
iv class=3D"gmail_extra"><br clear=3D"all"><div><div class=3D"gmail_signatu=
re" data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><div><div dir=3D"lt=
r"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><=
div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=
=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr">=
<div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div><div><div dir=3D"ltr"=
><div dir=3D"ltr">Cordialement,<br>-----------------------------<br>Bruno D=
OUTRIAUX<br></div>Ligne Domicile: 03 27 40 22 66<br></div><div>Mobile: 06 6=
1 17 38 95<br></div></div></div>
<a href=3D"http://depannages-informatique.herobo.com" target=3D"_blank"></a=
></div></div></div></div></div></div></div></div></div></div></div></div></=
div></div></div></div></div></div></div></div></div></div></div></div></div=
></div></div></div></div></div>
<br><div class=3D"gmail_quote">2017-07-15 16:53 GMT+02:00 <a href=3D"mailto=
:ingegneriaforense@alice.it">ingegneriaforense@alice.it</a> <span dir=3D"lt=
r">&lt;<a href=3D"mailto:ingegneriaforense@alice.it" target=3D"_blank">inge=
gneriaforense@alice.it</a>&gt;</span>:<br><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">He=
llo everybody, <br><blockquote>i&#39;m new of this mailing list and is the =
first time i use it.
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
<br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div>

--001a1140a0e48e290d0554750aae--

