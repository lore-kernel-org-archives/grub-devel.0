Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XYWHR-0000xV-Kh
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2014 04:26:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33738)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1XYWHO-0000tp-SS
	for grub-devel@gnu.org; Mon, 29 Sep 2014 04:25:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1XYWHO-0007ql-7T
	for grub-devel@gnu.org; Mon, 29 Sep 2014 04:25:58 -0400
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:33021)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1XYWHO-0007qJ-0m
	for grub-devel@gnu.org; Mon, 29 Sep 2014 04:25:58 -0400
Received: by mail-wi0-f177.google.com with SMTP id cc10so401933wib.16
	for <grub-devel@gnu.org>; Mon, 29 Sep 2014 01:25:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=aKo88X+DNZ/mY+7Vafg9zXQ/y1iaT9TGhdVVpNb2HTM=;
	b=dwp0liSmvxKdOzy2jp72KJJ89N7hOEmhFTC0t0Msqx0A2zYbc6/zjQqC6rKMMGuSCl
	9SxkL1o5VcFqaZax297Sa7ncmw5N5+pyQNYDSuWBKDsSPONc3eiXTigbRriA9X2qA/lg
	x+gs2/pkD/VunNeC01prdv5uazm7FrK+iIoZvL190gWsWR/DqPwYzMBuZo561oI4H9LJ
	yiEv9nEscMU3MjOOHrhAdchreXIzxhWzmwxpeg3XgeevGtc/JhijtBiZS9RV6bRnRUa5
	zarU+JRkQgaLgS5m8X3dYRITyuzp+lWYDjMb6RVgwEFpEVu9hrN/UPI+dUfFP0UQPWf/
	zw/w==
MIME-Version: 1.0
X-Received: by 10.180.83.195 with SMTP id s3mr65674392wiy.12.1411979151645;
	Mon, 29 Sep 2014 01:25:51 -0700 (PDT)
Received: by 10.194.192.132 with HTTP; Mon, 29 Sep 2014 01:25:51 -0700 (PDT)
Date: Mon, 29 Sep 2014 10:25:51 +0200
Message-ID: <CAN9vWD+Trv9D3VAQzBUPo-6XqmQEY5==+y2hZ64BgfXyB4UT0A@mail.gmail.com>
Subject: get partition by name
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=f46d04428d1cc3a0b0050430035c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 29 Sep 2014 08:25:59 -0000

--f46d04428d1cc3a0b0050430035c
Content-Type: text/plain; charset=UTF-8

Hi,

currently GRUB allows selecting partitions by the partition number only -
like (hd0,11).
Sometimes - especially for embedded systems it would be useful to be able
to select them by the name define in the partition table. like: (hd0,boot)
or (hd0,rootfs).

Are they any plans(or existing features which I missed) for this?

Regards
Michael

--f46d04428d1cc3a0b0050430035c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div>currently GRUB allows selecting par=
titions by the partition number only - like (hd0,11).</div><div>Sometimes -=
 especially for embedded systems it would be useful to be able to select th=
em by the name define in the partition table. like: (hd0,boot) or (hd0,root=
fs).</div><div><br></div><div>Are they any plans(or existing features which=
 I missed) for this?</div><div><br></div><div>Regards</div><div>Michael</di=
v></div>

--f46d04428d1cc3a0b0050430035c--

