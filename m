Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh5QA-0003Gp-Qj
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 13:39:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh5Q9-0003Fn-Pw
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:39:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh5Q5-0003AR-S5
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:39:29 -0400
Received: from [199.232.76.173] (port=56550 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh5Q5-0003AE-Mr
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:39:25 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:64127)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh5Q5-0003bF-9l
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:39:25 -0400
Received: by bwz22 with SMTP id 22so2053511bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 10:39:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=kR6B/Yb9zY4bu89nBXlQdGccW3epxCISNHpc3scxBng=;
	b=JLOAVp/AMHki3/DYCo+7RbN/+oe2SRwdQvs1pFaY9S0G/GOkEKsblZw+sXHmRhyCMJ
	5yQenlzm8yUFyb3OqUWUh5FQaKUvt6/zXz94ae5ed4jpdyUx5g3tGuyT4j3uYEgOlcLP
	v39cA776slr84rMup0iPEabO/R+J7yPxCBgOM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=tO71lvwp0KWph8StZoMQbiCa4JlqPjVRf7Tjp146Bb1HUYVYhKUrI36StueEjOWexQ
	FyrueuOS7080IcSyRJR42/R2tpPPIxSXfJabIasDja9E1phhNy3OKTEcyUUM4FR4ng4w
	eXXDg8ZbN5En6ZcrLwuKEEVZx72Ne8RhSdj9w=
MIME-Version: 1.0
Received: by 10.204.154.76 with SMTP id n12mr1126022bkw.162.1251481164304; 
	Fri, 28 Aug 2009 10:39:24 -0700 (PDT)
In-Reply-To: <20090828162117.GA14976@thorin>
References: <d7ead6de0908241222p3e61a83bg5f4cff7e57f26f25@mail.gmail.com>
	<d7ead6de0908241223g54a60ab9yf32d6319db24db7f@mail.gmail.com>
	<20090826003131.GC25183@thorin>
	<d7ead6de0908271431q55bf5b7bna79d15a37fb481a2@mail.gmail.com>
	<20090828162117.GA14976@thorin>
Date: Fri, 28 Aug 2009 19:39:24 +0200
Message-ID: <d7ead6de0908281039i63bf038r4204b97a456278bb@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] UTF-8 to UTF-16 transformation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 28 Aug 2009 17:39:30 -0000

>> I'm ok with renaming but whether a conversion goes to charset.mod is
>> perhaps to be decided on case-by-case basis-
>> > The conversion functions in kern/misc.c could eventually move there as=
 well,
>> > once UTF-8 support becomes optional in the kernel.
>> utf16_to_utf8 can be moved now out of the kernel but it's used by some
>> fs modules (e.g. fat). Perhaps utf16_to_utf8 should be a separate
>> module? This would decrease the size of biggest cores with the price
>> of its increase in smaller cores.
>
> Uhm perhaps we should use inline functions then. =A0What do you think?
For me it's ok. During my tests with misc.c I checked this one too and
on 3 filesystems using utf16_to_utf I had following results:
core pc+fat+biosdisk: 7 bytes decrease
core pc+hfsplus+biosdisk: 2 bytes increase.
core pc+ntfs+biosdisk: 33 bytes decrease

I haven't checked the size with filesystems not using utf16_to_utf8.
Unfortunately USB uses this function too. I'll look if it's essential
and inlining effects on core.
>
>> >> + =A0 =A0 =A0 if ((c & 0x80) =3D=3D 0x00)
>> >> + =A0 =A0 =A0 =A0 code =3D c;
>> >> + =A0 =A0 =A0 else if ((c & 0xe0) =3D=3D 0xc0)
>> >
>> > These should be macroified.
>> >
>> Actually this are accelerated bitchecks (bit numbers follow specific
>> and easy pattern) and for real readability would have to be written in
>> binary but AFAIK binary notation isn't supported in C code and would
>> result in overly long strings
>
> Ah, right. =A0Then it's not a problem. =A0Maybe with (1 << 7) instead of =
0x80,
> if you prefer.
>
In second version I macroified these values (as
GRUB_UINT8_*_(LEADING|TRAILING)_BIT[S] )
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


