Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vl0QY-0001DV-Pq
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 12:58:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32772)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl0QO-0001CC-ON
	for grub-devel@gnu.org; Mon, 25 Nov 2013 12:58:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl0QG-0005Fu-AY
	for grub-devel@gnu.org; Mon, 25 Nov 2013 12:58:20 -0500
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:47250)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl0QG-0005Fm-3w
	for grub-devel@gnu.org; Mon, 25 Nov 2013 12:58:12 -0500
Received: by mail-ea0-f178.google.com with SMTP id d10so2788618eaj.9
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 09:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=C79vJmOUUeZvH4ncWw8J4qgbb1Rt73WKVNacR4SZyrw=;
	b=nh7A+7BR1jeHM/SJlzwnn404svBOVOcWnj3mfood0JRJN3QGU4Q+RzWUMgIEaBYaT/
	nPX9UgLfvI5kFD6d99fpOqDCzuim61Dvea5Mmclxi+kqs/fXpOXymS0HqGScdJL+uMai
	/gn4Z+JlHP8+uq3NHCjBLdZHY5MayvaRojKYB6beBl271wv5gBEhcIWTTMa6NsczNNKF
	JSjOnfkNR6GdoFx8aUeXCpVfkC3hvCiX1fqew4rSvEiHHbvVHK+vlRKsf9pJPc6eQit9
	H8EPpjL2ON0x5GM/+BgOUP8234TmqZiJsbbkTwaW2PrfI9sZUQvg7Q5BBp830tVCztUi
	aYZw==
X-Received: by 10.15.43.140 with SMTP id x12mr37601558eev.4.1385402291182;
	Mon, 25 Nov 2013 09:58:11 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id a45sm1128341eem.6.2013.11.25.09.58.10
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 25 Nov 2013 09:58:10 -0800 (PST)
Message-ID: <52938FB1.3000108@gmail.com>
Date: Mon, 25 Nov 2013 18:58:09 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: 2.02 Release roadmap
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2NKBRCHRDBBOCQKMUJFON"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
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
X-List-Received-Date: Mon, 25 Nov 2013 17:58:29 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2NKBRCHRDBBOCQKMUJFON
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. It's time to start gearing towards 2.02 release
- 2.01 number will be skipped in order to follow odd/even convention for
release/git.
On 17th December will be the feature freeze, after it only bugfixes and
documentation will be committed.
Release will be when we're confifent enough in absence of major bugs.
Features I expect to go in before freeze:
- Leif Lindholm's arm64 port: it's pretty complete from what I saw.
- multiboot2 extension to skip teminating boot services
- mac HFS+ install
- yeeloong 3A support (almost done)
- grub-file
- truecrypt
- Andrey's inline inode patch

In case anyone has unreviewed patches please inform me as soon as
possible (mail could have been lost or I might have forgotten some of the=
m)


------enig2NKBRCHRDBBOCQKMUJFON
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKTj7EACgkQmBXlbbo5nOsQjAEArC8Wi37g69R4CNWi3gwGVtLQ
YiRS1WVr2XEoHp2xu8wBAIRWxfnsPDIz8l572XnHMDlja5CEUgnV9FkgenS1++jT
=oxy3
-----END PGP SIGNATURE-----

------enig2NKBRCHRDBBOCQKMUJFON--

