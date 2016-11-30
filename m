Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cC7IO-0001uz-9t
	for mharc-grub-devel@gnu.org; Wed, 30 Nov 2016 10:59:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49333)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grigore@arista.com>) id 1cC7IM-0001us-JO
	for grub-devel@gnu.org; Wed, 30 Nov 2016 10:59:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grigore@arista.com>) id 1cC7IL-00062T-FO
	for grub-devel@gnu.org; Wed, 30 Nov 2016 10:59:42 -0500
Received: from mail-io0-x22b.google.com ([2607:f8b0:4001:c06::22b]:35874)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <grigore@arista.com>) id 1cC7IL-00061L-5i
	for grub-devel@gnu.org; Wed, 30 Nov 2016 10:59:41 -0500
Received: by mail-io0-x22b.google.com with SMTP id m5so217952597ioe.3
	for <grub-devel@gnu.org>; Wed, 30 Nov 2016 07:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arista.com; s=google;
	h=mime-version:from:date:message-id:subject:to;
	bh=GktbSCzORJVFUVKnR8Hn17/M1qcH/uLrJBHASDX1vf8=;
	b=JvbHSH54AguRPUQfnshcEAD9MoBvzgKxE9KHBSTHsGValLZ1INkCSRNDOqkBNhglVQ
	NpExvprd/5nnVh4SlLqmzfVW9rhmvQyZUIglpf0rt+7lX/Vz0BoSNnfaLl2P7gh2Tbmg
	C0YWAU1x5vZcc2Ngm4Pjj+x++gakIQ8NZnLlk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=GktbSCzORJVFUVKnR8Hn17/M1qcH/uLrJBHASDX1vf8=;
	b=RcWc5PdcRUYVVgEDD1gQxsU+KZAPWecN9zY1hMUkgmC7ljr/FzGnwn8PQ5JA1NOBzP
	27q/1vNa8O0yd9rwhnt7B04Jkt3uxzBVlWfkgtyQpevlgzI8X/iU//E0fWS47lSNMXEY
	7Vob77se1svtwh8kxObWpvhvWFfcWlqRpySeNT4Hs6KY7KGR6Bd8UrFZBdg3zJqxqrui
	6kZ+fGDB+AGPUagS+SSUOviNdsYaFGhYxvpN+5SSDpnXLeIo+K69/42RDfs4H/GDxAYO
	e3nIeLkz6unV0m0vgsp318/1QBDEYAP+SSoPzD8S+UUPXtaARr3i0+HO4scYKAr9ta77
	S7CQ==
X-Gm-Message-State: AKaTC00qfzbds+6q+xDC/nMNDWWXLgGbxkIUoaiHVHPtC+z757o1/g5Gbf+u1ZpCp40mPyWweF8+Z5URmWKDsqOF
X-Received: by 10.107.165.149 with SMTP id o143mr29190677ioe.21.1480521578844; 
	Wed, 30 Nov 2016 07:59:38 -0800 (PST)
MIME-Version: 1.0
Received: by 10.79.27.150 with HTTP; Wed, 30 Nov 2016 07:59:38 -0800 (PST)
From: Grigore Lupescu <grigore@arista.com>
Date: Wed, 30 Nov 2016 15:59:38 +0000
Message-ID: <CAC=inJhTHH9eeQ-jbC0STmV1MNocAc6Y0BDS02ptTVZboEeTvA@mail.gmail.com>
Subject: Re: Boot Linux through GRUB2 on AMD DB-FT3b-LC
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a1141d474ca3c15054286ca7c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22b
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
X-List-Received-Date: Wed, 30 Nov 2016 15:59:43 -0000

--001a1141d474ca3c15054286ca7c
Content-Type: text/plain; charset=UTF-8

Hello Andrei,

Unfortunately not - I cannot attach a serial. My only options excluding
HDMI output are LPC (ordered header) and USB (with hacks, don't want to try
this one yet). Any suggestions on debug would definitely help.

From the looks of it it might be a Coreboot problem rather than a GRUB2
problem but I am trying to wage out the possibility of something in the
middle.

Problem1 - Overflow each time I reach end of screen
Problem2 - Linux doesn't boot. I execute the below to boot:
grub> set root=(hd0,gpt2)
grub> linux /boot/vmlinuz-4.4...-generic root=/dev/sda2
grub> initrd /boot/initrd.img-4.4...-generic
grub> boot

I use a USB to SATA drive where I have the SSD plugged in (and legacy
Ubuntu Linux x64 4.4 on it).

### 1 ### Everything works
AMI BIOS 2.17.1246
Core Version 4.6.5.4
UEFI 2.3.1; PI 1.2
AMI BIOS + GRUB2.02beta2-36ubuntu3.1 => terminal_output=gfxterm, see
USB-SATA SSD as (hd0), (hd0, gpt0).., works both on USB2.0 and USB3.0.

### 1 ### Overflow screen + cannot boot Linux
Coreboot latest + GRUB2.02beta3 => terminal_output=vga_text, see USB-SATA
SSD as (usb0), (usb0, gpt0).., works only on USB2.0.

Thank you,
Grigore

--001a1141d474ca3c15054286ca7c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello Andrei,<div><br></div><div>Unfortunately not - I can=
not attach a serial. My only options excluding HDMI output are LPC (ordered=
 header) and USB (with hacks, don&#39;t want to try this one yet). Any sugg=
estions on debug would definitely help.</div><div><br></div><div>From the l=
ooks of it it might be a Coreboot problem rather than a GRUB2 problem but I=
 am trying to wage out the possibility of something in the middle.</div><di=
v><br></div><div>Problem1 - Overflow each time I reach end of screen<br></d=
iv><div>Problem2 - Linux doesn&#39;t boot. I execute the below to boot:</di=
v><div><div>grub&gt; set root=3D(hd0,gpt2)</div><div>grub&gt; linux /boot/v=
mlinuz-4.4...-generic root=3D/dev/sda2</div><div>grub&gt; initrd /boot/init=
rd.img-4.4...-generic</div><div>grub&gt; boot</div><div><br></div><div>I us=
e a USB to SATA drive where I have the SSD plugged in (and legacy Ubuntu Li=
nux x64 4.4 on it).</div><div><br></div><div><div>### 1 ### Everything work=
s</div><div>AMI BIOS 2.17.1246</div><div>Core Version 4.6.5.4</div><div>UEF=
I 2.3.1; PI 1.2</div></div><div>AMI BIOS + GRUB2.02beta2-36ubuntu3.1 =3D&gt=
; terminal_output=3Dgfxterm, see USB-SATA SSD as (hd0), (hd0, gpt0).., work=
s both on USB2.0 and USB3.0.</div><div><br></div><div>### 1 ### Overflow sc=
reen + cannot boot Linux<br></div><div>Coreboot latest + GRUB2.02beta3 =3D&=
gt; terminal_output=3Dvga_text, see USB-SATA SSD as (usb0), (usb0, gpt0)..,=
 works only on USB2.0.</div></div><div><br></div><div>Thank you,</div><div>=
Grigore</div></div>

--001a1141d474ca3c15054286ca7c--

