Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vf80b-0000b8-1c
	for mharc-grub-devel@gnu.org; Sat, 09 Nov 2013 07:51:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53197)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vf80U-0000Zb-K6
	for grub-devel@gnu.org; Sat, 09 Nov 2013 07:51:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vf80P-0005zf-AB
	for grub-devel@gnu.org; Sat, 09 Nov 2013 07:51:18 -0500
Received: from mail-ee0-x231.google.com ([2a00:1450:4013:c00::231]:37419)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vf80P-0005zb-2k
	for grub-devel@gnu.org; Sat, 09 Nov 2013 07:51:13 -0500
Received: by mail-ee0-f49.google.com with SMTP id b15so199578eek.22
	for <grub-devel@gnu.org>; Sat, 09 Nov 2013 04:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=WpwhUf/cf5qm+tdg2TcQkJ6g5hSkwO0hg7H1mhB3BdI=;
	b=ooZD0+P3kY+jjvo8CjGXQgIYTQezim2TNGaXBmOV2s3SmL4p6X/zASjxli2MtA79z4
	AeeiG12Lh8YCDm9sXNd2P7VW9SG3oEFwpqEAYU6/m8I/hmJcWmEB1g87a6FI9vU609AK
	Y16MRX35FySXxiHfDwJjsSuDJ5QVH7/acYC/eYdt1WI1HWltT0rX/ZuWDURTFDx6hakv
	7nGhKPZUHJFUNqM7stY5M7ycla/wcE2er4MHbdG0UoAreUwZCb/Y0vJ1hnsHPTBapwr8
	S4W+lRmmfs2BZ7GRrZgfckeqDyJ7r64KBgAk+KwDfjiu5OG8QoEVtjlGRvEhZVJ1mBql
	ffzQ==
X-Received: by 10.14.42.6 with SMTP id i6mr2949905eeb.65.1384001472160;
	Sat, 09 Nov 2013 04:51:12 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	v45sm35699942eef.11.2013.11.09.04.51.11 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 09 Nov 2013 04:51:11 -0800 (PST)
Message-ID: <527E2FBD.6060501@gmail.com>
Date: Sat, 09 Nov 2013 13:51:09 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Install_c merge intention
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2VNXWTRAPKVSLLLFRWQHD"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::231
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
X-List-Received-Date: Sat, 09 Nov 2013 12:51:24 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2VNXWTRAPKVSLLLFRWQHD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. install_c is feature complete and I intent to make it
upstream unless issues are raised until 16 Nov. It's available under
http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/install_c


------enig2VNXWTRAPKVSLLLFRWQHD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ+L70ACgkQmBXlbbo5nOvupgD/TukanRRAv55w3A+jd7b1kLC7
EW8pzVXDGSWqdWlaoNIA/1sLbokbKwisV2BIHLUIVkeGwai9mdU8aybnSfpqoR/I
=Wfez
-----END PGP SIGNATURE-----

------enig2VNXWTRAPKVSLLLFRWQHD--

