Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VoV1o-00077o-EN
	for mharc-grub-devel@gnu.org; Thu, 05 Dec 2013 04:15:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59384)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VoV1g-00076P-Cj
	for grub-devel@gnu.org; Thu, 05 Dec 2013 04:15:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VoV1a-0005Lh-IR
	for grub-devel@gnu.org; Thu, 05 Dec 2013 04:15:16 -0500
Received: from mail-ee0-x230.google.com ([2a00:1450:4013:c00::230]:64711)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VoV1a-0005Lb-Bc
	for grub-devel@gnu.org; Thu, 05 Dec 2013 04:15:10 -0500
Received: by mail-ee0-f48.google.com with SMTP id e49so3031715eek.7
	for <grub-devel@gnu.org>; Thu, 05 Dec 2013 01:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=0HpBt99JRsxiyG5aNToZ+xAlc7S9Au5i7uiVrq3DScc=;
	b=rFjr86qlPX4EYWKB2zXD4ekpiiVNVfJPIAlDoqF8Pk2jXSNxtCfuDDXabwufGb14GZ
	qUMFJNR/lRE/jV+m5Q4Wm5N51/scvh8s4mr1ahkaIzbZ4X32WafVAyzP6ILUbCBcxFgt
	RUnaj4C/qUO7PkZqTYl8rPAPoNWCkixu8/LkjMgUG+FsrOfCixXvHl4aLcvPohmIlJhY
	8/QpxDViaSI7pbaGPtEdzAQFuP56hbjapqJ9ObgD53DAnJIhtjPZwL2Ai3TTc5bOuwe/
	HHa+hE4MIkdOV31oDzxl/C7zu0mtsJLpoQEPne4zVwuyip3yOoRRSScCsByJ0UkczLTr
	6cXw==
X-Received: by 10.14.251.68 with SMTP id a44mr11484575ees.64.1386234909466;
	Thu, 05 Dec 2013 01:15:09 -0800 (PST)
Received: from [10.2.56.203] (public-docking-pat-hg-mapped-0008.ethz.ch.
	[195.176.110.73]) by mx.google.com with ESMTPSA id
	z42sm31458907eeo.17.2013.12.05.01.15.08 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 05 Dec 2013 01:15:08 -0800 (PST)
Message-ID: <52A0441A.1010400@gmail.com>
Date: Thu, 05 Dec 2013 10:15:06 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: fdt: fix for add_subnode()
References: <20131204152807.GW24997@rocoto.smurfnet.nu>
	<52A04326.3070701@gmail.com>
In-Reply-To: <52A04326.3070701@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2CBTNBSRRNDPWNPEGCOXW"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::230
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
X-List-Received-Date: Thu, 05 Dec 2013 09:15:22 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2CBTNBSRRNDPWNPEGCOXW
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.12.2013 10:11, Francesco Lavra wrote:
> Hi,
>=20
> On 12/04/2013 04:28 PM, Leif Lindholm wrote:
>> The current fdt support fails to update the size of the dt_struct afte=
r
>> adding a new node. Attached is the suggested fix.
>=20
> Looks ok to me.
>=20
Looks ok to me as well, go ahead.
> --
> Francesco
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2CBTNBSRRNDPWNPEGCOXW
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKgRBsACgkQmBXlbbo5nOvG2gD+JpYyUV9DELujFCV6NPREq1PU
2fghDf55dOqORA8ZrKUA/RVdhkrzcMcyUqF1XUOGY+DneUe5oO092KNBlJwi4agP
=URsa
-----END PGP SIGNATURE-----

------enig2CBTNBSRRNDPWNPEGCOXW--

