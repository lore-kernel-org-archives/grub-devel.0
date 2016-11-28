Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBjkB-0003u3-KA
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2016 09:50:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34272)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grigore@arista.com>) id 1cBQWb-0007j0-3d
	for grub-devel@gnu.org; Mon, 28 Nov 2016 13:19:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grigore@arista.com>) id 1cBQWa-0000O7-1i
	for grub-devel@gnu.org; Mon, 28 Nov 2016 13:19:33 -0500
Received: from mail-io0-x22b.google.com ([2607:f8b0:4001:c06::22b]:34556)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <grigore@arista.com>) id 1cBQWZ-0000Ne-Qn
	for grub-devel@gnu.org; Mon, 28 Nov 2016 13:19:31 -0500
Received: by mail-io0-x22b.google.com with SMTP id c21so235826838ioj.1
	for <grub-devel@gnu.org>; Mon, 28 Nov 2016 10:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arista.com; s=google;
	h=mime-version:from:date:message-id:subject:to;
	bh=ocWnGE7LVmzxXSY5aWb6LqGwlRiANafjdUOzoBg9YqI=;
	b=PGiP0zs/XbQJNmqmkGoe3aM4KN7FarWQuoRiEtBGj4xnZExau8w9msgg84/nCDRn4K
	trVk+AIyuPcpa+5gpv3T8lAtTvRl5ntnT71jOCk+NmeYqK3PHsWMHomSZWVaqjVfif33
	5BVZe1x0i2N7AbMmTNbfsTdGJhAJ88BaVZIMo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=ocWnGE7LVmzxXSY5aWb6LqGwlRiANafjdUOzoBg9YqI=;
	b=alMb5FFBn7u2FodxAfePyfPeUvbeDDDFBir5X3pWh8K6pHgAk1o1K/NlCRVC0uw+6h
	CfP6TOs2qupDUk5dlpCFTfc0aSln/Kz8FNyIMP2MyYi9fQ6SlUYQ6xqK2qM11fFPPheq
	o7AP/vSulGnAAMApfFzZ1mnyFbW6M2wXlh/Xe+KrV8GRTRDyq2siQ3IJXwoWto0TD7YM
	oUWjc8MQZwtXcBclO/y9qZaoaexWVanzhpBBZ7/jZ4h2/JfPY3ngSaBthRefvaySqluY
	IO+wMjOYHyo0INU9yFiZTY4ZJsXPiPV1eZnrP93z2TcKARzTtoTboikGdS/lDOgywyog
	AwIw==
X-Gm-Message-State: AKaTC02eiuHI7ZGjbhqkYHzWWfUqzCIPqozK55vOVY4XR7VdlDJLWRATZNpk7fsYH211xwYsSkSmRUXnIECRQDtJ
X-Received: by 10.36.101.5 with SMTP id u5mr19701465itb.45.1480357166733; Mon,
	28 Nov 2016 10:19:26 -0800 (PST)
MIME-Version: 1.0
Received: by 10.79.164.15 with HTTP; Mon, 28 Nov 2016 10:19:26 -0800 (PST)
From: Grigore Lupescu <grigore@arista.com>
Date: Mon, 28 Nov 2016 18:19:26 +0000
Message-ID: <CAC=inJi=28DqNqUuF=an0OyDz7B+kQ3oyzzp7Q8+zAcqgs+zaQ@mail.gmail.com>
Subject: Boot Linux through GRUB2 on AMD DB-FT3b-LC
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a1143e812107eb4054260839e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22b
X-Mailman-Approved-At: Tue, 29 Nov 2016 09:50:50 -0500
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
X-List-Received-Date: Mon, 28 Nov 2016 18:19:34 -0000

--001a1143e812107eb4054260839e
Content-Type: text/plain; charset=UTF-8

Hello,

I am trying to run Linux through the GRUB2 payload. I am using Coreboot and
AMD FT3B-LC and execute GRUB2 as a payload.

I have the latest Coreboot/GRUB2 sources, set config accordingly in
Coreboot, getting an image on HDMI and the GRUB2 payload is executing.
In GRUB2 payload I seem to have an overflow issue possibly related to the
*vga_text* mode. If I put a proprietary AMI BIOS, GRUB2 works without issue
in gfxterm mode and boots Linux without issue.

Using Coreboot every time the screen gets full of text, GRUB2 re-executes.
If I though set the terminal_output to cbmemc then commands would execute
but Linux still fails to execute - at the end GRUB2 would restart.

Also the GRUB2 payload on Coreboot does see the drive/files and attempts to
execute - I looks like a GRUB2/Coreboot config/code problem.

I execute the below in GRUB2 (which work on AMI BIOS + GRUB2).
grub> set root=(hd0,gpt2)
grub> linux /boot/vmlinuz-3.13.0-29-generic root=/dev/sda2
grub> initrd /boot/initrd.img-3.13.0-29-generic
grub> boot

1. Would anyone have any recommendation about the overflow in GRUB2 payload
? (when executed through Coreboot)
2. Any suggestions on debug the Linux boot given this board's limitations
on output (HDMI only) in GRUB2 ?

Thank you,
Grigore

--001a1143e812107eb4054260839e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><span style=3D"font-size:12.800000190734863px">Hello,</spa=
n><div style=3D"font-size:12.800000190734863px"><br></div><div style=3D"fon=
t-size:12.800000190734863px">I am trying to run Linux through the GRUB2 pay=
load. I am using Coreboot and AMD FT3B-LC and execute GRUB2 as a payload.</=
div><div style=3D"font-size:12.800000190734863px"><br></div><div style=3D"f=
ont-size:12.800000190734863px">I have the latest Coreboot/GRUB2 sources, se=
t config accordingly in Coreboot,=C2=A0getting an image on HDMI and the GRU=
B2 payload is executing.</div><div style=3D"font-size:12.800000190734863px"=
>In GRUB2 payload I seem to have an overflow issue possibly related to the=
=C2=A0<b>vga_text</b>=C2=A0mode. If I put a proprietary AMI BIOS, GRUB2 wor=
ks without issue in=C2=A0gfxterm mode and boots Linux without issue.</div><=
div style=3D"font-size:12.800000190734863px"><br></div><div style=3D"font-s=
ize:12.800000190734863px">Using Coreboot every time the screen gets full of=
 text, GRUB2 re-executes. If I though set the=C2=A0terminal_output to cbmem=
c then commands would execute but Linux still fails to execute - at the end=
 GRUB2 would restart.</div><div style=3D"font-size:12.800000190734863px"><b=
r></div><div style=3D"font-size:12.800000190734863px">Also the GRUB2 payloa=
d on Coreboot does see the drive/files and attempts to execute - I looks li=
ke a GRUB2/Coreboot config/code problem.</div><div style=3D"font-size:12.80=
0000190734863px"><br></div><div style=3D"font-size:12.800000190734863px">I =
execute the below in GRUB2 (which work on AMI BIOS + GRUB2).</div><div styl=
e=3D"font-size:12.800000190734863px"><div>grub&gt; set root=3D(hd0,gpt2)</d=
iv><div>grub&gt; linux /boot/vmlinuz-3.13.0-29-<wbr>generic root=3D/dev/sda=
2</div><div>grub&gt; initrd /boot/initrd.img-3.13.0-29-<wbr>generic</div><d=
iv>grub&gt; boot</div></div><div style=3D"font-size:12.800000190734863px"><=
br></div><div style=3D"font-size:12.800000190734863px">1. Would anyone have=
 any recommendation about the overflow in GRUB2 payload ? (when executed th=
rough Coreboot)</div><div style=3D"font-size:12.800000190734863px">2. Any s=
uggestions on debug the Linux boot given this board&#39;s limitations on ou=
tput (HDMI only) in GRUB2 ?</div><div style=3D"font-size:12.800000190734863=
px"><br></div><div style=3D"font-size:12.800000190734863px">Thank you,</div=
><div style=3D"font-size:12.800000190734863px">Grigore</div></div>

--001a1143e812107eb4054260839e--

