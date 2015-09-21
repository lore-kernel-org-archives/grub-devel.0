Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ze5KL-0000by-3h
	for mharc-grub-devel@gnu.org; Mon, 21 Sep 2015 13:56:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ze5KJ-0000bO-4v
	for grub-devel@gnu.org; Mon, 21 Sep 2015 13:56:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ze5KF-0003CU-0l
	for grub-devel@gnu.org; Mon, 21 Sep 2015 13:56:31 -0400
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:36964)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ze5KE-0003BT-MB
	for grub-devel@gnu.org; Mon, 21 Sep 2015 13:56:26 -0400
Received: by wicfx3 with SMTP id fx3so123002261wic.0
	for <grub-devel@gnu.org>; Mon, 21 Sep 2015 10:56:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=content-type:mime-version:subject:from:in-reply-to:date:cc
	:content-transfer-encoding:message-id:references:to;
	bh=OMXWTlqqPJ8aSHab0s2kocq92pqbiFB7f0uFNpG4m7A=;
	b=ehcY1T5wAhVKmVuR3Gk1Q4Hk4ibBnGbIgwa1nar2hYfJkIpawUi0M1++lbQeXJfR5I
	y7SWTRC5BUF3ct/Q3fkm5d0Mi0EjQykX9GT+dw7P7jkq8CnLGYTOhPBfpmSUWRJ2dsDA
	LBAfAaUFZZ26nmLOFUSuYmC5C6Mx5dtdmhTUwCQDmip/ayzmoti5qBL4Dd5dJBLXm7RJ
	Fslu9DTX+/sLVUoDN83iZW+iZChIguMOcvhXo6u0km32PE2lRs/rLzsSrZE1CBZSOP/7
	s4GMK+spa6RrPdd/egbMPvyL8qiRjQtlPY07CPrYGuyvZQuJjFO2c0DVtzV/BfeJngGJ
	jxHQ==
X-Received: by 10.180.221.199 with SMTP id qg7mr13041171wic.23.1442858185518; 
	Mon, 21 Sep 2015 10:56:25 -0700 (PDT)
Received: from [10.15.146.174] ([195.226.164.210])
	by smtp.gmail.com with ESMTPSA id
	r4sm14627665wia.19.2015.09.21.10.56.24
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 21 Sep 2015 10:56:24 -0700 (PDT)
Content-Type: text/plain;
	charset=koi8-r
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] Ensure that MIPS target code is compiled for the O32 ABI.
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: iPhone Mail (12H321)
In-Reply-To: <87io73bvpd.fsf@netris.org>
Date: Mon, 21 Sep 2015 19:56:23 +0200
Content-Transfer-Encoding: quoted-printable
Message-Id: <50E0C9BD-4536-4701-822B-E9EC73A038A4@gmail.com>
References: <1440009323-8667-1-git-send-email-mhw@netris.org>
	<55D6A36D.205@gmail.com> <876147ryhy.fsf@netris.org>
	<55DAC58C.1030105@gmail.com> <87si79nmp3.fsf@netris.org>
	<55DAD1F9.7080302@gmail.com> <55DAE394.6030306@gmail.com>
	<87mvxfp6y8.fsf@netris.org> <55F2EDF4.4040207@gmail.com>
	<87a8srjb1h.fsf@netris.org> <55F583DD.2020805@gmail.com>
	<87pp1lx559.fsf@netris.org> <55FE39BA.5030001@gmail.com>
	<87io73bvpd.fsf@netris.org>
To: Mark H Weaver <mhw@netris.org>
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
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
X-List-Received-Date: Mon, 21 Sep 2015 17:56:32 -0000

Did you also test cross-compile (building for BE MIPS in your case)?

=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =D3 iPhone

> 21 =D3=C5=CE=D4. 2015 =C7., =D7 18:09, Mark H Weaver <mhw@netris.org> =CE=C1=
=D0=C9=D3=C1=CC(=C1):
>=20
> Andrei Borzenkov <arvidjaar@gmail.com> writes:
>=20
>> 14.09.2015 02:37, Mark H Weaver =D0=C9=DB=C5=D4:
>>>=20
>>> The little-endian-option test fails with GCC 5.2.0.  The relevant errors=

>>> from config.log are:
>>>=20
>>>   gcc: error: unrecognized command line option '-target'
>>>   gcc: error: unrecognized command line option '-mlittle-endian'
>>=20
>> Oh, well ... let's try once more.
>=20
> Your newest patches work for me with both GCC and Clang.  I think they
> are ready to push.
>=20
>     Thanks!
>       Mark

