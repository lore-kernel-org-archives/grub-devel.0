Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOZUL-0007MS-Ko
	for mharc-grub-devel@gnu.org; Sat, 06 Apr 2013 16:13:25 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34093)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZUB-0007AH-8c
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:13:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZU3-00043P-By
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:13:15 -0400
Received: from mail-pa0-f50.google.com ([209.85.220.50]:40681)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZU3-00043A-4C
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:13:07 -0400
Received: by mail-pa0-f50.google.com with SMTP id bg2so2588598pad.37
	for <grub-devel@gnu.org>; Sat, 06 Apr 2013 13:13:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:content-type:mime-version:subject:from:in-reply-to:date
	:content-transfer-encoding:message-id:references:to:x-mailer;
	bh=P+X/c46Et9ysw3zHGaNIHrUj0mIJFQw26TxmxOxdiUY=;
	b=mQ1BEX1j7bKC9Eq9VxmezG+SWUgU2DXsVvfc9TtZGB7oky9Wdr1Gz+EL4B2KDq7MJF
	/BzeyIyGcCgp4rfAFqkB4RfNx1PP95M62QwzBqCTZfVCMtBt9jHT3ec0oKnCh0VnsMyl
	f2qUoZeK94p2V6F5y32peVtu8GZRRQx5yQl/ys9i7LCcP1IJAf38GSROS5quPFciLrxz
	d2DNEPsHGQzotUG1Eoui4Zs7NEJUKov3706Sy9E68lzB9WzJSVALNXM5takPutbTragO
	rCytZtXQLMxjGQjZv31kpcQDhqKFmoRYrCp2hblPVJZ93eADWRGiLZ7kxqPsZdvZjFKv
	FIGg==
X-Received: by 10.66.228.74 with SMTP id sg10mr1296359pac.48.1365279186158;
	Sat, 06 Apr 2013 13:13:06 -0700 (PDT)
Received: from funtasia.pk5001z (174-21-151-40.tukw.qwest.net. [174.21.151.40])
	by mx.google.com with ESMTPS id to7sm22378844pab.0.2013.04.06.13.13.03
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 06 Apr 2013 13:13:04 -0700 (PDT)
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.3 \(1503\))
Subject: Re: [PATCH] docs/grub-dev.texi: Fix out of place @itemize and fix
	makeinfo warnings
From: Bryan Hundven <bryanhundven@gmail.com>
In-Reply-To: <5160816E.5020405@gmail.com>
Date: Sat, 6 Apr 2013 13:13:02 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <EA668640-B16F-4FF3-9315-EB6A61241E41@gmail.com>
References: <95B3256D-334D-45E6-AE41-5A1BD5FDBB02@gmail.com>
	<51607C38.7010101@gmail.com>
	<B9655C5E-7326-4CE2-A82F-CA1CD41D435A@gmail.com>
	<5160816E.5020405@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1503)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.220.50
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
X-List-Received-Date: Sat, 06 Apr 2013 20:13:23 -0000

On Apr 6, 2013, at 1:11 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 06.04.2013 21:58, Bryan Hundven wrote:
>=20
>> On Apr 6, 2013, at 12:49 PM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko <phcoder@gmail.com> wrote:
>>=20
>>> On 04.04.2013 22:19, Bryan Hundven wrote:
>>>=20
>>>> In @node Bitmap_API, @itemize is not in the @subsection, and causes =
makeinfo to return 1.
>>>=20
>>> I wasn't able to reproduce this. At all.
>>=20
>> I got this issue with texinfo-5.1. If I move this @itemize after the =
@subsection, the build for grub completes for me.
>> Maybe previous version of makeinfo are less lenient on the placement =
of @itemize?
>>=20
>=20
> Upgrading to 5.1 made this problem appear here as well
>=20
>>>> Fix this and move sections in the texi to match the menu order to =
get rid of the warnings.
>>>>=20
>>>=20
>>> It's better to change menu to match, than the other way round.
>>=20
>> Ok.
>>=20
>=20
> Can you preapre the patch for it, so I'll commit it.

Will do.

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


