Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vkw0i-0006nu-IA
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 08:15:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45611)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vkw0W-0006mb-SA
	for grub-devel@gnu.org; Mon, 25 Nov 2013 08:15:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vkw0O-0002J9-AG
	for grub-devel@gnu.org; Mon, 25 Nov 2013 08:15:20 -0500
Received: from mail-ea0-x230.google.com ([2a00:1450:4013:c01::230]:40826)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vkw0O-0002Iy-0b
	for grub-devel@gnu.org; Mon, 25 Nov 2013 08:15:12 -0500
Received: by mail-ea0-f176.google.com with SMTP id h14so2376139eaj.21
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 05:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=0XtZm1b/iY0FBql1gXmH7rECqTE1OxYs3+H1UovhDnk=;
	b=yWSQVfd+IWjYYHoLcFMBNiYdEYT+nU9GMY3a0JsnB5Z4sW8c0BvTIe3DNJ/j7wFqrf
	LXWJswd/3Mx+V9Lbas8Mgnbbf4TV8iGQK30Rw/iiclfNxsCpKoXi/I6UxX8Rw+dYlng5
	ogsXZ0PUGQPX1Vtipgh27anpIl46uk4j6KKLAr1JAX1b0qX2+hVKkkX0IBsPIwD5cyvl
	/NXK/QTk6gqjbuUQXAwxcMUeeU4meB5lZGllGPzwsf3ajTbHx9x7rUymaCCXX6J+sK0e
	PA7hqfnf9ofLVHBMhpXQCqUtkFI0bBbIiNSbnc5qz6W9FksbmeqvKD6fCf6q/RgLyYiK
	GeOw==
X-Received: by 10.14.1.130 with SMTP id 2mr36417372eed.24.1385385310892;
	Mon, 25 Nov 2013 05:15:10 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 8sm94464622eem.15.2013.11.25.05.15.09
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 25 Nov 2013 05:15:10 -0800 (PST)
Message-ID: <52934D5E.6040507@gmail.com>
Date: Mon, 25 Nov 2013 14:15:10 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: [RFT] HFS(+) installs on macs
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2MIHAHKGGVIRVSQALMUEM"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::230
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
X-List-Received-Date: Mon, 25 Nov 2013 13:15:29 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2MIHAHKGGVIRVSQALMUEM
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, I've added support to grub-install for HFS(+) installs in the
branch phcoder/mac. I tested it on my PowerPC mac (--macppc-dir). Could
someone test it on Intel one? Just use grub-install with --efi-directory
pointing to a mountpoint of an empty HFS(+) partition


------enig2MIHAHKGGVIRVSQALMUEM
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKTTV4ACgkQmBXlbbo5nOsaXAD/WuAx+phlEM7IBEk+xJvn+U9U
WidkzmtWIxKf0slk3QUBAJ8yPPWQT82USM7pYa5hTYlqBxBJJBebnsi8zj/mixCr
=dYvU
-----END PGP SIGNATURE-----

------enig2MIHAHKGGVIRVSQALMUEM--

