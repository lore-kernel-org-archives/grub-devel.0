Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VgxfA-0001A2-AX
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2013 09:12:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50843)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vgxf0-00018v-0X
	for grub-devel@gnu.org; Thu, 14 Nov 2013 09:12:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vgxer-0002uA-Jr
	for grub-devel@gnu.org; Thu, 14 Nov 2013 09:12:41 -0500
Received: from mail-wg0-x22b.google.com ([2a00:1450:400c:c00::22b]:49378)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vgxer-0002ts-Cx
	for grub-devel@gnu.org; Thu, 14 Nov 2013 09:12:33 -0500
Received: by mail-wg0-f43.google.com with SMTP id n12so1949831wgh.34
	for <grub-devel@gnu.org>; Thu, 14 Nov 2013 06:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=QU/XhUvi4pnx4GixuqyauX3gtEHMgb8ucARK68Rs3PM=;
	b=tjpPbF2/hKFeyT2cIfANDEWLBHwvORoH95WrLPdWE1B0QE+QOBYQ1hx+1TP9ZBHIEq
	0eyVyE9TbvPC6mu+1CpXfeCAKbXDMQ8Ml3WB3oqB92ABikQbCJUVfEipJviFSWE7TAR9
	CKN/cp462n+vMOMSu2Qkq1apMc1maTPB1ZpkD1l3KQX89zNPf2PeiNzgjHpzNDGandEP
	PH+aYvoFaIgE4gtMczHRkFIlWXNeVMfKz4F6S3In1qxPvzT44s88W0J2RvIm2TppAShB
	c1F3u0YvN+trIO3P6xhrJrdBqKyibG0t0PSXjIf//i0qeYl3JI9I8G6egK6Up9hu9CUf
	7LdA==
X-Received: by 10.194.175.66 with SMTP id by2mr1972305wjc.59.1384438352382;
	Thu, 14 Nov 2013 06:12:32 -0800 (PST)
Received: from [192.168.42.82] (166-236.197-178.cust.bluewin.ch.
	[178.197.236.166]) by mx.google.com with ESMTPSA id
	uc12sm14282037wib.3.2013.11.14.06.12.29 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 14 Nov 2013 06:12:31 -0800 (PST)
Message-ID: <5284DA4C.9060003@gmail.com>
Date: Thu, 14 Nov 2013 15:12:28 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] New port to arm64-efi
References: <1384432539-7696-1-git-send-email-leif.lindholm@linaro.org>
In-Reply-To: <1384432539-7696-1-git-send-email-leif.lindholm@linaro.org>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2SJDMLEJOONDAUJBCMDHP"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22b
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
X-List-Received-Date: Thu, 14 Nov 2013 14:12:50 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2SJDMLEJOONDAUJBCMDHP
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 14.11.2013 13:35, Leif Lindholm wrote:
> This patch brings support for UEFI on the 64-bit ARM architecture.
> It does not yet include a Linux loader, as the boot protocol for
> UEFI platforms is not yet fully agreed. The chainloader can be used
> to load a kernel with an integrated UEFI stub loader.
>=20
> Instructions for how to build and set up UEFI on the ARM Foundation
> Model (registration required) can be found at:
> http://sourceforge.net/apps/mediawiki/tianocore/index.php?title=3DArmPl=
atformPkg/AArch64
>=20
> It depends on Vladimir's __ctz[sd]i2 implementation, without which
> grub-mkimage will fail with a "missing symbol" error.
>=20
I haven't seen ctz? Is it not needed after all or do you use my patch?



------enig2SJDMLEJOONDAUJBCMDHP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKE2kwACgkQmBXlbbo5nOtAKAD+LcQJagweTaeO10e+sGrwx42F
l8V1i0O5GA7l19dV8CMA/A1/qFcTtSOKdQz3Wj9VUqIIH3OFhvb1J3yHULXRqHGK
=VjSD
-----END PGP SIGNATURE-----

------enig2SJDMLEJOONDAUJBCMDHP--

