Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh5HW-0001NH-Bu
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 13:30:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh5HU-0001MD-H0
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:30:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh5HQ-0001Kx-TL
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:30:32 -0400
Received: from [199.232.76.173] (port=57155 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh5HQ-0001Kr-Mp
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:30:28 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:54415)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh5HQ-00028L-Ao
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:30:28 -0400
Received: by fxm26 with SMTP id 26so2066846fxm.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 10:30:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=BEWDqpdg76RNTf/l2HccbW+1bohZYmFEUSufiYtrOOM=;
	b=T67Ha74Bsyo0qrwy/Hhd8W1scRk3vuJbpdMb9nXLz4Yo6h1396AhMuyIF+6NqoJeqV
	tjWQ+Ti7C0sGSSceE6O6SsNfkOhi0Of+EShEJxwOz+4qiz7nkKmnO0tGfQYsZ7nk94is
	aYWDCrUW+8uem2ejCW1UHpdOnbotP1SHvxrLQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Bu7CjqDxUOWtRWZoGGdgRFBxTZhDKo7PCb2/Xk6jCc3TbIyjW3Fup9mRuRFpzXLKf8
	vPS96HGeKhc8feXqwzNLFO76uzqNhn+se+zXENWrsEnOlVuyAhAhWWuhGIdLpY89VZaL
	/QOaDvWgEEQDKGoD2UOJPC2QOoze3ZWiISU98=
MIME-Version: 1.0
Received: by 10.204.48.131 with SMTP id r3mr1109219bkf.195.1251480627419; Fri, 
	28 Aug 2009 10:30:27 -0700 (PDT)
In-Reply-To: <d7ead6de0908230840k7f0b21s541dcb67d81a5143@mail.gmail.com>
References: <1248454704.3510.67.camel@fz.local>
	<1248463471.3510.77.camel@fz.local> <20090725163636.GL12326@thorin>
	<d7ead6de0907250956j10e12acbl90c868c443bd6496@mail.gmail.com>
	<1248559576.11389.33.camel@mj>
	<d7ead6de0907251535v34e50f39w60149f89e3d1776b@mail.gmail.com>
	<d7ead6de0907251558ib6cce10x15111b9baac25a95@mail.gmail.com>
	<20090728175514.GE32726@thorin>
	<d7ead6de0908230840k7f0b21s541dcb67d81a5143@mail.gmail.com>
Date: Fri, 28 Aug 2009 19:30:26 +0200
Message-ID: <d7ead6de0908281030v2b41fe2aj4dbd5db8d97cbac4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix an infinite loop with a corrupted pc partition table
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
X-List-Received-Date: Fri, 28 Aug 2009 17:30:32 -0000

Ping?

On Sun, Aug 23, 2009 at 5:40 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Tue, Jul 28, 2009 at 7:55 PM, Robert Millan<rmh@aybabtu.com> wrote:
>> On Sun, Jul 26, 2009 at 12:58:59AM +0200, Vladimir 'phcoder' Serbinenko =
wrote:
>>> + =A0 =A0 =A0/* This is our loop-detection algorithm. It works the foll=
owing way:
>>> + =A0 =A0 =A0It saves last position which was a power of two. Then it c=
ompares the
>>> + =A0 =A0 =A0saved value with a current one. This way it's guaranteed t=
hat the loop
>>> + =A0 =A0 =A0will be broken by at most third walk.
>>> + =A0 =A0 =A0 */
>>> + =A0 =A0 =A0if (lastaddr =3D=3D p.offset)
>>> + =A0 =A0 return grub_error (GRUB_ERR_BAD_PART_TABLE, "loop detected");
>>> +
>>> + =A0 =A0 =A0labeln++;
>>> + =A0 =A0 =A0if (labeln =3D=3D (lastlabeln << 1))
>>> + =A0 =A0 {
>>> + =A0 =A0 =A0 lastaddr =3D p.offset;
>>> + =A0 =A0 =A0 lastlabeln <<=3D 1;
>>> + =A0 =A0 }
>>
>> I would prefer something simpler, but if that's not possible, this is be=
tter
>> than hardcoding a number IMO.
>>
>> Unless Pavel has any objection, I think it's ok.
> Any problems with this one?
>>
>> --
>> Robert Millan
>>
>> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when=
 (and
>> =A0how) you may access your data; but nobody's threatening your freedom:=
 we
>> =A0still allow you to remove your data and not access it at all."
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


