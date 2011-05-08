Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QJ8C6-0003YZ-8B
	for mharc-grub-devel@gnu.org; Sun, 08 May 2011 13:55:02 -0400
Received: from eggs.gnu.org ([140.186.70.92]:41370)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QJ8C3-0003VQ-Mk
	for grub-devel@gnu.org; Sun, 08 May 2011 13:55:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QJ8C2-0000FO-NV
	for grub-devel@gnu.org; Sun, 08 May 2011 13:54:59 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:65202)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QJ8C2-0000FF-J4
	for grub-devel@gnu.org; Sun, 08 May 2011 13:54:58 -0400
Received: by wwb39 with SMTP id 39so4297370wwb.30
	for <grub-devel@gnu.org>; Sun, 08 May 2011 10:54:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:x-enigmail-version:content-type;
	bh=TghBOU5d++YkMDgeMp/FK47npGSbGwf8N8c8mc7aWqs=;
	b=LK8A54qSzd2lMl/5IUeca0Jsvy1TsTdOsNIqaIjbJMg8swD1cbFyJch48wja3XqQU+
	+t8MHfVe1hykZsahtSNxwPAKjQAJxfo5lVL6lJq1eccDQKmtpAjWnVoxfO5JwlchoJC5
	uf7+KES56iWbPYenQFSb+vlIQf3QkYqsgaRc8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=bsN0e+9JbNym3YZ4yaVINJVFfoKGrcG42VPizBd/HTZUCxC7+cUx+hGwo8vG06IIWM
	BsEzZcWzZZnk5NSWCpHqX43AR8V5OxZl58taT8hDOQ8u4nBxOgb+B/raqvxmuy6Xhx+K
	5V/xdC2wGItBAvMwHn6FO+WwW0nSqnnOPS9ws=
Received: by 10.216.191.208 with SMTP id g58mr5840552wen.85.1304877297418;
	Sun, 08 May 2011 10:54:57 -0700 (PDT)
Received: from debian.x201.phnet (250-154.203-62.cust.bluewin.ch
	[62.203.154.250])
	by mx.google.com with ESMTPS id m84sm1810850weq.12.2011.05.08.10.54.54
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 08 May 2011 10:54:55 -0700 (PDT)
Message-ID: <4DC6D8EC.2070006@gmail.com>
Date: Sun, 08 May 2011 19:54:52 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: [RFT] GRUB IA64 support merged in experimental
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5F1C6291F1C0D43FB4B1FA14"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Sun, 08 May 2011 17:55:00 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5F1C6291F1C0D43FB4B1FA14
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. IA64 support is now usable. So I merged it into
experimental. I think mostly everything works but I didn't do exhaustive
testing. Currently only linux loader and chainloader (untested) are
present. Only GOP video support for now (no UGA yet). On the other hand
many other usual GRUB features like dynamic module support are present
and work.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig5F1C6291F1C0D43FB4B1FA14
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3G2OwACgkQNak7dOguQgmb7QD/YJom4EK6ux+gGRxf7xIxOgf3
toz9+k8l809auKrqAZcA/2aHupJeRIaHhflqtkMqNWEn3TUACd9qWYybn/0rQ2R9
=aKR0
-----END PGP SIGNATURE-----

--------------enig5F1C6291F1C0D43FB4B1FA14--

