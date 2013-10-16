Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VWagn-0004gT-Pz
	for mharc-grub-devel@gnu.org; Wed, 16 Oct 2013 19:39:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46226)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VWagk-0004fw-AR
	for grub-devel@gnu.org; Wed, 16 Oct 2013 19:39:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VWagj-0003LH-Eg
	for grub-devel@gnu.org; Wed, 16 Oct 2013 19:39:38 -0400
Received: from mail-ve0-x22e.google.com ([2607:f8b0:400c:c01::22e]:62614)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VWagj-0003LC-9r
	for grub-devel@gnu.org; Wed, 16 Oct 2013 19:39:37 -0400
Received: by mail-ve0-f174.google.com with SMTP id c14so792699vea.19
	for <grub-devel@gnu.org>; Wed, 16 Oct 2013 16:39:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=2D5UvwKCoinDBYLA+HkqrhqmvmBhVVAZqL3zEc4ipVs=;
	b=iww+C3P+//y2WVY2FdNOqt/E0zp3T8SK0mt/BWW/X4NR5FkI22hHzAjhTP0WJjCcHt
	tNzi7OvsUYv3RCwHMRdlL4fZx+QM6BuuoP0zTAjxPtbwGm6EmDQinQsgsovkbHPvAPej
	rlyI9qcwCHCxiPTHJT08HsYWkTol4ZgkHWsAoH9/NYba6FpNfLmFNOHdGMLQ0gFAoYRC
	8hVcqupF4lwv23t1WwGrxqw5FyFXUhCbQXqPVLeN9H/D0oCkx120e/MaoSG7Oc3LoxX8
	4ZQMOiAGUbtPWj5p4/7Ok04JXvLweKwimRNRbAIsV96TPCYwgOhEuorupPPDR2kwellG
	GiRA==
MIME-Version: 1.0
X-Received: by 10.221.58.212 with SMTP id wl20mr3013680vcb.19.1381966776175;
	Wed, 16 Oct 2013 16:39:36 -0700 (PDT)
Received: by 10.221.57.200 with HTTP; Wed, 16 Oct 2013 16:39:35 -0700 (PDT)
In-Reply-To: <525F21BF.7070707@gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E45E19.6080401@volny.cz>
	<51E59E32.4080608@volny.cz> <525F21BF.7070707@gmail.com>
Date: Wed, 16 Oct 2013 17:39:35 -0600
Message-ID: <CALUrRGd_=vKNPOWg95mExobMW0Cu4qNgrV1bfaZdAMP0zoFe1g@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::22e
Cc: Ales Nesrsta <starous@volny.cz>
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
X-List-Received-Date: Wed, 16 Oct 2013 23:39:40 -0000

On Wed, Oct 16, 2013 at 5:31 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Is any part of this thread still an issue?
> I marked it but it seems that there were couple of patches committed
> since then and suppsedly it fixes all problems mentioned.

I would need to try the latest repo, but even with some patches asked
to be tried, I never got the usb keyboard working.

BTW, I just got the null modem db9 cable today.  So maybe I can spend
some time on getting logs soon.

Javier.

