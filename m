Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ULHM6-00073m-H4
	for mharc-grub-devel@gnu.org; Thu, 28 Mar 2013 14:15:18 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37190)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kvirkvia@gmail.com>) id 1ULHM2-0006wI-4w
	for grub-devel@gnu.org; Thu, 28 Mar 2013 14:15:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kvirkvia@gmail.com>) id 1ULHLy-0007Pq-DT
	for grub-devel@gnu.org; Thu, 28 Mar 2013 14:15:14 -0400
Received: from mail-qe0-f45.google.com ([209.85.128.45]:41321)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kvirkvia@gmail.com>) id 1ULHLy-0007Pb-9K
	for grub-devel@gnu.org; Thu, 28 Mar 2013 14:15:10 -0400
Received: by mail-qe0-f45.google.com with SMTP id b4so5440777qen.32
	for <grub-devel@gnu.org>; Thu, 28 Mar 2013 11:15:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:from:date:message-id:subject:to
	:content-type; bh=CECaJ2iiU64fO65wVhajR/6L8vNFMVZFfNWFwkQWfso=;
	b=edJCv5GmH6WXuu3UoWFUEu+fNAqrbdg1cg3Z6vy8xhgI4LlJjDVMcnSWdugxwjQ5V1
	zjMmqoB9mTJPn/JWnb+m4bYj8MAY8tmxxGuX4HZdNmilsXgHQCQ61AzmTiV05ViFjc5e
	bOhM3gSxSyKi6GBrJRTu8QTfDbAiS6cps//hUthpQNOqNx4dhDo//2Uf9qehTBU9Jyi1
	l+91i8aQm09uxITrfhRTu6pifKOE0GS9CTX2WPCH60R1jXTWGn2xKPumwmubWsNBw+gy
	PqKn1+YqGtHZpfRzPrpk9zLMDNEIbRreUaWuQbLDFLHCCBc4lCR3/YaaNNXD02SaoYTf
	PZbA==
X-Received: by 10.224.33.14 with SMTP id f14mr133331qad.69.1364494509698; Thu,
	28 Mar 2013 11:15:09 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.224.117.145 with HTTP; Thu, 28 Mar 2013 11:14:49 -0700 (PDT)
From: Giorgi Kvirkvia <kvirkvia@gmail.com>
Date: Thu, 28 Mar 2013 19:14:49 +0100
Message-ID: <CACbJNwVNvyzRQT4PWKjkF0Y9UcsP3JAC3GykOjPn397eAqP5zQ@mail.gmail.com>
Subject: int13 drive emulation
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=20cf3074b9a48c907d04d90022fc
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.128.45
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
X-List-Received-Date: Thu, 28 Mar 2013 18:15:17 -0000

--20cf3074b9a48c907d04d90022fc
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

I wonder if it's possible to make a virtual INT13 drive which will be
internally driven by one  of grub's device drivers (I have USB in mind).
That would give potentially limitless power to user in terms of what to
chainload and where from.
That is definitely possible in general, Plop bootloader does it in
particular. I'm coming from userland coding so pardon my possible naivety,
but the only thing I can see which will interfere with that process, is
code being chainloaded overwriting grub's own, thus destroying running
driver/emulation code.

Can anybody confirm that it's possible or deny it? Some suggestions for
where to look for additional info on this case would be nice. I'm willing
to do actual coding, I just need some direction from more experienced
people in this kind of things.

P.S. I guess it's good idea to give you my reasoning behind what =E1=83=94=
=E1=83=AE=E1=83=90=E1=83=AA=E1=83=A2=E1=83=9A=E1=83=A7 I
want to do and why: I'm trying to boot Windows To Go installation from USB
drive on MacBookPro 8,2. MBP can EFI boot from USB, but Windows has trouble
with some devices when booted in that mode. Apparently MBP firmware applies
some tweaks to hardware in order to make them Windows-compatible. It boots
Windows in emulated BIOS mode while doing it. And because of the fact that
firmware for my particular MBP doesn't allow to boot in BIOS mode from
external drive, I installed Grub on local drive. It found USB drive without
any problems, but obviously it was unable to boot Windows USB.

Any help appreciated.

Giorgi

--20cf3074b9a48c907d04d90022fc
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div style>I wonder if it&#39;s possible=
 to make a virtual INT13 drive which will be internally driven by one =C2=
=A0of grub&#39;s device drivers (I have USB in mind). That would give poten=
tially limitless power to user in terms of what to chainload and where from=
.</div>

<div style>That is definitely possible in general, Plop bootloader does it =
in particular. I&#39;m coming from userland coding so pardon my possible na=
ivety, but the only thing I can see which will interfere with that process,=
 is code being chainloaded overwriting grub&#39;s own, thus destroying runn=
ing driver/emulation code.</div>

<div style><br></div><div style>Can anybody confirm that it&#39;s possible =
or deny it? Some suggestions for where to look for additional info on this =
case would be nice. I&#39;m willing to do actual coding, I just need some d=
irection from more experienced people in this kind of things.</div>

<div style><br></div><div style>P.S. I guess it&#39;s good idea to give you=
 my reasoning behind what =E1=83=94=E1=83=AE=E1=83=90=E1=83=AA=E1=83=A2=E1=
=83=9A=E1=83=A7 I want to do and why: I&#39;m trying to boot Windows To Go =
installation from USB drive on MacBookPro 8,2. MBP can EFI boot from USB, b=
ut Windows has trouble with some devices when booted in that mode. Apparent=
ly MBP firmware applies some tweaks to hardware in order to make them Windo=
ws-compatible. It boots Windows in emulated BIOS mode while doing it. And b=
ecause of the fact that firmware for my particular MBP doesn&#39;t allow to=
 boot in BIOS mode from external drive, I installed Grub on local drive. It=
 found USB drive without any problems, but obviously it was unable to boot =
Windows USB.</div>

<div style><br></div><div style>Any help appreciated.</div><div style><br><=
/div><div style>Giorgi</div></div>

--20cf3074b9a48c907d04d90022fc--

