Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtiBv-00032J-P8
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 13:19:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39240)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtiBl-0002vG-SM
	for grub-devel@gnu.org; Thu, 19 Dec 2013 13:19:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtiBd-0002V6-FJ
	for grub-devel@gnu.org; Thu, 19 Dec 2013 13:19:13 -0500
Received: from mail-we0-x231.google.com ([2a00:1450:400c:c03::231]:47412)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtiBd-0002V2-8I
	for grub-devel@gnu.org; Thu, 19 Dec 2013 13:19:05 -0500
Received: by mail-we0-f177.google.com with SMTP id u56so1454489wes.22
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 10:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=XMQ80U372B+rrqS2N4s3kJ3GhZqcucVIulYlJ99ZRK0=;
	b=ag6+fDoeoppRaoQ8V56Ra+ybWejf+rPVK/gidV5TdkFqNZj90CMRH0j/4bQYKINedv
	ilKJhF6DVvEkJBkM2GQjZhi37PsykUcfepvYNt+QBMc/6IPERrjx3qnYNWnBO99OX4mB
	27p7m3ncDqPN6Bvwf33+xdXXMAq2x+ywenhlGXP+CiT5B7CaCUqva0bPhKfBQ5YLDkZ0
	RcsQP0Q24bCrGgUnorjFuNik07tzOhiZHNQTy1UsGdkOgbz+5PDzSWwHxGBluQDlXbp1
	2DN7W2/p+tG5kTn1I8EABBl99nG3X80qB1O9Z3gEET/QXqt8E9vbZqhhJWrYaErK1JDV
	RB0Q==
X-Received: by 10.180.171.34 with SMTP id ar2mr4115078wic.25.1387477144425;
	Thu, 19 Dec 2013 10:19:04 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id h48sm11530760eev.3.2013.12.19.10.18.54
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 19 Dec 2013 10:18:54 -0800 (PST)
Message-ID: <52B3388B.7000104@gmail.com>
Date: Thu, 19 Dec 2013 19:18:51 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [RFC] Allow separate boot block and core.img location?
References: <20131219163107.94130@gmx.com>
In-Reply-To: <20131219163107.94130@gmx.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="LkV84wV2wHu2EGrT2pE72KCPI4uQ8KsHF"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::231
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
X-List-Received-Date: Thu, 19 Dec 2013 18:19:22 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--LkV84wV2wHu2EGrT2pE72KCPI4uQ8KsHF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 19.12.2013 17:31, joe fresh wrote:
> The assumption in both cases is that the user knows what they are doing=
=2E..
The reverse is usually true.


--LkV84wV2wHu2EGrT2pE72KCPI4uQ8KsHF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKzOIwACgkQmBXlbbo5nOu9sQD/eyje8Lu0k0KsL5IIikttggXj
uxXtoszVTunzBi14yVMA/A1DoKE4fDYKS8ZjpFxIBtUhDg17nVgdcHrvFXAR2b45
=lXNN
-----END PGP SIGNATURE-----

--LkV84wV2wHu2EGrT2pE72KCPI4uQ8KsHF--

