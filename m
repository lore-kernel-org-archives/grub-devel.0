Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XxelM-0000Bw-Oq
	for mharc-grub-devel@gnu.org; Sun, 07 Dec 2014 11:32:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46232)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XxelE-0000AP-9J
	for grub-devel@gnu.org; Sun, 07 Dec 2014 11:32:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Xxel5-0000jN-Mg
	for grub-devel@gnu.org; Sun, 07 Dec 2014 11:32:40 -0500
Received: from mail-wg0-x22e.google.com ([2a00:1450:400c:c00::22e]:43326)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Xxel5-0000jH-FS
	for grub-devel@gnu.org; Sun, 07 Dec 2014 11:32:31 -0500
Received: by mail-wg0-f46.google.com with SMTP id x13so1951990wgg.5
	for <grub-devel@gnu.org>; Sun, 07 Dec 2014 08:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=njGc7tLg/QyI3JZZBxCqtpqj2j7vsqGmVK1O87Is45o=;
	b=esTe9xKnB8FsBGoXCX5m8gHb6tthxq1iJGOjNJbmicMErKkjPrkiCEyM8mUsJqLe73
	1XwAsd0Tsxk/q75M7xkxxITPrQ7LukeoKpXUpYGXF37gx1Z0GAQhBAzuwZMZoOG5Yg6M
	R3O+n4DxIEBLE6NIPcCScHbuPIPmScgmkg99eC25/VEecf/FOpn8wbTr7jwBMaKb+/5K
	ow0jHRkREpMSIGr+1Z/ze9eXud47mOawlEZQt1YI5mqhXxQl9SOaMYmFeoUwMC97V7Vv
	Tyafm+J24KqlSGhRha/YL8AbwuJBrnSCjyGnY1mYEaHNY3K2jDu8u7YMdMynn2tvvsno
	TlgA==
X-Received: by 10.194.83.8 with SMTP id m8mr39695941wjy.58.1417969950852;
	Sun, 07 Dec 2014 08:32:30 -0800 (PST)
Received: from [192.168.42.216] (130-226.197-178.cust.bluewin.ch.
	[178.197.226.130])
	by mx.google.com with ESMTPSA id iz19sm6344698wic.8.2014.12.07.08.32.29
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 07 Dec 2014 08:32:29 -0800 (PST)
Message-ID: <5484811C.9040707@gmail.com>
Date: Sun, 07 Dec 2014 17:32:28 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub_func_test (video checksums tests)
References: <20141205183349.293657c0@opensuse.site>
In-Reply-To: <20141205183349.293657c0@opensuse.site>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="Rwgx9ForhmwrMxF3pHjVVaS8U52uBkbqL"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22e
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
X-List-Received-Date: Sun, 07 Dec 2014 16:32:46 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Rwgx9ForhmwrMxF3pHjVVaS8U52uBkbqL
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 05.12.2014 16:33, Andrei Borzenkov wrote:
> If I understand it correctly, it computes checksums of each frame on
> gfxterm. But will not screen content depend on QEMU version, font
> source used to create unifont and probably other? I.e. - how useful is
> it to be included in distribution?
>=20
It doesn't depend on qemu version. But unfortunately it depends on the
font. Can we somehow pin the font used?
> I ask because it fails for me and I'm not sure whether it's worth to
> refresh checksums.h or simply ignore it.=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--Rwgx9ForhmwrMxF3pHjVVaS8U52uBkbqL
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlSEgRwACgkQmBXlbbo5nOvoVwD9ERH/QYSLKAcyK/PO+gtJxQTW
mbRAA972zrRxVsv+yBsA/idVfVVPb1KkeKwlI7dqr7dGbxlabMODuLdMCvhC6+Ep
=uKXU
-----END PGP SIGNATURE-----

--Rwgx9ForhmwrMxF3pHjVVaS8U52uBkbqL--

