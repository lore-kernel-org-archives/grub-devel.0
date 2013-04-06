Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOZSo-0006Yq-OF
	for mharc-grub-devel@gnu.org; Sat, 06 Apr 2013 16:11:50 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33820)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOZSj-0006Wi-0q
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:11:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOZSd-0003aO-9t
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:11:44 -0400
Received: from mail-ee0-f48.google.com ([74.125.83.48]:61436)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOZSd-0003aC-3N
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:11:39 -0400
Received: by mail-ee0-f48.google.com with SMTP id b15so1738074eek.7
	for <grub-devel@gnu.org>; Sat, 06 Apr 2013 13:11:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=4tHZbyLGKch+L1lKloBNegDL0v+eHNJ0eRzKIKR4c8A=;
	b=d6HdMPl4WuvUEDfncCqgAygV4xTF9IrOr7SVhHEJmPrbQ+R6QQutDUbCotwEouAEw6
	Ov7ClP4sA33A/aWTVZoW+RX3ViXgh3lvF0mC1qE+9In/x2svQoB3kN1NUflkFVeEWCN9
	Ob5pqQfnm0b+AScEJRknfD6XNm4MdKesr7xNVV6KmZajtQM6d3I+OC0gBVx21NxHGJMJ
	W5c8/XpEefFs7qAL7rWa6txTaNaGzeznMwDo4eKDrXUYtLntMkjDT3WKiBxilGH1xGoF
	ladT7DyUA5Yo5rnz8BC8bVXIqHx+ioAToDSmAlOf4bNtU2FVFI5PvlEOGMfd38+HdM+6
	vUWA==
X-Received: by 10.15.76.132 with SMTP id n4mr12869869eey.16.1365279098424;
	Sat, 06 Apr 2013 13:11:38 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id q5sm22697193eeo.17.2013.04.06.13.11.37
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 06 Apr 2013 13:11:38 -0700 (PDT)
Message-ID: <5160816E.5020405@gmail.com>
Date: Sat, 06 Apr 2013 22:11:26 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] docs/grub-dev.texi: Fix out of place @itemize and fix
	makeinfo warnings
References: <95B3256D-334D-45E6-AE41-5A1BD5FDBB02@gmail.com>
	<51607C38.7010101@gmail.com>
	<B9655C5E-7326-4CE2-A82F-CA1CD41D435A@gmail.com>
In-Reply-To: <B9655C5E-7326-4CE2-A82F-CA1CD41D435A@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7269CB829397234E41213E9B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.48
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
X-List-Received-Date: Sat, 06 Apr 2013 20:11:48 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7269CB829397234E41213E9B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.04.2013 21:58, Bryan Hundven wrote:

> On Apr 6, 2013, at 12:49 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko=
 <phcoder@gmail.com> wrote:
>=20
>> On 04.04.2013 22:19, Bryan Hundven wrote:
>>
>>> In @node Bitmap_API, @itemize is not in the @subsection, and causes m=
akeinfo to return 1.
>>
>> I wasn't able to reproduce this. At all.
>=20
> I got this issue with texinfo-5.1. If I move this @itemize after the @s=
ubsection, the build for grub completes for me.
> Maybe previous version of makeinfo are less lenient on the placement of=
 @itemize?
>=20

Upgrading to 5.1 made this problem appear here as well

>>> Fix this and move sections in the texi to match the menu order to get=
 rid of the warnings.
>>>
>>
>> It's better to change menu to match, than the other way round.
>=20
> Ok.
>=20

Can you preapre the patch for it, so I'll commit it.


--------------enig7269CB829397234E41213E9B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFggW4ACgkQNak7dOguQgmh2QD+Nze0LnrICWcqrPImDvMTDyuY
P8ignQfKBo7LH3/BPjoA/0gqGMT5rgWKIgc+vEibO5VLIyAkbi554SHPBEKh1mXQ
=oI7m
-----END PGP SIGNATURE-----

--------------enig7269CB829397234E41213E9B--

