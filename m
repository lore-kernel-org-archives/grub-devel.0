Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1asdaB-0003KR-AS
	for mharc-grub-devel@gnu.org; Tue, 19 Apr 2016 17:53:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51725)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1asda7-0003Dc-Sd
	for grub-devel@gnu.org; Tue, 19 Apr 2016 17:53:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1asda6-0008Pk-MI
	for grub-devel@gnu.org; Tue, 19 Apr 2016 17:53:15 -0400
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:37721)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1asda6-0008Pc-FW
	for grub-devel@gnu.org; Tue, 19 Apr 2016 17:53:14 -0400
Received: by mail-wm0-x232.google.com with SMTP id n3so52211117wmn.0
	for <grub-devel@gnu.org>; Tue, 19 Apr 2016 14:53:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=7MIqb/J4hPZHRNUy/r2NSUMbhO9i3CtdlmHwhZWBvgo=;
	b=fs2J75mcO1UAboeFaWcw/t5Xwx1p2GsDaZJurt56S72EbIUYjL9NqO9DAXw9LPXJTS
	8pa6eemTsGA9LUANp21FCkZOF+M0QWxR5Q4cJHXiI3liRVnXZ5P1SF+TVt947ifma/vC
	vP7oQFakeOhTnjVOkiYrccWg8vKQE7aIpLKvsCUMj32XUnS3Ig9/OjPesLZLRdvWifXQ
	0Y2/5OPtGjqIjrjj0DC/8k6BxYn4ikYR1uOEFkVaUie2XI+/KROxrhqTIw3J4GInrwRS
	0PZxnyOPH09WrqA6X6UCA8mOV7jEIkSJuTXHBQc2B/cQm17nowenbzRDX/8joB0TXBH/
	onPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=7MIqb/J4hPZHRNUy/r2NSUMbhO9i3CtdlmHwhZWBvgo=;
	b=KFNim91yOXfCua83w/JcRfxwvow0fT+rZPOiKl9UM/DFmRoS3sbOSnAk9dwwfdwzqj
	RubjB6jTKPkA2W/mrfjHWFHbEt6veqgaHNMd28t2M/FooAwUzpuT/xVKHAYDc/2my97U
	QT0QhiJhcGeOYNbkA7mvfFqVo3Xkw6T+/LcS59a1ex3GD/UEiMGiMnkkvu+48V5xB8PB
	dVp+EOckFN49Oc+486urMAIlY8NhtQOCSIE8Ba00mlrSeaM0SJOjOOLuNf/gOApeqy7M
	SB+gbG2NTwGZFGpQpMdw7eFI6e8yoc65o3oZ8hjaqvVKrUXDiREhNHxpP6eri7zkkO0e
	SAXg==
X-Gm-Message-State: AOPr4FUSJ4vSErvVrZUA7nfL7X5UQey8ICppRhklHKNlkp9qjPiwEv2tKq9pb4Wacz/3cXdY8/jj288kJYiDvQ==
MIME-Version: 1.0
X-Received: by 10.28.11.133 with SMTP id 127mr27346409wml.32.1461102793060;
	Tue, 19 Apr 2016 14:53:13 -0700 (PDT)
Received: by 10.28.139.194 with HTTP; Tue, 19 Apr 2016 14:53:12 -0700 (PDT)
Received: by 10.28.139.194 with HTTP; Tue, 19 Apr 2016 14:53:12 -0700 (PDT)
In-Reply-To: <CAA91j0VciCf-59GJAxohMvyzi4zudPuMSZi2dFkE3xOK27=80g@mail.gmail.com>
References: <CAA91j0VciCf-59GJAxohMvyzi4zudPuMSZi2dFkE3xOK27=80g@mail.gmail.com>
Date: Tue, 19 Apr 2016 23:53:12 +0200
Message-ID: <CAEaD8JNApcht7DHK8uCkrtj0Nrh4CRuRivBV7Y_sypQ-smpDTA@mail.gmail.com>
Subject: Re: error: relocation 0x2 is not module-local on OS X 10.7 using
	native compiler
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114422bcf5f9620530dd801e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::232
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
X-List-Received-Date: Tue, 19 Apr 2016 21:53:16 -0000

--001a114422bcf5f9620530dd801e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

What is the target platform? What is the result of mcmodel=3Dlarge check?
Le 20 avr. 2016 07:11, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cri=
t :

> TARGET_OBJ2ELF=3D sh genmod.sh moddep.lst disk.module
> build-grub-module-verifier disk.mod
>
> Input file: disk.mod.tmp.bin, output file: disk.mod.tmp
> Converting from Mach-O Little Endian64 to ELF64
> Removing leading underscores from symbol names
> Changing leading underscores on section names to dot
>
>   0 Debug sections removed
>   0 Exception sections removed
>  13 Changes in leading underscores on symbol names
>   7 Changes in leading characters on section names
>   2 Symbol names changed
> build-grub-module-verifier: error: relocation 0x2 is not module-local.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114422bcf5f9620530dd801e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">What is the target platform? What is the result of mcmodel=
=3Dlarge check?</p>
<div class=3D"gmail_quote">Le=C2=A020 avr. 2016 07:11, &quot;Andrei Borzenk=
ov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>=
&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">TARGET_OBJ2ELF=3D sh genmod.sh moddep.lst disk.module<br>
build-grub-module-verifier disk.mod<br>
<br>
Input file: disk.mod.tmp.bin, output file: disk.mod.tmp<br>
Converting from Mach-O Little Endian64 to ELF64<br>
Removing leading underscores from symbol names<br>
Changing leading underscores on section names to dot<br>
<br>
=C2=A0 0 Debug sections removed<br>
=C2=A0 0 Exception sections removed<br>
=C2=A013 Changes in leading underscores on symbol names<br>
=C2=A0 7 Changes in leading characters on section names<br>
=C2=A0 2 Symbol names changed<br>
build-grub-module-verifier: error: relocation 0x2 is not module-local.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114422bcf5f9620530dd801e--

