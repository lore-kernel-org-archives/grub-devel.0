Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TqsqY-00079K-Na
	for mharc-grub-devel@gnu.org; Thu, 03 Jan 2013 17:01:06 -0500
Received: from eggs.gnu.org ([208.118.235.92]:47293)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TqsqV-00078M-Kc
	for grub-devel@gnu.org; Thu, 03 Jan 2013 17:01:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TqsqU-0002s9-8X
	for grub-devel@gnu.org; Thu, 03 Jan 2013 17:01:03 -0500
Received: from mail-ee0-f46.google.com ([74.125.83.46]:62450)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TqsqU-0002s1-2k
	for grub-devel@gnu.org; Thu, 03 Jan 2013 17:01:02 -0500
Received: by mail-ee0-f46.google.com with SMTP id e53so7902988eek.33
	for <grub-devel@gnu.org>; Thu, 03 Jan 2013 14:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=gDleJsZO16Zrm5OzI8LgdY91AH6/vvc62dPPpWBN/kU=;
	b=DH2Nuddd/L5Acfy48qZFHzqiZpgm+i6AiNKfzbR1LXUL9Lrq4TyiVDWi+iXtNVw4F+
	2ndGC+pjBsB2hgaAtxZnN4gogrPm9rnw3SkMueG9YxeXXcheLW42FaooRlJWEeU8/0F9
	msypOXXJo3n76i7e8iqxreRrHXOdbSG2dmb4lfoMEfq0/Fj3tndQrte9VQDyye3/2F5X
	tgflPjS9npgPlnnfARkTyr60kmFJBAD7u9NjgIJVD9N+S1xhqtXgIWFxnDyDFLyZtDlV
	6bgPtPB1OeBRUFe1vZQwOmNU5bWzY9yp0pQ/TjDrZ6X4gjHjoV0D37iU78FQs1HOISFS
	mxLg==
X-Received: by 10.14.216.70 with SMTP id f46mr137776100eep.12.1357250461236;
	Thu, 03 Jan 2013 14:01:01 -0800 (PST)
Received: from debian.x201.phnet (54-133.79-83.cust.bluewin.ch. [83.79.133.54])
	by mx.google.com with ESMTPS id e2sm106627794eeo.8.2013.01.03.14.00.59
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 03 Jan 2013 14:01:00 -0800 (PST)
Message-ID: <50E5FF99.4040507@gmail.com>
Date: Thu, 03 Jan 2013 23:00:57 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: bootable RAID, number of member disks limitation
References: <23B0E78D-7EF4-46B4-85EA-5986CCD4E157@colorremedies.com>
In-Reply-To: <23B0E78D-7EF4-46B4-85EA-5986CCD4E157@colorremedies.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig13BBEE6F2CE205BCC16859D1"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.46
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
X-List-Received-Date: Thu, 03 Jan 2013 22:01:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig13BBEE6F2CE205BCC16859D1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 03.01.2013 21:28, Chris Murphy wrote:

> I'm finding GRUB2 will boot from md RAID 0, 1, 4, 5, 6, with /boot in t=
he array, up to six member devices. At device 7, GRUB2 fails to boot the =
array, drops to a grub rescue prompt saying the mduuid couldn't be found.=

>=20
> With Btrfs single and RAID 0 profiles, /boot on Btrfs is bootable for u=
p to 4 devices. At the 5th device in a volume, it's no longer bootable by=
 GRUB2, I get a grub rescue prompt. I get variable results with RAID 10 f=
or some reason where often it works with 5 and 6 disks.


>=20
> The question is if this is expected, as-designed, and if it's stable? I=
 feel like some subjective (certainly objective limits are OK) limit for =
number of member devices is acceptable, but needs to be known, so that in=
stallers can inhibit or warn users from creating unbootable arrays. And t=
hen how to communicate this downstream?

GRUB has no limitation on number on devices other than free memory to
hold structures and 2^32 for IDs. If there is any other limit it's a bug
and please file a bug report with the images in question (no need to
install, just use grub-fstest) However BIOS limits the number of disks
that can be accessed. Theoretically there could be up to 128 (or 256 if
you use floppy numbers as well) accessible through BIOS. The convention
is to use only 16 possible IDs for HDD (0x80-0x8f). In practice many
BIOSes are limited to less (8 is usual limit).

>=20
>=20
> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig13BBEE6F2CE205BCC16859D1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlDl/5oACgkQNak7dOguQgnhmgEAmvCucCA9S4VVrYoF1JZq+rTR
rIi01pnPl0rZef/yVUABAITGvUlH3DELfB+bAOC0J5hagcmvtL6Ix6sLTLCPZ8Z1
=RSW4
-----END PGP SIGNATURE-----

--------------enig13BBEE6F2CE205BCC16859D1--

