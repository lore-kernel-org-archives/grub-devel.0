Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VisHE-0001fA-B7
	for mharc-grub-devel@gnu.org; Tue, 19 Nov 2013 15:52:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52108)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VisH3-0001eS-J1
	for grub-devel@gnu.org; Tue, 19 Nov 2013 15:52:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VisGt-0001in-6D
	for grub-devel@gnu.org; Tue, 19 Nov 2013 15:51:53 -0500
Received: from mail-ee0-x229.google.com ([2a00:1450:4013:c00::229]:47052)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VisGs-0001iG-VU
	for grub-devel@gnu.org; Tue, 19 Nov 2013 15:51:43 -0500
Received: by mail-ee0-f41.google.com with SMTP id t10so2279470eei.14
	for <grub-devel@gnu.org>; Tue, 19 Nov 2013 12:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=1wQjiMcFjggbhlytm00WGqhb9bd2w8CKZBpxViaTZkE=;
	b=TZs6ODgrQBOOTX1VYmTzUWzvImvR8nkn4rE+tax5BIkVj6xSvS5ccMPjLn1FcwKj6Z
	NLHgDVMkxgCuWg+z4qFPRryrtYqO8s46glDtvWuNeSLlUYZ/TEpyNAQb+vF8SCgDtVqK
	+U+6HgVgR3K4+4ULA8lfXzxoGwPrxy4NmazRnYPpWa3qpeE4eYZLdZvUOU/NluRgDxaa
	+DcIJfLA36cdl4iaNumMbEUKA13DabQT3UfpDUj1/P8kMW06mvIo1Zwr3KMKbNsHe6Ro
	1MBQqYgIhuvJ67lh+R9q9QuZ9L6hQeIWZwtN6poYFsPE6v/omSCbS0VUvoBPfZKWmwXz
	dF3Q==
X-Received: by 10.15.49.195 with SMTP id j43mr22001477eew.40.1384894301074;
	Tue, 19 Nov 2013 12:51:41 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id z2sm52456946eee.7.2013.11.19.12.51.39
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 19 Nov 2013 12:51:40 -0800 (PST)
Message-ID: <528BCF4D.8050601@gmail.com>
Date: Tue, 19 Nov 2013 21:51:25 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-core/normal/progress.c unused?
References: <20131119202552.GA22337@riva.ucam.org>
In-Reply-To: <20131119202552.GA22337@riva.ucam.org>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2ESRVSJXCLMSKDPHLOKMR"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::229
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
X-List-Received-Date: Tue, 19 Nov 2013 20:52:02 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2ESRVSJXCLMSKDPHLOKMR
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 19.11.2013 21:25, Colin Watson wrote:
> grub-core/normal/progress.c was added in commit
> c06c75201cdfd8b8bc853c05d751258d3256933d along with a number of
> unrelated changes, and does not appear to be referenced anywhere else.
> Should it be deleted again?
>=20
True it was mismerge between my template and Pfsmorigo's real
implementation.


------enig2ESRVSJXCLMSKDPHLOKMR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKLz1oACgkQmBXlbbo5nOtJVgEAlVmf4QRf3wW73LhmN/uSUH0A
DBkqOGwFGs/+t/9DKmsA/0e0vrXwwlN+rBFja4cju9kFKJ4OGEHLz158y1Cpg4gN
=CLA6
-----END PGP SIGNATURE-----

------enig2ESRVSJXCLMSKDPHLOKMR--

