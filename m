Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pne27-0001aR-QY
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2011 16:26:35 -0500
Received: from [140.186.70.92] (port=58907 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pne1x-0001Bk-U0
	for grub-devel@gnu.org; Thu, 10 Feb 2011 16:26:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1PndrM-0002Im-Cp
	for grub-devel@gnu.org; Thu, 10 Feb 2011 16:15:29 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:46196)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1PndrM-0002II-0D
	for grub-devel@gnu.org; Thu, 10 Feb 2011 16:15:28 -0500
Received: by iwc10 with SMTP id 10so1887774iwc.0
	for <grub-devel@gnu.org>; Thu, 10 Feb 2011 13:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6d9xvPvRX86vbxzHs6f21h76I7sJvd7fNSw2gRcWqSw=;
	b=wyfSU6EJbzESYdOJSSdp/u+vCC11yLFof4eviY/waY6bLT151CHbs6ZA8jfPIF9dU6
	H0CMZqfhg4ZeMh0TZO69LLNvYm4qr3sOoCldUAaKllqZJd1uWcr4zK27Jg7cFtSm/nKY
	2XifBKimjdcr5Q3aw/ifHS1u8xpKCtJB76KPM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=C1Ugc+4MRhK6ooOD75rIKe0yOPv9xigVI+PTHrvVKnvYts7ZK+Gwgtf2F6SpYUiRXo
	CQKAMPhQHzeqOpP3RbdYg9yo1bZKVdOntkXbA+38lWwbPAeSmGexTcsdjgUEdtQ0AvEH
	PfrOG9N1ywwuvVCFvLbq8xRc11g6SB5tEW28g=
MIME-Version: 1.0
Received: by 10.231.36.7 with SMTP id r7mr23104031ibd.136.1297372526766; Thu,
	10 Feb 2011 13:15:26 -0800 (PST)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.166.193 with HTTP; Thu, 10 Feb 2011 13:15:26 -0800 (PST)
In-Reply-To: <20110209134530.GB8349@riva.ucam.org>
References: <20110209134530.GB8349@riva.ucam.org>
Date: Thu, 10 Feb 2011 22:15:26 +0100
X-Google-Sender-Auth: L-VkcS-D4m190u5QxnXXQnnMjo8
Message-ID: <AANLkTikGvwyShNt_bH_jeBpW=F08gv8xUv5c_aQNXNh7@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
Subject: Re: FreeBSD relocator crash
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Feb 2011 21:26:28 -0000

2011/2/9 Colin Watson <cjwatson@ubuntu.com>:
> While working on Debian bug #612128 in a KVM instance, I found that any
> call to kfreebsd_module_elf seems to crash GRUB (1.99~rc1). =C2=A0I
> reproduced this with both FreeBSD 7.2 + acpi.ko and FreeBSD 8.1 +
> ufs.ko. =C2=A0This sequence of commands:
>
> =C2=A0kfreebsd /boot/kfreebsd-8.1-1-686.gz
> =C2=A0set debug=3Dall
> =C2=A0kfreebsd_module_elf /lib/modules/8.1-1-686/ufs.ko
>
> ... results in this sequence of debug messages just before hanging:

I suggest a regression search. The following combination is
widely tested and known to work:

- GRUB 1.98+20100804-14
- kfreebsd /boot/kfreebsd-8.1-1-amd64.gz
- kfreebsd_module_elf /lib/modules/8.1-1-amd64/opensolaris.ko
- kfreebsd_module_elf /lib/modules/8.1-1-amd64/zfs.ko

--=20
Robert Millan

