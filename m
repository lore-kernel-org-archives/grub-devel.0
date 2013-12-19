Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtSmc-0006Lf-5F
	for mharc-grub-devel@gnu.org; Wed, 18 Dec 2013 20:52:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54894)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtSmT-0006KM-DC
	for grub-devel@gnu.org; Wed, 18 Dec 2013 20:52:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtSmN-00065h-K1
	for grub-devel@gnu.org; Wed, 18 Dec 2013 20:52:05 -0500
Received: from mail-ea0-x234.google.com ([2a00:1450:4013:c01::234]:39933)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtSmN-00064T-Cu
	for grub-devel@gnu.org; Wed, 18 Dec 2013 20:51:59 -0500
Received: by mail-ea0-f180.google.com with SMTP id f15so168334eak.39
	for <grub-devel@gnu.org>; Wed, 18 Dec 2013 17:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=7uHwoU6BySsLQEeeOIUQtkwzH3JF+ZDN3ILgK2lR/X4=;
	b=y/1lRgT3QhR/dxq+HriPW72G15bHiZuUfYYJAl8xh9mUGJbIVi0AmzoJ523LAIfS0i
	WGRxqwlrkhRhtFU/sIrpxelEG6M4FRUY7Aph8LBx56ljFbB85ob6n9VLNSev1pAYfMuV
	aFNYOxbJwAtkBpTxiq3JrRlkaWrHY1boYbQLEtEXyapA0mGuWhU92c6cH69UqsJgmqMg
	aRbY0DQk2LbkEApdARXjIHKzdHC/WbEf7VH/02dRw3XillO04zbIkj+nQy+ehmxqmHSa
	GxUr1bMBKwB2msQgd2OsH+RUxgCcaGxA4iMW1+h+zMaNwarHOOpaLlI7Zk2siKQgiqqo
	YZMA==
X-Received: by 10.14.210.200 with SMTP id u48mr31918046eeo.63.1387417918499;
	Wed, 18 Dec 2013 17:51:58 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id o47sm4952281eem.21.2013.12.18.17.51.57
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 18 Dec 2013 17:51:57 -0800 (PST)
Message-ID: <52B2513C.7070104@gmail.com>
Date: Thu, 19 Dec 2013 02:51:56 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: grub-2.02~beta1 happened
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="rCfO3NCGjuRKPg06WSxgtEAKRgogoP85N"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::234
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
X-List-Received-Date: Thu, 19 Dec 2013 01:52:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--rCfO3NCGjuRKPg06WSxgtEAKRgogoP85N
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I've just uploaded 2.02~beta1. This also means that we're
now in freeze. I'm willing to consider exceptions on case-by-case basis
but it would be exceptions. The major points to do before release:
- ARM64 loader.
- Yeeloong 3A support needs some love.
- XEN would probably need config adjustments.
- XNU loader needs fixes.
- NEWS needs contents.
- Documentation.
- Loads and loads of testing and some bugfixes.

The tarball is available at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta1.tar.xz
and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta1.tar.xz.sig

Signed with following fingerprint:
 E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 420

If you don't have xz support alternatively you may consider files
http://alpha.gnu.org/gnu/grub/grub-2.02~beta1.tar.xz
and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta1.tar.xz.sig

As an experiment, I also uploaded zip binaries for windows (i386-pc,
x86_64-efi and i386-efi only, all in single zip) at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta1-for-windows.zip
and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta1-for-windows.zip.sig

If this proves useful similar upload can be part of release.


--rCfO3NCGjuRKPg06WSxgtEAKRgogoP85N
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKyUTwACgkQmBXlbbo5nOv+AwEApYAxOMHav7tmy6rXHceGLOt6
bwf6Bk80tfHZeXH+qDUBAKNS4vhJmVuAstkrJzkI1sGucy/XJDoVyP+zRnE31uvT
=SphH
-----END PGP SIGNATURE-----

--rCfO3NCGjuRKPg06WSxgtEAKRgogoP85N--

