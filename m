Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg5GN-0007i8-Ht
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 19:17:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg5GL-0007dG-KQ
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:17:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg5GI-0007W6-3F
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:17:13 -0400
Received: from [199.232.76.173] (port=42526 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg5GH-0007Va-P9
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:17:09 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:64597)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mg5GG-0004ih-Qi
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:17:09 -0400
Received: by bwz22 with SMTP id 22so2882169bwz.42
	for <grub-devel@gnu.org>; Tue, 25 Aug 2009 16:17:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=GuX0ZL9CLqFubRGtoWQEISj5wIZ+OMnexVVd3T6XAoI=;
	b=kwHmVJQR8TIxj+8n2b8iS/frvwrKbQHJBy6Ugg+YSb9rRDEQSs7tt+Ijo5iOCG5szr
	aP17AUVcFddjlOm/SCa3+++5ZSXCzalXvOHr5FTbN1ylLj/iPUEfc56qsyod8w5731r5
	TUhRRnUT1wXbuqDwrZEKdP8DSZVwMSF4Gj4Q4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=gwwfYTxPjSnXjSQoBG9Pb7ZQy/3sMTP641cXR0Ceu48DvC34E1xmBIk24tZ9V3GNVE
	Mjd3aYdHbBSuZTEOr4CQssJ+jkOe/bkp3NTxGdQgY1vAYcbITjIieQhAhm0iSwQEbtM1
	ksX+/WtdhInOC8u6mUL38vdXBZvW/rDq4M/48=
MIME-Version: 1.0
Received: by 10.204.7.156 with SMTP id d28mr2965529bkd.140.1251242227670; Tue, 
	25 Aug 2009 16:17:07 -0700 (PDT)
In-Reply-To: <20090825231314.GC24477@thorin>
References: <d7ead6de0908251552o3fb751fcw52ee00845ce688be@mail.gmail.com>
	<20090825231314.GC24477@thorin>
Date: Wed, 26 Aug 2009 01:17:07 +0200
Message-ID: <d7ead6de0908251617m62bb8ca3hb65bdf112efe5452@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] NetBSD mmap support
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
X-List-Received-Date: Tue, 25 Aug 2009 23:17:13 -0000

On Wed, Aug 26, 2009 at 1:13 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Wed, Aug 26, 2009 at 12:52:47AM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> =A02009-08-25 =A0Vladimir Serbinenko =A0<phcoder@gmail.com>
>>
>> + =A0 =A0 NetBSD memory map support.
>> +
>> + =A0 =A0 * include/grub/i386/bsd.h (NETBSD_BTINFO_MEMMAP): New definiti=
on.
>> + =A0 =A0 (grub_netbsd_btinfo_mmap_header): New structure.
>> + =A0 =A0 (grub_netbsd_btinfo_mmap_entry): Likewise.
>> + =A0 =A0 * loader/i386/bsd.c (grub_netbsd_boot): Pass memory map.
>
> Didn't NetBSD move to Multiboot? =A0I thought our NetBSD loader was only =
for
> legacy versions.
>
NetBSD32 supports both multiboot and own protocol. NetBSD64 supports
only own protocol. Our NetBSD loader handles both NetBSD32 and
NetBSD64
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


