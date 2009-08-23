Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfAyr-00066z-LG
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 07:11:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfAyp-00063u-KW
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:11:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfAyk-0005wY-Ij
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:11:22 -0400
Received: from [199.232.76.173] (port=51082 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfAyk-0005wK-Bw
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:11:18 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:42635)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfAyj-0007rz-Tf
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:11:18 -0400
Received: by ewy7 with SMTP id 7so1705119ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 04:11:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fZPQOuoCPoIQfMyCvXFhh3WAE0dPQSwpwoS30JKSAKs=;
	b=vGo6HiEfmjBtrVBIDkX52JszZ/uUEqNbj6SIWonNbHaResx4mT2qFa99gY+KaGNlA/
	kycoTUMRzjUoO6UB5qdCc8hEXX8t3nSGnNi2jIaU1SdBp4XAiQtt4SzKc+i8mT/RbrhZ
	LFmMURtaUhRKJdl3bWSYhrSUNnlZaMWxDTvSw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=w3D6GaCnRLNVP+tk9piLDOAw8Y+fCD+i3TY8Zn5J7yC6vEkEm4IqBeCLecMCSHW5Sh
	tg1jJArCaJk5dg48EO9uNQP2Xv6Abfl/dhw7ySBJwitvgsG+Wi7MaGstRn8QwYDFK++i
	c3qMUwh9PFGtaCbAQhENsa4sXmwT1KVtLhNS0=
MIME-Version: 1.0
Received: by 10.210.17.14 with SMTP id 14mr3513820ebq.11.1251025877164; Sun, 
	23 Aug 2009 04:11:17 -0700 (PDT)
In-Reply-To: <20090823105732.GJ4130@thorin>
References: <d7ead6de0908220733td135723jdfc2e42202687ae6@mail.gmail.com>
	<20090823105732.GJ4130@thorin>
Date: Sun, 23 Aug 2009 13:11:17 +0200
Message-ID: <d7ead6de0908230411h4ce7e1a2oa0110ff79896e800@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Replace ad-hoc format in efiemu (for variables) and XNU
	(for device tree) by environment variables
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
X-List-Received-Date: Sun, 23 Aug 2009 11:11:24 -0000

On Sun, Aug 23, 2009 at 12:57 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sat, Aug 22, 2009 at 04:33:13PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> [...]
>> +
>> +pkglib_MODULES +=3D utf.mod
>> +utf_mod_SOURCES =3D lib/utf.c
>> +utf_mod_CFLAGS =3D $(COMMON_CFLAGS)
>> +utf_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
>> [...]
>> +#include <grub/utf.h>
>> +
>> +grub_ssize_t
>> +grub_utf8_to_utf16 (grub_uint16_t *dest, grub_size_t destsize,
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 const grub_uint8_t *src, grub_size_t s=
rcsize,
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 const grub_uint8_t **srcend)
>> +{
>
> This was moved from another file, right? =A0Please could you send it as a
> separate patch?
Nope, it's a new function. But I'm ok with splitting patches.
>
> Also, please remember to include a ChangeLog entry.
>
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


