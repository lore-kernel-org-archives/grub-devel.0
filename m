Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1as9RS-0000H1-LD
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 09:42:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41095)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gatis.paeglis@gmail.com>) id 1as9RP-0000Av-HC
	for grub-devel@gnu.org; Mon, 18 Apr 2016 09:42:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gatis.paeglis@gmail.com>) id 1as9RO-0002DC-IN
	for grub-devel@gnu.org; Mon, 18 Apr 2016 09:42:15 -0400
Received: from mail-ob0-x22b.google.com ([2607:f8b0:4003:c01::22b]:36208)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gatis.paeglis@gmail.com>) id 1as9RO-0002Bs-Ba
	for grub-devel@gnu.org; Mon, 18 Apr 2016 09:42:14 -0400
Received: by mail-ob0-x22b.google.com with SMTP id j9so96668683obd.3
	for <grub-devel@gnu.org>; Mon, 18 Apr 2016 06:42:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=QpT55c8QCFHFlhwDIxo+34OAkdMg9KYa0zOilAgN1+c=;
	b=03Wl2GVkgAkz2/WMYysY5zk5ejEmJROHR9QMok3TzA0LvbxSdSjwW4YzqZCbJj0gFx
	3RUJZsTN8m8UaLWrR67KKER58rFlay/VNzN0axTDR1k3EIbvoMFjVQI4p1TTg9s6aA3v
	fcH8/0aGPNcsU8zWuzZ1Akz/+D4jBa8v8w54k/NcoNqZTP0MirXsyMk7gTUuBADFlBA9
	jURaNhRFmXkAfw6VNMvVrEYT+WwclRuhLhh+7DXdctY4/xhCFeD0Ztmc6Ihaln8A5ygR
	kA33vKUz/QfRRYkpdZ5dGXcFk8iEKKa3CCVXRIwgUZEriyKIHyhpBp2jua+kRZ+b4fSh
	jqRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=QpT55c8QCFHFlhwDIxo+34OAkdMg9KYa0zOilAgN1+c=;
	b=Xt8i+2Y/G8qS4i57UdH6kSr+DrT3xrVpAIkYm6AgBpbkExYd16wUMJqTNWN6U6oUjS
	uirTmXOGPeV5Z7wYp94JFA+OHMepLYvxy+CaZk9lzOTeVxhjEJLRXKtbQZXfr3jpjo3f
	4HxjlF8zOWM/TJOkx6MSVts3XMLeAllNVOVOgMK5o3AHZK94pvQTr8d/5PqD5VUGmqoj
	9qYAfDGqLEk7efs3u1Hz7gTu8q1o07CiObsssypUNKys4wL3J+gddhzTtL1snx2tCHCT
	byYfa+Ss2BY9Sb5vn6QislmeU54jCsqbf47/Cb6cqtIpyZ+mbbtDIraviYvLWlVmOJaW
	Kbgw==
X-Gm-Message-State: AOPr4FUBhjL6JnD/7YiveQJWaefkqePXQbIaEVI5/9Y0YfAHO58S0Qp+y7xLXD+ce473KnFg7OUWcipuO1qr/Q==
MIME-Version: 1.0
X-Received: by 10.60.94.148 with SMTP id dc20mr16429479oeb.28.1460986933038;
	Mon, 18 Apr 2016 06:42:13 -0700 (PDT)
Received: by 10.202.192.4 with HTTP; Mon, 18 Apr 2016 06:42:13 -0700 (PDT)
Date: Mon, 18 Apr 2016 15:42:13 +0200
Message-ID: <CAAccQR1MhNfpGPvq5jL7D2gRCz9wyAvimfNoHqi7xCorK1Xr3Q@mail.gmail.com>
Subject: GRUB and File System consistency check.
From: gatis paeglis <gatis.paeglis@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=089e011838c42a55c90530c287fa
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c01::22b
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
X-List-Received-Date: Mon, 18 Apr 2016 13:42:16 -0000

--089e011838c42a55c90530c287fa
Content-Type: text/plain; charset=UTF-8

Hello,

I have one mystery that I can't find an answer to. I see that most distros
keep kernel/initramfs images on the same partition as the root file system.
Isn't this unsafe in a scenario where there is a power cut and then next
time when booting, GRUB will be reading kernel/initramfs from an
inconsistent file system?

Is it FS drivers in GRUB that are responsible to replay that FS journal or
a system builder should provide its own ad-hoc solution for ensuring FS
consistency before GRUB attempts to read from it?

--089e011838c42a55c90530c287fa
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<br><div><br>I have one mystery that I can&#39;t fin=
d an answer to. I see that most distros keep kernel/initramfs images on the=
 same partition as the root file system. Isn&#39;t this unsafe in a scenari=
o where there is a power cut and then next time when booting, GRUB will be =
reading kernel/initramfs from an inconsistent file system?<br><br>Is it FS =
drivers in GRUB that are responsible to replay that FS journal or a system =
builder should provide its own ad-hoc solution for ensuring FS consistency =
before GRUB attempts to read from it?<br><br><br><br><br></div></div>

--089e011838c42a55c90530c287fa--

