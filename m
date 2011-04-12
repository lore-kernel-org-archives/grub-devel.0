Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9ayP-00078Y-RR
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 06:37:29 -0400
Received: from eggs.gnu.org ([140.186.70.92]:44277)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q9ayL-00075r-Qc
	for grub-devel@gnu.org; Tue, 12 Apr 2011 06:37:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q9ayJ-0005gM-N2
	for grub-devel@gnu.org; Tue, 12 Apr 2011 06:37:25 -0400
Received: from mail-yi0-f41.google.com ([209.85.218.41]:56050)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q9ayJ-0005gI-Kj
	for grub-devel@gnu.org; Tue, 12 Apr 2011 06:37:23 -0400
Received: by yib18 with SMTP id 18so3154643yib.0
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 03:37:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=DmeoUlUCtXmkGUC7CzwE0rqqbXwXFkJqBTdJvFUyNHw=;
	b=RnhaUF8xNVMm1Pv72Y4K1GYYTzbFWa6vJr0QMf3tRpeqkgA/drDwiZ9gLVNQNGxGw4
	5hY8Hgs8fG2i0SYz+ksy3ev+CO8aGnxWElg3emCXqSC+KRi99Wi3llqrrJGTd0LgGaqQ
	uX1H5VWs/gTL0x0YBTjAldugtfESTcuyHEzW8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=nAq6fo73ERh/Cfs44gZkT4rFgDL3LNKdyhP2d7Z98B4jlpQPHxtKm+tMy1mPPp/F81
	rFxw3vwOLn9zlil1hwH+OsSFWCG8xwLvWV8TXTMVExyn4+N4kQUspHLN5pXLdsKpvtxt
	cd2fioQzC6hpq7ONJmLhzWCsV1KklJwnI93KE=
MIME-Version: 1.0
Received: by 10.151.87.6 with SMTP id p6mr5375271ybl.352.1302604642977; Tue,
	12 Apr 2011 03:37:22 -0700 (PDT)
Received: by 10.151.38.14 with HTTP; Tue, 12 Apr 2011 03:37:22 -0700 (PDT)
In-Reply-To: <4D9DD2C2.8070207@gmail.com>
References: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>
	<4D9C211E.3090002@gmail.com>
	<BANLkTim_fjGLFEutgPX1cgnefaWDi5mQog@mail.gmail.com>
	<4D9C5921.2080408@gmail.com>
	<BANLkTimCtxO-8kU-ODxDo4hqX6=o+eYcxA@mail.gmail.com>
	<4D9C82D9.8040305@gmail.com>
	<BANLkTik0Q2A0FWLhe6JDzA__NnzmQbYTrA@mail.gmail.com>
	<4D9DD2C2.8070207@gmail.com>
Date: Tue, 12 Apr 2011 16:07:22 +0530
Message-ID: <BANLkTikwfmNkTH6_KhtGsPWHPbD9YYj-cQ@mail.gmail.com>
Subject: Re: With grub.cfg Linux Kernel boot hangs
From: Naresh Bhat <nareshgbhat@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.218.41
Cc: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Apr 2011 10:37:28 -0000

Hi Vladimir,

Yes, I have tried with the option debug=3Drelocator but nothing is the
progress. Yes, I wanted to attach the video. But the video size is
about 38MB size. I am not able to attach to the e-mail...let me see..I
can cut down the video and try to send.

--Thanks and Regards
"For things to change, we must change"
-Naresh Bhat

2011/4/7 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 07.04.2011 13:13, Naresh Bhat wrote:
>> 1. I have downloaded GRUB from ftp://alpha.gnu.org/gnu/grub/
>> 2. No luck with debug=3Drelocator option. Same thing is repeated.
> I need the output with debug=3Drelocator in latest bzr. Also the pohotos
> you sent me contain only EFI shell
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

