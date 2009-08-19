Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdrDf-0007kI-6u
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 15:53:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdrDd-0007iW-N7
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:53:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdrDd-0007iK-8F
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:53:13 -0400
Received: from [199.232.76.173] (port=41617 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdrDd-0007i4-6M
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:53:13 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:33150 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1MdrDc-0002kT-DU
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:53:12 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id E80A87E270;
	Wed, 19 Aug 2009 21:53:10 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=date:from
	:to:subject:message-id:references:mime-version:content-type
	:in-reply-to; s=alpha; bh=oOsCPB5lQIOkDf8YakAIBljrgZg=; b=cM88Je
	gW+WSEw/M5e3xI4fQT0so/Lj78ppxzQ0YOjz4v9tcEZcF1D8OhcNKXlJT1v3tQnG
	Zflge11b9xNre8nskp6Lmr+FL66O1mwmx44GEgVncgr++2HSU9r2Mflx6Jr4afbf
	PUpUMWvMvyd6RrcP3q+S7vo9KVDgHDMORo0JA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=date:from
	:to:subject:message-id:references:mime-version:content-type
	:in-reply-to; q=dns; s=alpha; b=zqcYpnQKLMY4GqNv6PxPXt5EVcqf6c5m
	N5a7c5949+CXk7ajbkg8LfNSQWmMTcMSNOSepyNmGQsTvX/niMURkLg9/t1wNph7
	C/BaBEnsNygMKCRczXhDmTNszwDaFGiEhakbrOZBQBEqGWe1iq5U9OCAUjRqzXc1
	8dxa3l/UN/o=
Received: by mail.mene.za.net (Postfix, from userid 1000)
	id DAD7B7E41C; Wed, 19 Aug 2009 21:53:10 +0200 (SAST)
Date: Wed, 19 Aug 2009 21:53:10 +0200
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090819195310.GE3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908191425.29202.michael@gorven.za.net>
	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>
	<200908191524.42432.michael@gorven.za.net>
	<20090819140139.GA4210@thorin>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="bajzpZikUji1w+G9"
Content-Disposition: inline
In-Reply-To: <20090819140139.GA4210@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 19:53:13 -0000


--bajzpZikUji1w+G9
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Aug 19, 2009 at 04:01:39PM +0200, Robert Millan wrote:
>Can you give a reason not to provide the owner with any of:
>
>  - A printed copy of the private key corresponding to the chip he paid fo=
r.

Not really, although not having any trace of the private key reduces the=20
chance of it being stolen. I find this point kind of moot though because=20
the chip can be reset completely -- you don't need the private key.

>  - A button in the back of the chip that disables "hostile mode" and makes
>    it sign everything that was asked for (so-called "owner override")

Because that would not make it secure from physical access.

Michael

--=20
http://michael.gorven.za.net/
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--bajzpZikUji1w+G9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAEBAgAGBQJKjFgmAAoJEIOxIz1l+OmhDmUP/2Fde+COei5S/R7+LTozLT4t
LsVhjHQZ0Rp570IyOQkb2BxqhAQs5gFKoKZ0I/P5hHcLCFNq2lRsGJw7+CF1I7aL
PJ5H4WZccLnd5Bv5WzCWaDdPec5+dXbqwxV+203wFjuw7N9lfAIRZ3M80ZcW9nPk
rk3vV2C+K1ZENZee2uXVi9DHI2b6TwVZl2vVS6zsqpNaLKTWw9pX77x40ayA1tBn
8ekC4eftvQX7n1VObhl97AzA5O96TTnm1F/3oKMPl2MyzjzOXMDalZvZQiCon+ts
60SQN2kKFIMjvOSvT0pw7RbD80ytJe5HanCL096kUa6LZAHdzDQkwUFixiaqTBAo
pjjOnqbbSFgWayOaO+gC2bVB+FaD7iEDHezXiYVYYAlcT9ZKT1MEWWy7+aUg1RyN
mq5fW4Y0TEPu9a2F19fR6ANAxVMLK6rizUCZ0mSCSuD/L9xujPWq5FT4eZtRCl2L
75ffHhsDlvgRbVkse5Hbguy2JxZD+Gl4bY7tWrMZ9g4QA05/ZT8wyqhsBm5+5X59
/vk7ATdKlVJQg5XKHRleV72jBsdUK8PQY4v2kvMg3DKUjD3UTrwl7dW70xa2E2Ps
A2BAJUuNpyjKCM5rCpbq8nspX/JdrwsowG+M1/doBdPGeMo0V3LtiuKjIcPctG5X
fF8Talj9V5aU75ieFwR/
=A28E
-----END PGP SIGNATURE-----

--bajzpZikUji1w+G9--


