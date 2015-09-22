Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZeRKm-0001Q7-9f
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2015 13:26:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60443)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZeRKj-0001Pn-L3
	for grub-devel@gnu.org; Tue, 22 Sep 2015 13:26:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZeRKe-00084r-ML
	for grub-devel@gnu.org; Tue, 22 Sep 2015 13:26:25 -0400
Received: from mail-wi0-x233.google.com ([2a00:1450:400c:c05::233]:37661)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZeRKe-00084n-G9
	for grub-devel@gnu.org; Tue, 22 Sep 2015 13:26:20 -0400
Received: by wicfx3 with SMTP id fx3so34680396wic.0
	for <grub-devel@gnu.org>; Tue, 22 Sep 2015 10:26:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=content-type:mime-version:subject:from:in-reply-to:date:cc
	:content-transfer-encoding:message-id:references:to;
	bh=KBKIcewkuILia9vV3luNylV/XSVQ+UY2jskhp4nrzhI=;
	b=JiDG+LLHSuFPG1wRxtVewCEd7mD9KVRKkgW7WX1ohs1W8uNh2xx8HMyS/DRkBD+5Am
	N9GhzoVhm0JUFguiN6Or8CEgdPMyJSyErn5nn5NC3HKXVIu6UZwqsW4i64nsq44eklTY
	IYhvXMjJSEJUtAItErjFnYuxnDTU/cFRiKo3fMERNXPCSiAA0bIam6kHYR1I8pQzNOAL
	g2wOCOreQHtGOPbx/9XM8SxVrrhIhyp0D7Qlq1Moj1AuqyWWvlgpOFCVJfQGBjmpvWd2
	ksoOL2uUlNGC4bi8rEEDrZPSXmmAiPq6BkqFH7u1MEaLRJYneIS1oiMylLHyrw5wtVjI
	r4qA==
X-Received: by 10.180.100.161 with SMTP id ez1mr22148269wib.60.1442942779808; 
	Tue, 22 Sep 2015 10:26:19 -0700 (PDT)
Received: from [10.15.146.95] ([195.226.164.210])
	by smtp.gmail.com with ESMTPSA id
	cm6sm4182931wib.22.2015.09.22.10.26.18
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 22 Sep 2015 10:26:19 -0700 (PDT)
Content-Type: text/plain;
	charset=koi8-r
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] Ensure that MIPS target code is compiled for the O32 ABI.
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: iPhone Mail (12H321)
In-Reply-To: <87d1xafqci.fsf@netris.org>
Date: Tue, 22 Sep 2015 19:26:18 +0200
Content-Transfer-Encoding: quoted-printable
Message-Id: <DF85C70E-9FB5-42E0-BBAE-4316255C28CE@gmail.com>
References: <1440009323-8667-1-git-send-email-mhw@netris.org>
	<55D6A36D.205@gmail.com> <876147ryhy.fsf@netris.org>
	<55DAC58C.1030105@gmail.com> <87si79nmp3.fsf@netris.org>
	<55DAD1F9.7080302@gmail.com> <55DAE394.6030306@gmail.com>
	<87mvxfp6y8.fsf@netris.org> <55F2EDF4.4040207@gmail.com>
	<87a8srjb1h.fsf@netris.org> <55F583DD.2020805@gmail.com>
	<87pp1lx559.fsf@netris.org> <55FE39BA.5030001@gmail.com>
	<87io73bvpd.fsf@netris.org>
	<50E0C9BD-4536-4701-822B-E9EC73A038A4@gmail.com>
	<87d1xafqci.fsf@netris.org>
To: Mark H Weaver <mhw@netris.org>
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::233
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 22 Sep 2015 17:26:26 -0000



=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =D3 iPhone

> 22 =D3=C5=CE=D4. 2015 =C7., =D7 17:03, Mark H Weaver <mhw@netris.org> =CE=C1=
=D0=C9=D3=C1=CC(=C1):
>=20
> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>> Did you also test cross-compile
>=20
> No.  My Yeeloong 8101B (based on the Loongson 2F processor) is my
> (relatively) high security machine, and I prefer to avoid running any
> code on it that was not built natively on it from source code.  That's
> also the reason I have not yet tried booting GRUB compiled with clang: I
> have not yet compiled clang on my Yeeloong, as it would take a long time
> to do so.
>=20
> I tested building grub with clang on a different machine (the Lemote
> Yeeloong 8133 laptop based on the Loongson 3A), but cannot run it there
> because that machine is not supported by GRUB afaict.
>=20
>> (building for BE MIPS in your case)?
>=20
> The Loongson 2F does not support big-endian mode.
>=20

I do not mean building for your system, but testing building for BE MIPS on n=
ative MIPS toolkit.=20


>     Thanks,
>       Mark

