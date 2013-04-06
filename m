Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOZGh-00026m-MP
	for mharc-grub-devel@gnu.org; Sat, 06 Apr 2013 15:59:19 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56697)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZGX-0001vk-DN
	for grub-devel@gnu.org; Sat, 06 Apr 2013 15:59:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZGO-00062c-Ks
	for grub-devel@gnu.org; Sat, 06 Apr 2013 15:59:09 -0400
Received: from mail-pa0-f44.google.com ([209.85.220.44]:59275)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZGO-00061x-Em
	for grub-devel@gnu.org; Sat, 06 Apr 2013 15:59:00 -0400
Received: by mail-pa0-f44.google.com with SMTP id bi5so2583808pad.3
	for <grub-devel@gnu.org>; Sat, 06 Apr 2013 12:58:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:content-type:mime-version:subject:from:in-reply-to:date
	:content-transfer-encoding:message-id:references:to:x-mailer;
	bh=U2xHj1h+4usedzVLs02wXi/Ni9LuUYZAMKfdVetKSK0=;
	b=cyuRTR1zTZaoOi53kaqo+T+1u1ErAqaC5deddEYQ5l1IOq89ydEGy4MIRX79QP3n6W
	lL7zEkGhKg1AYxtUrr0R59WeuQCZiHDoxTFm1NIbO/dPAsWbu+dbrzw7YBWuOnoQ0KcA
	skfyZ8LV7Onc+KU9MG0eBWnuIdt7J9P+YWw9VdmrN/1yfqdyH2zPMkrMHhmuG7OHS17z
	+J2ms9kq/i51D8M5qYqEwGnJKJz+yvTaTCmSboVy55O+Cc1hC4bqLkCuMdeKe6x+rYOF
	GlZVO5IX6Roi9ZhKQ6uUQ2g26mbNw6pFck+7Cq9Ar0CPYqKTk2QDIBGN/J1JXjPGIsAR
	Kt/w==
X-Received: by 10.66.146.232 with SMTP id tf8mr22867645pab.32.1365278338051;
	Sat, 06 Apr 2013 12:58:58 -0700 (PDT)
Received: from funtasia.pk5001z (174-21-151-40.tukw.qwest.net. [174.21.151.40])
	by mx.google.com with ESMTPS id m9sm13140608paa.17.2013.04.06.12.58.52
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 06 Apr 2013 12:58:54 -0700 (PDT)
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.3 \(1503\))
Subject: Re: [PATCH] docs/grub-dev.texi: Fix out of place @itemize and fix
	makeinfo warnings
From: Bryan Hundven <bryanhundven@gmail.com>
In-Reply-To: <51607C38.7010101@gmail.com>
Date: Sat, 6 Apr 2013 12:58:51 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <B9655C5E-7326-4CE2-A82F-CA1CD41D435A@gmail.com>
References: <95B3256D-334D-45E6-AE41-5A1BD5FDBB02@gmail.com>
	<51607C38.7010101@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1503)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.220.44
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
X-List-Received-Date: Sat, 06 Apr 2013 19:59:18 -0000

On Apr 6, 2013, at 12:49 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 04.04.2013 22:19, Bryan Hundven wrote:
>=20
>> In @node Bitmap_API, @itemize is not in the @subsection, and causes =
makeinfo to return 1.
>=20
> I wasn't able to reproduce this. At all.

I got this issue with texinfo-5.1. If I move this @itemize after the =
@subsection, the build for grub completes for me.
Maybe previous version of makeinfo are less lenient on the placement of =
@itemize?

>> Fix this and move sections in the texi to match the menu order to get =
rid of the warnings.
>>=20
>=20
> It's better to change menu to match, than the other way round.

Ok.

>> I'm new to bzr and contributing to grub. This unified patch applies =
against trunk/grub.
>>=20
>> I've looked around and found a contribution workflow from 2010 in the =
ML archives, and followed those directions. If there is a better way, =
please advise.
>>=20
>> Thanks,
>>=20
>> -Bryan
>>=20
>>=20
>>=20
>>=20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


