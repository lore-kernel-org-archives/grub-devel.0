Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOZIs-00033M-Vr
	for mharc-grub-devel@gnu.org; Sat, 06 Apr 2013 16:01:34 -0400
Received: from eggs.gnu.org ([208.118.235.92]:57634)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZIo-00032R-Km
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:01:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZIl-0007Ci-7G
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:01:30 -0400
Received: from mail-da0-x230.google.com ([2607:f8b0:400e:c00::230]:34555)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZIl-0007CU-10
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:01:27 -0400
Received: by mail-da0-f48.google.com with SMTP id p8so2015577dan.7
	for <grub-devel@gnu.org>; Sat, 06 Apr 2013 13:01:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:content-type:mime-version:subject:from:in-reply-to:date
	:content-transfer-encoding:message-id:references:to:x-mailer;
	bh=C4jHA5dwuRoPFgxRk/zKn2Gx36ppgacSb68DJYpi+Yo=;
	b=F6gx/sSUDck9gwyz9kBEBQai3uo6tw73fwJuIQYxXkWBxq34aNDIlYYnCgLXTu16F+
	Mo/jeONpqBHCjZDMXn9ktAgwXNEKYsHoyemGXNZiL7RwouCqJIjnCgD6swmP1nbUNYMk
	vrKKcMOX5ZkKqAPZMjiPDdm7NGO+L64YeMI1aWggEUAPuj59FJ7AEUirEC3roT5OScb1
	CgaXRraiAC6FpFX/gMcD+TLFxx1RuJ9BeJOh8iJxyyc5KjtNkaxKVvVJz4L2sB1AN21K
	bLAB1Qj/N8UAp+cr7KuAakgDDxF2anqd2sEq1pq6bb+vP76XudJ84sgkzzF/SgdUzfKn
	59oQ==
X-Received: by 10.66.72.105 with SMTP id c9mr22217949pav.177.1365278482428;
	Sat, 06 Apr 2013 13:01:22 -0700 (PDT)
Received: from funtasia.pk5001z (174-21-151-40.tukw.qwest.net. [174.21.151.40])
	by mx.google.com with ESMTPS id lb8sm22259997pab.13.2013.04.06.13.01.19
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 06 Apr 2013 13:01:19 -0700 (PDT)
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.3 \(1503\))
Subject: Re: [PATCH] docs/grub-dev.texi: Fix out of place @itemize and fix
	makeinfo warnings
From: Bryan Hundven <bryanhundven@gmail.com>
In-Reply-To: <B9655C5E-7326-4CE2-A82F-CA1CD41D435A@gmail.com>
Date: Sat, 6 Apr 2013 13:01:16 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <451B682C-4FD7-4204-99A4-4AF15B9F55EC@gmail.com>
References: <95B3256D-334D-45E6-AE41-5A1BD5FDBB02@gmail.com>
	<51607C38.7010101@gmail.com>
	<B9655C5E-7326-4CE2-A82F-CA1CD41D435A@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1503)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c00::230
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
X-List-Received-Date: Sat, 06 Apr 2013 20:01:34 -0000


On Apr 6, 2013, at 12:58 PM, Bryan Hundven <bryanhundven@gmail.com> =
wrote:

> On Apr 6, 2013, at 12:49 PM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko <phcoder@gmail.com> wrote:
>=20
>> On 04.04.2013 22:19, Bryan Hundven wrote:
>>=20
>>> In @node Bitmap_API, @itemize is not in the @subsection, and causes =
makeinfo to return 1.
>>=20
>> I wasn't able to reproduce this. At all.
>=20
> I got this issue with texinfo-5.1. If I move this @itemize after the =
@subsection, the build for grub completes for me.
> Maybe previous version of makeinfo are less lenient on the placement =
of @itemize?

More lenient, rather.

>=20
>>> Fix this and move sections in the texi to match the menu order to =
get rid of the warnings.
>>>=20
>>=20
>> It's better to change menu to match, than the other way round.
>=20
> Ok.
>=20
>>> I'm new to bzr and contributing to grub. This unified patch applies =
against trunk/grub.
>>>=20
>>> I've looked around and found a contribution workflow from 2010 in =
the ML archives, and followed those directions. If there is a better =
way, please advise.
>>>=20
>>> Thanks,
>>>=20
>>> -Bryan
>>>=20
>>>=20
>>>=20
>>>=20
>>>=20
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>=20
>>=20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20


