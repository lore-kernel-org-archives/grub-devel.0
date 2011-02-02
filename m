Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pm5GZ-0004pR-RG
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2011 09:07:03 -0500
Received: from [140.186.70.92] (port=43041 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PkfcF-0004MR-4R
	for grub-devel@gnu.org; Wed, 02 Feb 2011 11:31:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1PkfcE-0007f6-2a
	for grub-devel@gnu.org; Wed, 02 Feb 2011 11:31:34 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:49923)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1PkfcD-0007eq-G9
	for grub-devel@gnu.org; Wed, 02 Feb 2011 11:31:34 -0500
Received: by bwz16 with SMTP id 16so740663bwz.0
	for <grub-devel@gnu.org>; Wed, 02 Feb 2011 08:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:subject:from:to:in-reply-to:references
	:content-type:date:message-id:mime-version:x-mailer;
	bh=cCY078HEwdLqURGMbxkRY3ujVPSfTxDmff4rUIwDKLE=;
	b=Tky4ub00BWEhtryv4pmdLajP1MqbQdJu/NGlPdEXJ+RRlPd0WgrmBF5H/eTQbkbISZ
	urM+d/gqh92yDTEkKs3QNGVJRSSIUQbDHJrbWNY6rGaVrT5x12gWeGhSRGFcFzBgV+P2
	0uGcEIr6jxl5ekcRp9CiBtAZxY7AackuOsHr4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=jDWEq4P+p1l/rbkXqTssHoxfgfLySYcDst/dnchnmq/t4xDMEWtYZByknl+Id+XrT2
	vRI4DlFZGgkH+WLP9965zUdqDRgVUxvKUrpilTGdGuGnmuDijI1J6bnQGx8GLKRa+SGy
	u/Ins7M0xy7bMVycc9fm6LnJnBSWrC+MEcfYM=
Received: by 10.204.51.11 with SMTP id b11mr1812215bkg.129.1296664291688;
	Wed, 02 Feb 2011 08:31:31 -0800 (PST)
Received: from [192.168.2.2] (p5499D99C.dip.t-dialin.net [84.153.217.156])
	by mx.google.com with ESMTPS id f20sm11778160bkf.4.2011.02.02.08.31.28
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 02 Feb 2011 08:31:29 -0800 (PST)
From: Alexander Kurtz <kurtz.alex@googlemail.com>
To: grub-devel@gnu.org
In-Reply-To: <1296037226.2310.2.camel@alexander>
References: <1296037226.2310.2.camel@alexander>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-Ok3WRUYSUU67ZkK0RmHB"
Date: Wed, 02 Feb 2011 17:31:27 +0100
Message-ID: <1296664287.13252.1.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
X-Mailman-Approved-At: Sun, 06 Feb 2011 09:07:02 -0500
Subject: Re: GRUB doesn't allow background images with upper case file
 extensions
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Feb 2011 16:31:39 -0000


--=-Ok3WRUYSUU67ZkK0RmHB
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Am Mittwoch, den 26.01.2011, 11:20 +0100 schrieb Alexander Kurtz:
> I can confirm that the attached patch fixes the problem for me. If you
> have no objections, please include it in the next version.

Ping?

--=-Ok3WRUYSUU67ZkK0RmHB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iQIcBAABAgAGBQJNSYbfAAoJECmUnEL6df6RLxcQAIKzzpyRKuLJIG601AWwJUqn
kucVsF7MiIX6b/dedFjQnmgu9rU+JUcJY97OU/yz3sYwhfyZ/3ch1obMKK6mdDaK
LWFsGtrjcaGeMcBuWeuFoFb48lVpLrMp0A1DdQy17Lr6KrxpYH4hqYQFVzoOlvOh
HbDZyEKTf2yJLwek/EGbdxq4E7yi6g3WAQe6e0UVG9fPq6DuzwyE/6TILfnJINB3
IAKXIzlSpBI4PvPD4xZ0BkjkdutZIRvMth6BXj6bvQl5Mr5KTE/az3QtdlyMt3tY
bDZlJHacJ21SsOHXzzyp8zwWSwUq8FV4RuZVSqWkzi4LqwQYk5U/6rkKAdgo/vcj
+TwC8TUrJahGBpTXJAvb8E8Juxl87eySOg02p8lXjGtjtzY0OtEXDmpUxFe3S+8v
1xpzigT9e8ICl6kDJ5cdjb+GeAEdEzVy036hDpUgOAd9WrEIjMUm17FFWvPP+o7o
9OFMIMdxvyW+tC6OL3pnYWdUbQnmiCO7Htxlrb5EIZEm5VzYPrlN7bHHhn20V69V
3R53FIUiEN3zSafda7ZM1uCiDhQuSyqsyiXP4SZrisF4aYmLROpzbHykOXCvi9kY
i4XwiveOWReAPalIO6wl87+z7akQ+goQ4J9sukWEMMrcmprhz37nIgO6FGMsOf3N
4lQZJzEHBw2aFbmgqL3V
=f746
-----END PGP SIGNATURE-----

--=-Ok3WRUYSUU67ZkK0RmHB--


