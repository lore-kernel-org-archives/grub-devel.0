Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cPxhA-0007IJ-W4
	for mharc-grub-devel@gnu.org; Sat, 07 Jan 2017 15:34:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38094)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cPxh9-0007Hq-0K
	for grub-devel@gnu.org; Sat, 07 Jan 2017 15:34:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cPxh7-0007vH-MF
	for grub-devel@gnu.org; Sat, 07 Jan 2017 15:34:31 -0500
Received: from mail-ua0-x233.google.com ([2607:f8b0:400c:c08::233]:33426)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cPxh7-0007tQ-Ho
	for grub-devel@gnu.org; Sat, 07 Jan 2017 15:34:29 -0500
Received: by mail-ua0-x233.google.com with SMTP id i68so329802628uad.0
	for <grub-devel@gnu.org>; Sat, 07 Jan 2017 12:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=7xZSrb0K2FUqbhLzsW45Ch/Xser6LMUpoowsOX4I3so=;
	b=ebYi0EMg1fTKzN0qMZXi3uSaLFhG2MnbcCODnlneLnH/TGrj1aB0RRcjWrDzQyu2yy
	eZrCVLUR3kKqS7OCdxJH2cBOnir/5/XIv1cMNiqINEVM+XVdHEBgYBUvRwS7lVNwQVFB
	7Ei/vS0F9J6G9bodaoa7LRXT4BoNEvNySWaLun6vmW/Sx/tKAdh2rHDj0h71ehBsJTq2
	QslSCbnHiVcgEDtZTqlaXqeu6zdpZqJB2E95b+abPgWMBtR0C9syITx0gT9Kh/DSc5O0
	9eCXOgTlURoYDO9pwJGauQnwa4/8ktrBxyB1ijERLi5UdbAvu3rJzwOJrEWwNoBQXhdx
	O1UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=7xZSrb0K2FUqbhLzsW45Ch/Xser6LMUpoowsOX4I3so=;
	b=Cota0uwe+bul/qXbBJ5WDXWd6y2iKuT0a4VBVgL5MSYMP+r+jHI0V4+moIfCGEceDB
	Zaqz7JY/i1pVyrilUVg1qT3yHHaPDOp3XIYJx5m7a3dWCdoA8/nx2fvKZFjxKi1DrlUK
	X/uPaVewDKrCsBei2qsbEItihuPffK8823mTRCiTg8e49Ea0i29VdJTIgbyQU3pSrLKi
	vlrf48SorVEy+uI2IsFv4/rQZFPGfnQEii1u55fga2j0X8Spwf5hRJBPMqOXBljuPh2v
	yJiI6qhZp6Fs+F/jbXaNQAeHRTb98gxkjwiNu9fX182pOmLLniq2VtRmTBo8qbSR3FsZ
	vK9A==
X-Gm-Message-State: AIkVDXIffBroIziWPjv2OgFsciKCa2llh1Myrwi8lV4YJ2F5iPcJngPz04HXRnIHHw+aBxj7Ra56ubYd8+V9dQ==
X-Received: by 10.176.5.134 with SMTP id e6mr9119194uae.108.1483821267268;
	Sat, 07 Jan 2017 12:34:27 -0800 (PST)
MIME-Version: 1.0
References: <20170107193419.GT1913@waldemar-brodkorb.de>
In-Reply-To: <20170107193419.GT1913@waldemar-brodkorb.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 07 Jan 2017 20:34:16 +0000
Message-ID: <CAEaD8JNH85s2FGWX_jFnu+VZqwO8-WFqpAQxOBjW_btE+1F9FA@mail.gmail.com>
Subject: Re: sgi O2 supported?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c12318c8bbb140545870fe6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::233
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
X-List-Received-Date: Sat, 07 Jan 2017 20:34:32 -0000

--94eb2c12318c8bbb140545870fe6
Content-Type: text/plain; charset=UTF-8

Can you send me an image (of any bootloade) that boots? We can then try
another address then

On Sat, 7 Jan 2017, 20:34 Waldemar Brodkorb <wbx@openadk.org> wrote:

> Hi,
>
> can I use grub to bootup Linux/mips64 from SCSI disk on a
> SGI O2 machine?
>
> I cross-compiled grub (git hash
> 07662af7aed55bcec448bc2a6610de1f0cb62100).
> The toolchain is fine, I can bootup a Linux system via TFTP.
>
> I create a grub.img with following modules included:
> boot linux ext2 part_dvh normal
>
> I copy grub.img with dvhtool to the volume header and
> try to bootup:
>
> > setenv OSLoader grub
> > boot
> 341112
> Cannot load scsi(0)disk(1)rdisk(0)partition(8)/grub.
> Range check failure: text start 0x881ffde0, size 0x53478.
> Text section would overwrite an already loaded program.Unable to
> execute scsi(0)disk(1)rdisk(0)partition(8)/grub:  not enough space
> Unable to load scsi(0)disk(1)rdisk(0)partition(8)/grub: not enough
> space
>
> Seems like the load address is bad?
>
> Is it possible to use grub for this task?
>
> best regards
>  Waldemar
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c12318c8bbb140545870fe6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Can you send me an image (of any bootloade) that boots? We can then try ano=
ther address then<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat=
, 7 Jan 2017, 20:34 Waldemar Brodkorb &lt;<a href=3D"mailto:wbx@openadk.org=
">wbx@openadk.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi=
,<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
can I use grub to bootup Linux/mips64 from SCSI disk on a<br class=3D"gmail=
_msg">
SGI O2 machine?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
I cross-compiled grub (git hash<br class=3D"gmail_msg">
07662af7aed55bcec448bc2a6610de1f0cb62100).<br class=3D"gmail_msg">
The toolchain is fine, I can bootup a Linux system via TFTP.<br class=3D"gm=
ail_msg">
<br class=3D"gmail_msg">
I create a grub.img with following modules included:<br class=3D"gmail_msg"=
>
boot linux ext2 part_dvh normal<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
I copy grub.img with dvhtool to the volume header and<br class=3D"gmail_msg=
">
try to bootup:<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt; setenv OSLoader grub<br class=3D"gmail_msg">
&gt; boot<br class=3D"gmail_msg">
341112<br class=3D"gmail_msg">
Cannot load scsi(0)disk(1)rdisk(0)partition(8)/grub.<br class=3D"gmail_msg"=
>
Range check failure: text start 0x881ffde0, size 0x53478.<br class=3D"gmail=
_msg">
Text section would overwrite an already loaded program.Unable to<br class=
=3D"gmail_msg">
execute scsi(0)disk(1)rdisk(0)partition(8)/grub:=C2=A0 not enough space<br =
class=3D"gmail_msg">
Unable to load scsi(0)disk(1)rdisk(0)partition(8)/grub: not enough<br class=
=3D"gmail_msg">
space<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Seems like the load address is bad?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Is it possible to use grub for this task?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
best regards<br class=3D"gmail_msg">
=C2=A0Waldemar<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c12318c8bbb140545870fe6--

