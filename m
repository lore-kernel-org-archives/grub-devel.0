Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvZIx-0001h1-Hw
	for mharc-grub-devel@gnu.org; Tue, 24 Dec 2013 16:14:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34018)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VvZIr-0001go-65
	for grub-devel@gnu.org; Tue, 24 Dec 2013 16:14:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VvZIl-00019v-Rj
	for grub-devel@gnu.org; Tue, 24 Dec 2013 16:14:13 -0500
Received: from mail-ea0-x230.google.com ([2a00:1450:4013:c01::230]:36251)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VvZIl-00019c-KH
	for grub-devel@gnu.org; Tue, 24 Dec 2013 16:14:07 -0500
Received: by mail-ea0-f176.google.com with SMTP id h14so3035761eaj.35
	for <grub-devel@gnu.org>; Tue, 24 Dec 2013 13:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=YKPN0/7eXuU6Y+IL0UGU7+8efjcjw9hjlBFrb0si0E8=;
	b=RKk+MCCCcAmdG6U8MYAaeJ3LkHOC43mLyWUL+WBsWoWatjRKCyXlAqgMMD4+RiwwJI
	bBMjEIctD0EtfET3+UuJUnvOVSP85SdxcC5A0MIWSKewgr+5JVGtBLXnUkLoavAyA7by
	eni/ZGhq6NZg3iO8L3zyQhz2Kih7P53UlO/UH0UpyClQ1es6QJ3WvJ4hJkCk1fgFkvAJ
	r8jspNSfeMdCQ2d1R1Ly4B2RY+w4d2XlhehIA56hXesQ9/vBtPEN1pkcnpznHZNFJUL6
	70UbZhQijHGs54uMCBdqwfCetIDNVXepk3J5p04UQlwS1H4PsUBHO2+WMg+yiE/D4nhq
	GOlA==
X-Received: by 10.14.99.129 with SMTP id x1mr17306eef.89.1387919646895;
	Tue, 24 Dec 2013 13:14:06 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id 44sm58266069eek.5.2013.12.24.13.14.05
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 24 Dec 2013 13:14:05 -0800 (PST)
Message-ID: <52B9F91D.6040602@gmail.com>
Date: Tue, 24 Dec 2013 22:14:05 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: grub-2.02~beta2 happened
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="RWHjl5K8lIGJ0uAWvDNm2ak0q6mRApDnj"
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
X-List-Received-Date: Tue, 24 Dec 2013 21:14:18 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--RWHjl5K8lIGJ0uAWvDNm2ak0q6mRApDnj
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I've just uploaded 2.02~beta2.The major points to do before
release:
- Yeeloong 3A support needs some love.
- XEN would probably need config adjustments.
- XNU loader needs fixes.
- NEWS needs contents.
- Documentation.
- Loads and loads of testing and some bugfixes.

The tarball is available at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta2.tar.xz
and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta2.tar.xz.sig

Signed with following fingerprint:
 E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 420

It's also available as a signed tag grub-2.02-beta2 in official git
repository.

If you don't have xz support alternatively you may consider files
http://alpha.gnu.org/gnu/grub/grub-2.02~beta2.tar.xz
and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta2.tar.xz.sig

As an experiment, I also uploaded zip binaries for windows (i386-pc,
x86_64-efi and i386-efi only, all in single zip) at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta2-for-windows.zip
and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta2-for-windows.zip.sig

If this proves useful similar upload can be part of release.




--RWHjl5K8lIGJ0uAWvDNm2ak0q6mRApDnj
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlK5+R0ACgkQmBXlbbo5nOs8uAD+PeAk85X4cFpHMcEFfeh2XBJ6
Ae95qJ2XAGiLKbDyKk8A/ipPY2FAQ7chQG+1SO0l93CAIsZA3I+5+N9i5GLY/NG+
=7K2D
-----END PGP SIGNATURE-----

--RWHjl5K8lIGJ0uAWvDNm2ak0q6mRApDnj--

