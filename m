Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aExFo-00011b-I2
	for mharc-grub-devel@gnu.org; Fri, 01 Jan 2016 05:48:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51956)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aExFl-0000xK-Rh
	for grub-devel@gnu.org; Fri, 01 Jan 2016 05:48:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aExFk-0005aS-TU
	for grub-devel@gnu.org; Fri, 01 Jan 2016 05:48:13 -0500
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:34729)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aExFk-0005aL-M3
	for grub-devel@gnu.org; Fri, 01 Jan 2016 05:48:12 -0500
Received: by mail-wm0-x233.google.com with SMTP id u188so84046395wmu.1
	for <grub-devel@gnu.org>; Fri, 01 Jan 2016 02:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=vvJGypNzoidpNx587CUvrIVoPjPqqTWoxvPJm5NwryA=;
	b=rBT0h/AemuwFeoY9uOzMxvpqAz4ZHs6yjnCvwsmuO18cGlDfPzTkIJePGnr5E+gmSS
	YW9rQqNfwPR4VflcmAjYv12GI8X+dUsqOlsR8lJHxLovQ1pIEUo1h93Tajhlsi24NoUA
	PAMUwuikmxxzf9ARyoIi1M/WAbyjWtpXBQvTHXx78db4evNbJrtvEyZDrOynUyHik3na
	Fckl6EexUx0dgn/k8aV5L67mJE6iFe07g0tcgjVZlbebj4VvPt76UHSnz4SVmO7GABrN
	VIm+9ve3tjGPc5t66luTe89L+kLsAj2/ZQCce7r7RRUzW9KkfWFBTRhT5yMXEYe9vepV
	ijBg==
X-Received: by 10.194.202.163 with SMTP id kj3mr77591183wjc.93.1451645291944; 
	Fri, 01 Jan 2016 02:48:11 -0800 (PST)
Received: from ?IPv6:2a02:120b:2c2b:b80:a2a8:cdff:fe64:b3b5?
	([2a02:120b:2c2b:b80:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	v2sm53508728wmv.12.2016.01.01.02.48.10 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 01 Jan 2016 02:48:10 -0800 (PST)
Subject: Re: util/bin2h.c?
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <5686324F.9060502@gmail.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56865960.1070804@gmail.com>
Date: Fri, 1 Jan 2016 11:48:00 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.4.0
MIME-Version: 1.0
In-Reply-To: <5686324F.9060502@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="gUjDgFCb2CfpgAljaN57wQrbPA0iAQ3bN"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Fri, 01 Jan 2016 10:48:14 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--gUjDgFCb2CfpgAljaN57wQrbPA0iAQ3bN
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 01.01.2016 09:01, Andrei Borzenkov wrote:
> Do still need it? It is not used since 2 years.
>=20
Feel free to remove it
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--gUjDgFCb2CfpgAljaN57wQrbPA0iAQ3bN
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlaGWWAACgkQmBXlbbo5nOuhZgD/bro1aL2kDUaNudZ2zBT7PU4U
iaTmUix1bZINmxSTJJ8A/02mcs08E4VWvWcj8PFvh+mfbWGEkfLcL6r+h9bCIaOa
=INVr
-----END PGP SIGNATURE-----

--gUjDgFCb2CfpgAljaN57wQrbPA0iAQ3bN--

