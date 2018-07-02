Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fZvxQ-0006fB-0L
	for mharc-grub-devel@gnu.org; Mon, 02 Jul 2018 06:21:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60165)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yanvasilij@gmail.com>) id 1fZvxN-0006f1-LP
	for grub-devel@gnu.org; Mon, 02 Jul 2018 06:21:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yanvasilij@gmail.com>) id 1fZvxM-00051c-Sj
	for grub-devel@gnu.org; Mon, 02 Jul 2018 06:21:17 -0400
Received: from mail-it0-x230.google.com ([2607:f8b0:4001:c0b::230]:39278)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <yanvasilij@gmail.com>)
	id 1fZvxM-00050e-ML
	for grub-devel@gnu.org; Mon, 02 Jul 2018 06:21:16 -0400
Received: by mail-it0-x230.google.com with SMTP id p185-v6so11304556itp.4
	for <grub-devel@gnu.org>; Mon, 02 Jul 2018 03:21:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=mc74yiNcQCJKat/e95NWXX6wuC2xiofmnJSYACSo/Ss=;
	b=BKYH4727Ewo4bqHZnjDbCL3wupiBQZkQbKOuBC/jRoYYgUuapdheLRDY6tH0EGx/a9
	6aSfjp5iK7gXEXiIZRW1+iCWKDq/8U5py23onm0NetDvWk1O864yuZMKQ5bFhzvlvuAz
	VCCGAktozlBSO1KQj55FjWuQIk3dSi90squgPBfSBUgL4Rlj3b3VO4M5EQvtOx123RSl
	lDGuX4sYVckfwOTLTKqJjOAyvqqgBH9/q9PxSzQLSi1F7nySMTUbKkLyhXVZ5Jdzfolu
	ZcuxrBWmu3T91vVEv4RYTGgv4WCwcqsqvC4l9XEriAlV4RXWz7+nmvNEeowXmhoffB65
	ec5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=mc74yiNcQCJKat/e95NWXX6wuC2xiofmnJSYACSo/Ss=;
	b=iXp32yo433SxLefdnPVlFDvF1SIhtCFZwXfPaphUgYxm2l5qthecwWJl1JGi3wNs0q
	mqKWFNtwz7ZES9JEGd+B+h/2b8QZUBINjJu8/gojR5D4vESAA/RQmdu+EyXlxb1ZReP9
	bMENcx4nicvPbjRhdxj2ecO6xlCExMBukWVBueNc0T9Td8EHHBEI9QL7MwlGPQVgQcoi
	WwWPZk+3EU0bI9riyBP5ftblaN/w8/rZlDe1bJJ8JwL42Ker6WtNSbZFsX95tVXh2Wm3
	INl25vCGrniBXNhtKGD+ThAEmPkjgcAgRJZzNmB297PFCE6n0VB6/VZxrILMbUIcu8ma
	Pm1A==
X-Gm-Message-State: APt69E2vIa6UCGG4mM2Q1WLR2oBTODXFWyQbsxvqF9AvvGTsrpVpOQ71
	P3UMBgki0srKlkh9OmM+/gPwrzh7ZtRyGRCc5gg=
X-Google-Smtp-Source: AAOMgpdLZMHtY9moavxrWzygv55+QumdhVcoIJvC4bvAs4hGnRG7bkWc+qPyN42Nhj34MP4omCaShYsUX0BK/HOI+4c=
X-Received: by 2002:a24:f9c7:: with SMTP id
	l190-v6mr9811950ith.6.1530526875696; 
	Mon, 02 Jul 2018 03:21:15 -0700 (PDT)
MIME-Version: 1.0
From: yanvasilij yan <yanvasilij@gmail.com>
Date: Mon, 2 Jul 2018 15:21:05 +0500
Message-ID: <CAATv5WbNhYWf6kGLwBOfo1QD9ifqttCAN1y0drn_EUURGb4Z+w@mail.gmail.com>
Subject: GRUB multiboot_elfxx.c issue
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000bec1610570018e85"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::230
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
X-List-Received-Date: Mon, 02 Jul 2018 10:21:18 -0000

--000000000000bec1610570018e85
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello! I suppose there is error in ./grub-core/loader/multiboot_elfxx.c in
130 line. Becose of it I get a error:

loader/multiboot_elfxx.c: In function =E2=80=98grub_multiboot_load_elf64=E2=
=80=99:
loader/multiboot_elfxx.c:130:28: error: =E2=80=98relocatable=E2=80=99 undec=
lared (first use
in this function)
   "load_base_addr=3D0x%x\n", relocatable,


Regards, Vasily

--000000000000bec1610570018e85
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hello! I suppose there is error in ./grub-core/loader/mul=
tiboot_elfxx.c in 130 line. Becose of it I get a error:=C2=A0<div dir=3D"au=
to"><br><div dir=3D"auto"><div dir=3D"auto">loader/multiboot_elfxx.c: In fu=
nction =E2=80=98grub_multiboot_load_elf64=E2=80=99:</div><div dir=3D"auto">=
loader/multiboot_elfxx.c:130:28: error: =E2=80=98relocatable=E2=80=99 undec=
lared (first use in this function)</div><div dir=3D"auto">=C2=A0 =C2=A0&quo=
t;load_base_addr=3D0x%x\n&quot;, relocatable,</div><div dir=3D"auto"><br></=
div><div dir=3D"auto"><br></div><div dir=3D"auto">Regards, Vasily</div></di=
v></div></div>

--000000000000bec1610570018e85--

