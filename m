Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MN7eg-0002Bh-9o
	for mharc-grub-devel@gnu.org; Sat, 04 Jul 2009 11:59:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MN7ef-0002BR-9t
	for grub-devel@gnu.org; Sat, 04 Jul 2009 11:59:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MN7eZ-0002BF-QQ
	for grub-devel@gnu.org; Sat, 04 Jul 2009 11:59:56 -0400
Received: from [199.232.76.173] (port=48425 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MN7eZ-0002BC-Lt
	for grub-devel@gnu.org; Sat, 04 Jul 2009 11:59:51 -0400
Received: from wa-out-1112.google.com ([209.85.146.180]:22705)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MN7eZ-0006lq-6x
	for grub-devel@gnu.org; Sat, 04 Jul 2009 11:59:51 -0400
Received: by wa-out-1112.google.com with SMTP id n7so409418wag.26
	for <grub-devel@gnu.org>; Sat, 04 Jul 2009 08:59:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=LAau3ZR70wp9Oo/BSFE9pm/V9levequ/IOiZXzacYCg=;
	b=mJkq77MTocEiPg7caSzMfyyDt1naYcLOXWXe6F38TCuAcUjyNxvkKlrm/AiJI7/HaQ
	vqbIR5WnXieqPKPIkJVNMMQcnNpjJMNnlh84BPf2bI4fAr50EWowLripxElYlSQDjcSa
	cd0mtPGVfqCd9FP4DA95Aa6uvXJSfyA0I1J60=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ACQA5PC33+3kU2MLUJW7pwvAi7hLqy6ytSHjL2pV19hprbh+euiFq49Q3dv0gkEDQ7
	jcCEEx0LRvj6KKBQ0Cpq2fhwR2Hj0oxdOBtcI6125CNJ21/xYiX07TGup9zDuBsg4vij
	oCWqW4tQgHFjlwrg79GPu1YJLg5WUbgENwwRQ=
MIME-Version: 1.0
Received: by 10.115.16.14 with SMTP id t14mr4108087wai.14.1246723190165; Sat, 
	04 Jul 2009 08:59:50 -0700 (PDT)
In-Reply-To: <ca0f59980907040746n14bc3aeerd3fe538223f31ab7@mail.gmail.com>
References: <ca0f59980907031848w249e1f4o3c790c13648c3216@mail.gmail.com>
	<1246681603.2544.15.camel@mj>
	<ca0f59980907040004i2f31b201g4d932672c87a8f34@mail.gmail.com>
	<20090704102717.npiut2ishkw4skcw-cebfxv@webmail.spamcop.net>
	<ca0f59980907040746n14bc3aeerd3fe538223f31ab7@mail.gmail.com>
Date: Sat, 4 Jul 2009 23:59:50 +0800
Message-ID: <ca0f59980907040859v5195f6b3w30570aa2812e43ba@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: idea: library support for grub2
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
X-List-Received-Date: Sat, 04 Jul 2009 15:59:57 -0000

>>> And with library,
>>> symlist.c is not needed as well, which saves another 3k.
>>
>> Perhaps I misunderstand something in your proposal. =A0I don't see how
>> introducing a library would eliminate symlist.c.
>>
>> We'll need a list of symbols for modules to use, whether those symbols a=
re
>> in the kernel or in the library. =A0In fact, we'll need two lists instea=
d of
>> one - one for the kernel and one for the library.
>>
>> We could use hashes instead of symbol names to make the symlist shorter =
(but
>> hashes won't compress as well, so it's not a sure win). =A0We can enumer=
ate
>> the symbols - that would compress better. =A0Or we can resolve all kerne=
l
>> symbols in the modules and eliminate the symlist. =A0But it's a complete=
ly
>> separate issue.
>
> The reason for symlist is to export function from kernel, but we can
> move the kernel to a module as well, therefore eliminating symlist
> altogether. With library, we can walk the module list (including
> kernel), and linked the unresolved function when generating core.img.

Hi,

Actually, perhaps the most space saving method is not to use module in
kernel. We could link kernel.img, modules and unresolved function into
a single image, this image only export one symbol, the firmware
structure, which is used to invoke platform specific function, such as
firmware.get_mmap, etc.

For external module, the function is loaded from library, although
this means there are two version of the function in memory, one static
linked in kernel, one dynamic loaded, but memory is generally not an
issue, it's the size of core.img that matters, and we don't want to
expand it  by adding the exported symbol table there.

There is also another usage for this method, now we can use two
different version of function with the same name. For example, we
could have two grub_printf, a simple version used in kernel, and a
full version in the library.

--=20
Bean


