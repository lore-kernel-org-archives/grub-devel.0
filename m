Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V02o0-0006Rn-Ca
	for mharc-grub-devel@gnu.org; Fri, 19 Jul 2013 01:00:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41781)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V02nx-0006R6-Lt
	for grub-devel@gnu.org; Fri, 19 Jul 2013 01:00:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V02nw-0002f7-FL
	for grub-devel@gnu.org; Fri, 19 Jul 2013 01:00:33 -0400
Received: from mail-ie0-x22f.google.com ([2607:f8b0:4001:c03::22f]:57151)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V02nw-0002f2-8m
	for grub-devel@gnu.org; Fri, 19 Jul 2013 01:00:32 -0400
Received: by mail-ie0-f175.google.com with SMTP id a11so8810242iee.34
	for <grub-devel@gnu.org>; Thu, 18 Jul 2013 22:00:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=J4dnsXLNkftFPJq3GwWJ9mNS8b0TXW3NW/+xxAdid0s=;
	b=q5st4nAu/JBbc2UCku14+SdvHHn0jgoVwUOy1YpIPIH5TrmRBj0+4payhX4iAp7z5f
	UJErOcNyFlT9+gRjZRrlDcgcU36jxcbzOujjE+VPIyOTdTPjZgs04dOj/fvSRXkFjp8+
	NTk/W4aCXhaDsmLCm3DeDEsn9ZVusz7grUjcI/uWkCn+sN7nTf74LX43kTFPldM2mE2A
	4OPuCOJsdR3P6OJUhAMz92Pn2HVOZk8gsQ2pdPdxVbFYHfOgYm/7fL03Hh7Du7qonZDB
	Ro5TUxecJorhB429e/smVrhGafZKwR7Mgp2B5iwIaQJEkolDrbLyNSXPLeKuU/6KlMVI
	pavw==
MIME-Version: 1.0
X-Received: by 10.43.1.134 with SMTP id nq6mr8528138icb.55.1374210030986; Thu,
	18 Jul 2013 22:00:30 -0700 (PDT)
Received: by 10.42.155.72 with HTTP; Thu, 18 Jul 2013 22:00:30 -0700 (PDT)
In-Reply-To: <51E81366.10804@volny.cz>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E45E19.6080401@volny.cz>
	<51E59E32.4080608@volny.cz> <51E59EFE.6080301@volny.cz>
	<51E81366.10804@volny.cz>
Date: Thu, 18 Jul 2013 23:00:30 -0600
Message-ID: <CALUrRGcBdVTyi6Ppo2sOsE8kCAVCNiHNABqrS5SewBqr6uTBBg@mail.gmail.com>
Subject: Re: [PATCH] Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image
	generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22f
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
X-List-Received-Date: Fri, 19 Jul 2013 05:00:34 -0000

On 7/18/13, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote:
> ...
> Attached patch seems to solve problem described below (non-working USB
> keyboard attached to the same port where was USB disk previously).
>
> Please try it - maybe it solves also reported keyboard problem on
> fuloong/loongson.
> ...

I applied the patch, on the version of the repo I had (5071), with no
luck.  Still no keyboard...  BTW this is the one I got with bzr after
Vladimir said the fix was available, so it should be good...

Latest version of the repo (5074) doesn't compile...

Thanks,

--=20
Javier.

