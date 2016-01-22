Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aMao4-00076T-Dh
	for mharc-grub-devel@gnu.org; Fri, 22 Jan 2016 07:27:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56983)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aMao0-0006zC-CS
	for grub-devel@gnu.org; Fri, 22 Jan 2016 07:27:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aManz-0002wS-Cn
	for grub-devel@gnu.org; Fri, 22 Jan 2016 07:27:08 -0500
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:35576)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aManz-0002wA-6D
	for grub-devel@gnu.org; Fri, 22 Jan 2016 07:27:07 -0500
Received: by mail-wm0-x22b.google.com with SMTP id r129so211197240wmr.0
	for <grub-devel@gnu.org>; Fri, 22 Jan 2016 04:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=uD1Bg0FekmcGAK/ieZ35zC7piA66WHb13FsE88TDBs4=;
	b=i2Twy/IqgYCkdHWJN4XXI7rCoFmHBHIEx/6NTSL5fFcIDnzzJDznuQwLDtTr5pAh/O
	I7JeId7lm4bzexxqQHPDAvk1seFod04AefDNeiG8ZqU/U0qVWqG7wnizXHPk/HQRlxQy
	tYNcAPVrCDsESlsVdH0rU1/hJ+DcHNXe4BxN6w0a24r7A6idStlfRwurtPqPX4VZRdGm
	HQM8hqYS8O21uxH9t5RPPCC9yXmSOVV+WiCODaeBxXS/SqyrI5csr79+Gq6RmGbKtSiL
	+G1lrtOmIIHuDGEQd+LL0Cnil9/Ivh6PEgnDdhkq5KO2q5iiA41o8NU0/DuZGz/pYVbh
	fClw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type;
	bh=uD1Bg0FekmcGAK/ieZ35zC7piA66WHb13FsE88TDBs4=;
	b=YtFC1BxSKhK96XFaUk1bj2LgOUZvv66U4aVII0g8Wez0xr31OMJu+kB6upUEFEF+jm
	MfCXbJRgaF1VgcK8Z+IF+qQ+AUaT89IWAnFnPMIO4zvtisZaNgJvc2fo1m3eZ8c1/yDm
	/bzNGPDtCgIO7vbXCTcG/WLL3D06xSLdvqY/fiJT55fAegBiZtSDsjC2TE9heUUShJ1D
	h/N0Lv7VZePDgd1yBGFzbSEGk62cN/JpH5bEHdz+8U4a9cdFaVIcVMFGlR5E8lb5a2W8
	6Y6VqhBWrnsiHQ8RIVQ8ULHCmyoO/ZhaE/uMoGwG60UHFFL3WIasmFA9rnh4yglnxUGd
	A/lA==
X-Gm-Message-State: AG10YOTP89liEL+QqZf/6AjOZlToUkMMTENAOvqfy3QFD+7zWhOy+Oi9RDEDmit2dxCfDQ==
X-Received: by 10.28.68.68 with SMTP id r65mr3386532wma.95.1453465626494;
	Fri, 22 Jan 2016 04:27:06 -0800 (PST)
Received: from ?IPv6:2a02:120b:2c41:63f0:a2a8:cdff:fe64:b3b5?
	([2a02:120b:2c41:63f0:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id lc1sm3297168wjc.5.2016.01.22.04.27.05
	for <grub-devel@gnu.org> (version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 22 Jan 2016 04:27:05 -0800 (PST)
Subject: Re: test command (in-)compatibility
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <5667071B.90009@gmail.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56A22013.3020503@gmail.com>
Date: Fri, 22 Jan 2016 13:26:59 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.5.0
MIME-Version: 1.0
In-Reply-To: <5667071B.90009@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="taDdWxjELdCL6omXsRRLthpX3ooRtxcMu"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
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
X-List-Received-Date: Fri, 22 Jan 2016 12:27:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--taDdWxjELdCL6omXsRRLthpX3ooRtxcMu
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 08.12.2015 17:36, Andrei Borzenkov wrote:
> `test' in GRUB implicitly assumes `and' operation between consecutive
> terms and does not enforce proper syntax like UNIX (bash) `test' does. =
Both
>=20
> test x y z
> test x =3D y z =3D w
>=20
> result in error in Linux and are silently accepted by GRUB with
> interpretation
>=20
> test x -a y -a z
> test ( x =3D y ) -a ( z =3D w )
>=20
> I do not have any strong opinion about it; but simply documenting it
> needs the least efforts :)
>=20
Documented
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--taDdWxjELdCL6omXsRRLthpX3ooRtxcMu
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlaiIBMACgkQmBXlbbo5nOtQMwD/ct76VbXBCaVer5mkkDWj2NJz
fKoAMJBxW7hDKiAvGXsBAJCw/uko7aY3TBf82CCXlZO16kBO2DwRJBoVncLLrGRp
=/QhI
-----END PGP SIGNATURE-----

--taDdWxjELdCL6omXsRRLthpX3ooRtxcMu--

