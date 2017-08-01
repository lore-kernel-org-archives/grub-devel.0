Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dcXYw-0005g4-9n
	for mharc-grub-devel@gnu.org; Tue, 01 Aug 2017 09:50:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57448)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <f.dehghan96@gmail.com>) id 1dcW4y-0002oq-3O
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:15:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <f.dehghan96@gmail.com>) id 1dcW4x-0007ve-8A
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:15:16 -0400
Received: from mail-ua0-x22f.google.com ([2607:f8b0:400c:c08::22f]:35342)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <f.dehghan96@gmail.com>)
	id 1dcW4x-0007us-3m
	for grub-devel@gnu.org; Tue, 01 Aug 2017 08:15:15 -0400
Received: by mail-ua0-x22f.google.com with SMTP id d29so6029261uai.2
	for <grub-devel@gnu.org>; Tue, 01 Aug 2017 05:15:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=leUx90RKf9sX2a04gi+ZULv/W0+IsYhb43HqR/PgoJQ=;
	b=ApMcOxcDHJ2ehJ5zHgPVSxQf7p1CbkNmlHoqRKsPE2SrMtaN+mAGkDCLW5K5Lb2cVx
	oIDuy/1RfkIREH2fz8v3elDJet1WX5Avm3BvQgBia4BcyTsVQnV2/yIsZ/s4P86n+DH5
	1ZvhKxH8DNioz0NVInq+KU6RTBc7hZUzx1SAYOXBFN0EDqA2W8Pj8GQW42NiDnXQWlgD
	M/t5Ow2GVkm3s2x8enb4zL5td/izN9w3NEP1ThI8J1zuFMXB1Wzr2jAxbkvnVaq38CV8
	9UFzCrM8lGRUo5Gs0Z9y3GK965HFOvBFJ238zreb/AtwYVbQfuzTilcmfX6lykwnJvnn
	/SEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=leUx90RKf9sX2a04gi+ZULv/W0+IsYhb43HqR/PgoJQ=;
	b=Piog7wFwf7eVJ1E5hYL//DnAxKbBoKL9z6JlU9ZLV4bNF1sApfIxumohMXRCfWKNQ8
	6/SfOtotWVw9ja0oNN96tOGVzlIEe5VdlYHKAduGgiGg3jHQMDXwgaSqOZZP+eHOXGUL
	cd4tM9MWvHjOPLrGQAThK39sJen6roFP+fvEdYLsd7JUTPoiihZoJn2NRLo37SPbZGFy
	8mVEFr6ZySJBL+yNkiMy38gY40b7fF0zx/J34yuBzof9Zp61TyM0/adXcUFJsWWMBKps
	R+DFpDc97pf2t3AnFws3MFz/JMt1RFR1JXcGLRYXhyuspAaGeRHQriAsNo3rHPAq9sK0
	urSQ==
X-Gm-Message-State: AIVw111GQbmLYkTlAAEUrFjnW8gGKZwRe3izf/HVzCKlv/CE/F2h9D53
	RSRTEPuLTgiwTEMXgmjuhkL8NN7OJZuS
X-Received: by 10.176.74.133 with SMTP id s5mr14255216uae.172.1501589712704;
	Tue, 01 Aug 2017 05:15:12 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.176.85.83 with HTTP; Tue, 1 Aug 2017 05:15:12 -0700 (PDT)
From: faezeh dehghan <f.dehghan96@gmail.com>
Date: Tue, 1 Aug 2017 16:45:12 +0430
Message-ID: <CAHc9PUSCUrWi2OTa1YFRq4nFkATHcMfoGeP8rvvugHUYseTbug@mail.gmail.com>
Subject: grub installer question
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="f403045f90586c99480555b01922"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::22f
X-Mailman-Approved-At: Tue, 01 Aug 2017 09:50:16 -0400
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
X-List-Received-Date: Tue, 01 Aug 2017 12:15:17 -0000

--f403045f90586c99480555b01922
Content-Type: text/plain; charset="UTF-8"

Hi
I am a newie in grub and kernel development. I want to change the grub
package (grub-installer(1.117+deb8u1)) and source so that it install
modules like LVM instead of making modules and load them in grub shell
after install. Is there any way of doing this ? I am so confused about the
package modules and Makefiles and can't trace them .
Thanks for your attention  :D

--f403045f90586c99480555b01922
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:&quot;ar=
ial black&quot;,sans-serif;font-size:large;color:rgb(103,78,167)">Hi=C2=A0<=
/div><div class=3D"gmail_default" style=3D"font-family:&quot;arial black&qu=
ot;,sans-serif;font-size:large;color:rgb(103,78,167)">I am a newie in grub =
and kernel development. I want to change the grub package (grub-installer(1=
.117+deb8u1)) and source so that it install modules like LVM instead of mak=
ing modules and load them in grub shell after install. Is there any way of =
doing this ? I am so confused about the package modules and Makefiles and c=
an&#39;t trace them .</div><div class=3D"gmail_default" style=3D"font-famil=
y:&quot;arial black&quot;,sans-serif;font-size:large;color:rgb(103,78,167)"=
>Thanks for your attention =C2=A0:D</div></div>

--f403045f90586c99480555b01922--

