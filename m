Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dnzyP-000080-E5
	for mharc-grub-devel@gnu.org; Sat, 02 Sep 2017 00:23:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49373)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arindamkhan2003@gmail.com>) id 1dnzyM-00007h-VT
	for grub-devel@gnu.org; Sat, 02 Sep 2017 00:23:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arindamkhan2003@gmail.com>) id 1dnzyJ-0007wa-QW
	for grub-devel@gnu.org; Sat, 02 Sep 2017 00:23:54 -0400
Received: from mail-pg0-x230.google.com ([2607:f8b0:400e:c05::230]:34623)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arindamkhan2003@gmail.com>)
	id 1dnzyJ-0007vu-HU
	for grub-devel@gnu.org; Sat, 02 Sep 2017 00:23:51 -0400
Received: by mail-pg0-x230.google.com with SMTP id t193so5531922pgc.1
	for <grub-devel@gnu.org>; Fri, 01 Sep 2017 21:23:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:mime-version:subject:message-id:references:to:date;
	bh=UhChJyLYZWuaVhFHcGwy3vw9SQmmw1XM5wfRH5yA6lQ=;
	b=dULZmCH9JJz6fF/S9/p316BSfvv2Kive8jXLphCw6tD2P+jfnjtWL4uSXebgW0wr8t
	Qrg1Ff/SUJZN3D9N8sxLtjUmNeXGLul7MVCrNqSla1mEt2ChqSQe3d0fe+3d+T7lQTeE
	eTuFFVFcYtZ7hT5Ec9Px6r8ZHLbmJ8fE0f740ZwlMwRTkMdaJT//i0WkigpXxQsEp+MT
	i/IkW9v1bl/QrfF/Uox6xEeu0lXLHOd2olpkgZkDik4C7ra/wAdTXQoEO+vgk0iycYDC
	DjddRXugx6EOIg9IsXweZt+xWA18S1QhYv+m2Xm2MNWPaxqqrI+u2hJz2BlSm7TIJJ5P
	d9Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:mime-version:subject:message-id:references
	:to:date;
	bh=UhChJyLYZWuaVhFHcGwy3vw9SQmmw1XM5wfRH5yA6lQ=;
	b=AwefZdAODI29JWVLJ2sFpxsEOqcOxhJurpceccHrH1BpUcxzFeVg29txhsAGF1LwPM
	ilnt1Y8RQXMXR43NwqzpOq7R/BFwZVh1OLWwHRr+Go7DGvPIpWOkanNpghgPTR70bBH0
	pDV5Vvx5/TRAAG1pDHgfM+qr8qdn0GFCQ8OvXr4cqzuFjug8oKw8WHXB33FFnls4k6lk
	ZDbLs2q1Da6vfsszMXPyxY/qKMTE4TZqoQ6/xSkVWVsLEMXrOux0OkZxL+k1CHVVN7/v
	rsbEWwyySnUnLVXg5ppjC0nqcqDe3XCiIDQYxli8OkABGueasCMQPJOu5CIabcSP7lEy
	7YdQ==
X-Gm-Message-State: AHPjjUjEwuwyFbkC6rJ8mWNg1FFJGVOEqv9lo8oPc68peDyPcAeqTPoS
	vAvpMjwwKUgrFKm5ZNM=
X-Google-Smtp-Source: ADKCNb7zJ+E61Qcw29EJfxAu50+9KnMFMN7QX8EKnCzJuq4l760SEbszlRnVIBXHBTHBwWcuwPa2/g==
X-Received: by 10.98.9.89 with SMTP id e86mr4537989pfd.303.1504326230457;
	Fri, 01 Sep 2017 21:23:50 -0700 (PDT)
Received: from [192.168.0.103] ([103.221.71.83])
	by smtp.gmail.com with ESMTPSA id
	i72sm2160295pfi.124.2017.09.01.21.23.49 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 01 Sep 2017 21:23:50 -0700 (PDT)
From: Arindam Khan <arindamkhan2003@gmail.com>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_32A8F100-0B6B-497B-AE84-1F3C86D976BA"
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Fwd: PCIe communication at linux command in
	grub-core/loader/i386/linux.c
Message-Id: <75176022-5C82-41E4-A764-043739BDCA26@gmail.com>
References: <DD367C21-CCFD-46BF-85CE-388268A2CFD9@gmail.com>
To: grub-devel@gnu.org
Date: Sat, 2 Sep 2017 09:53:46 +0530
X-Mailer: Apple Mail (2.3273)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c05::230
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
X-List-Received-Date: Sat, 02 Sep 2017 04:23:56 -0000


--Apple-Mail=_32A8F100-0B6B-497B-AE84-1F3C86D976BA
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> Begin forwarded message:
>=20
> From: Arindam Khan <arindamkhan2003@gmail.com>
> Subject: PCIe communication at linux command in =
grub-core/loader/i386/linux.c
> Date: 2 September 2017 at 09:48:40 IST
> To: grub-devel@gnu.org
>=20
> Hi,
>=20
>   I have a PCIe 4x card in PCIe slots, which does a communication to =
card, before =E2=80=9Clinux=E2=80=9D command is loaded. I had an =
implementation of PCIe communication which perfectly works for BIOS =
based system. However, when i configure he GRUB2 for EFI system and =
install it, the same communication to PCIe board does not occur. It is =
not able to read/write BAR2 address and giving communication error.
>=20
>=20
> I have following questions in this regard -=20
> a) Is any changes in GRUB2 for UEFi system for PCIe communication
> b) TLP packet generated for PCIe communication uses 32-bit or 64-bit =
address?. Because BIOS uses 32-bit address only for PCIe TLP.
>=20
> with regards,
> Arindam


--Apple-Mail=_32A8F100-0B6B-497B-AE84-1F3C86D976BA
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dutf-8"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space;" =
class=3D""><br class=3D""><div><br class=3D""><blockquote type=3D"cite" =
class=3D""><div class=3D"">Begin forwarded message:</div><br =
class=3D"Apple-interchange-newline"><div style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px;" class=3D""><span=
 style=3D"font-family: -webkit-system-font, Helvetica Neue, Helvetica, =
sans-serif; color:rgba(0, 0, 0, 1.0);" class=3D""><b class=3D"">From: =
</b></span><span style=3D"font-family: -webkit-system-font, Helvetica =
Neue, Helvetica, sans-serif;" class=3D"">Arindam Khan &lt;<a =
href=3D"mailto:arindamkhan2003@gmail.com" =
class=3D"">arindamkhan2003@gmail.com</a>&gt;<br =
class=3D""></span></div><div style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px;" class=3D""><span =
style=3D"font-family: -webkit-system-font, Helvetica Neue, Helvetica, =
sans-serif; color:rgba(0, 0, 0, 1.0);" class=3D""><b class=3D"">Subject: =
</b></span><span style=3D"font-family: -webkit-system-font, Helvetica =
Neue, Helvetica, sans-serif;" class=3D""><b class=3D"">PCIe =
communication at linux command in grub-core/loader/i386/linux.c</b><br =
class=3D""></span></div><div style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px;" class=3D""><span =
style=3D"font-family: -webkit-system-font, Helvetica Neue, Helvetica, =
sans-serif; color:rgba(0, 0, 0, 1.0);" class=3D""><b class=3D"">Date: =
</b></span><span style=3D"font-family: -webkit-system-font, Helvetica =
Neue, Helvetica, sans-serif;" class=3D"">2 September 2017 at 09:48:40 =
IST<br class=3D""></span></div><div style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px;" class=3D""><span=
 style=3D"font-family: -webkit-system-font, Helvetica Neue, Helvetica, =
sans-serif; color:rgba(0, 0, 0, 1.0);" class=3D""><b class=3D"">To: =
</b></span><span style=3D"font-family: -webkit-system-font, Helvetica =
Neue, Helvetica, sans-serif;" class=3D""><a =
href=3D"mailto:grub-devel@gnu.org" class=3D"">grub-devel@gnu.org</a><br =
class=3D""></span></div><br class=3D""><div class=3D""><div =
class=3D"">Hi,<br class=3D""><br class=3D""> &nbsp;&nbsp;I have a PCIe =
4x card in PCIe slots, which does a communication to card, before =
=E2=80=9Clinux=E2=80=9D command is loaded. I had an implementation of =
PCIe communication which perfectly works for BIOS based system. However, =
when i configure he GRUB2 for EFI system and install it, the same =
communication to PCIe board does not occur. It is not able to read/write =
BAR2 address and giving communication error.<br class=3D""><br =
class=3D""><br class=3D"">I have following questions in this regard - =
<br class=3D"">a) Is any changes in GRUB2 for UEFi system for PCIe =
communication<br class=3D"">b) TLP packet generated for PCIe =
communication uses 32-bit or 64-bit address?. Because BIOS uses 32-bit =
address only for PCIe TLP.<br class=3D""><br class=3D"">with regards,<br =
class=3D"">Arindam </div></div></blockquote></div><br =
class=3D""></body></html>=

--Apple-Mail=_32A8F100-0B6B-497B-AE84-1F3C86D976BA--

