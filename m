Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdraU-00064j-Pe
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:16:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdraT-00064Q-0I
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:16:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdraS-00064E-Hq
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:16:48 -0400
Received: from [199.232.76.173] (port=57300 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdraS-00064B-9e
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:16:48 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:33998 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1MdraR-00073m-7p
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:16:47 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id A52637E41C;
	Wed, 19 Aug 2009 22:16:45 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=date:from
	:to:subject:message-id:references:mime-version:content-type
	:in-reply-to; s=alpha; bh=IaTHAyXd8tC8d2NI1FVRVYhTJ+8=; b=MBqVU/
	hnJAH7TRaApBJfAtuOg4koz991FvtApWBagU3rJM5PD89+kLIr4/kT1Yi6hvA23i
	d1RSbZAR0k1+2cL416o/aW52XNqahTuBBhj8a9UnlP31cazu0zb+zIyROOxhrIYH
	wKjd8QjVqHO9T05vQE+HmBCNe9ogjix3u6hJ8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=date:from
	:to:subject:message-id:references:mime-version:content-type
	:in-reply-to; q=dns; s=alpha; b=T5jv0bircmrxoo4rxLVhuDsx6jcgQkQL
	Syry7Gsxgdr1qt4Xax8ZTauyRtcmx8V4sv6/5t7RUvF14t65Bciyonew7pKVfI90
	DpF5p/8nBuXI4+wZYQrxTPI5JeAB9n+dkwTL4UcYX2WDu1+9fJDot/eWiJz4hf8y
	9VsQDIQvgRo=
Received: by mail.mene.za.net (Postfix, from userid 1000)
	id 9AF5A7E6EC; Wed, 19 Aug 2009 22:16:45 +0200 (SAST)
Date: Wed, 19 Aug 2009 22:16:45 +0200
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090819201645.GH3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<d7ead6de0908190451j6ea310eaj5ae0e6641b786921@mail.gmail.com>
	<200908191425.29202.michael@gorven.za.net>
	<20090819144232.GD4210@thorin>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="ulDeV4rPMk/y39in"
Content-Disposition: inline
In-Reply-To: <20090819144232.GD4210@thorin>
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
X-List-Received-Date: Wed, 19 Aug 2009 20:16:49 -0000


--ulDeV4rPMk/y39in
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Aug 19, 2009 at 04:42:32PM +0200, Robert Millan wrote:
>On Wed, Aug 19, 2009 at 02:25:21PM +0200, Michael Gorven wrote:
>> On Wednesday 19 August 2009 13:51:34 Vladimir 'phcoder' Serbinenko wrote:
>> > 1) Making use of TPM you become dependent on good will of TPM
>> > manufacturer. You can never know if or when the TPM manufacturer or
>> > someone connected with them will ask you to use remote attestation to
>> > prove them that you use only the software they signed and that they
>> > effectively control your computer.
>>=20
>> How are you dependent? If they ask you to use remote attestation then ju=
st say=20
>> no
>
>The trick is, you can't skip a remote attestation test.  Either you prove
>you're clean or you're not.  So if you "just say no", what does it mean?
>
>It could mean you can't access your bank account unless you use their
>designated non-free browser.
>
>It could mean you can't read a book unless you use their designated non-fr=
ee
>reader (with DRM restrictions, etc).

So use a different bank and a different publisher.

>Since we're going to say no anyway, there's no reason to do it later.  The
>longer we wait the stronger they'll be, and the more difficult for us to
>reject their unreasonable demands.

Because there are valid use cases that aren't about restricting the=20
owner's freedom.

>> > Why do I as user need someone else to check my computer?
>>=20
>> Because you don't always own or completely control the computer.=20
>
>Right, but we're defending the rights of the legitimate owner of that devi=
ce,
>which doesn't have to be the same as the end user (e.g. kiosk).

I don't see how you're defending the owner's rights. If the owner wants=20
to lock down the device then they should be able to.

--=20
http://michael.gorven.za.net/
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--ulDeV4rPMk/y39in
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAEBAgAGBQJKjF2tAAoJEIOxIz1l+OmhV9gP/25VsXGlO/oxp0ZmLJeUlJ11
gtSpyQ3/ovq61tiB4u0/Uez2z36eTZQzan51Whvd0gx8wMM6JCfgKb/eA+FdKVc/
5Dg5Q9ulH1jHkWgRCaE+f3qwMJH4evnkg+ghaKVjfkiv618RU4Zl5PSHKuvSC666
iXERdtE9Ja5U3IvAkTx8i5yHEDLLkfHrZtTuEidTdEv6fQ2499t/l4qfMu8j1kw1
UTWOrLbXixt4BON1bBBz0ybjJKYBGnYvviHyUI5lRUQfEZVqq+ZcXECnzCGZ9o7W
GCqXpUEcRC7l9i8PlraUQpvBurFyX4ux6sTZdCPomVb7Lqx+W3AetvSEZZkk7DOh
ChOOq+f2hHLaEMU5rjcHXRlm3dXt+llkhmAfpAlJsdHw3BSG375RAcbbdpXtmOI8
MtTlvF0svMrlPknaSCguMYrAqJ4bVzAQL3REar0orW+DTBaBB1Z3jQVecFJ+fu2B
ZVkzsr7+e1xRMkiUyZbIfJZLWiseWO7uoC89n+jBfx/axqayG3OUA6nBF5BjrbP+
+QL+AOGZDqAAkjg/IQ9kcVDeUpPpelOw6n40700Cx8Ty6duVAyphIqqOuEAxQGg2
bl7X/BL436z3aLCogHHjewM7H1+OCfwgMk+mRkXp2Bv7Qcmn91f7Rd0myH0ebWeu
SmFWMBcG5yt42o8vksDt
=Dd0C
-----END PGP SIGNATURE-----

--ulDeV4rPMk/y39in--


