Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqMyY-0005OZ-GU
	for mharc-grub-devel@gnu.org; Thu, 07 May 2015 10:40:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45878)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqMyW-0005Lj-Db
	for grub-devel@gnu.org; Thu, 07 May 2015 10:40:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqMyV-0002gk-ME
	for grub-devel@gnu.org; Thu, 07 May 2015 10:40:32 -0400
Received: from mail-wg0-x22d.google.com ([2a00:1450:400c:c00::22d]:36675)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqMyV-0002gf-E8
	for grub-devel@gnu.org; Thu, 07 May 2015 10:40:31 -0400
Received: by wgiu9 with SMTP id u9so45766086wgi.3
	for <grub-devel@gnu.org>; Thu, 07 May 2015 07:40:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=OnTGDcRT0wM1yo5F0pAllqvAgNs6DfMEWH1n2gj+Rxs=;
	b=xsEAXZGFOEz437eEjhOO4bDueMoYJW+db1zfSaeJeYfaEcPQMRl+1y0NRiNQstfIno
	Qx3Z5s9zEyfkwpTQxVrBGQIwEwtRX6iKWxZKJ4RkTcp5sBKXUq5VZxV1mtIMM2EY3/cY
	W0eT5swFJavi3DndbU2jSvE3guJ2D7s1JwhARmntOnd+GgEqLdM7X0Lkh7gz1AQ1KziS
	8nWF1RTpBxgdvBgF0vPX3L7bACr1al+u3VHCy+58YJnge6DNNTT5Ck+wvaQQ6x0UAM5l
	t98b5Txo7+vKX5RREp2Kj0eb+RnTleVRAWrYj4PX9ldhBP+b6hxnuC3MXhbTIB0FjTjK
	8+jw==
X-Received: by 10.180.188.193 with SMTP id gc1mr7269619wic.7.1431009630764;
	Thu, 07 May 2015 07:40:30 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id jq3sm3766249wjc.22.2015.05.07.07.40.29
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 07 May 2015 07:40:29 -0700 (PDT)
Message-ID: <554B795D.5080403@gmail.com>
Date: Thu, 07 May 2015 16:40:29 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.6.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-mkrescue problems in argp_parse
References: <5540E510.6040002@gmail.com>
	<25321568600134319256@scdbackup.webframe.org>
In-Reply-To: <25321568600134319256@scdbackup.webframe.org>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="goxHjN7pRKJWAl9qWUOuRpQGrxsiEPBhw"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22d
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
X-List-Received-Date: Thu, 07 May 2015 14:40:33 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--goxHjN7pRKJWAl9qWUOuRpQGrxsiEPBhw
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> Used in old mkisofs.
> "Do not add trailing dot to ISO file names without dot."
> An alias is available: -omit-period
>=20
Or user can use --d
>> In future we can make a rule to add only options starting with --.
>=20
> This will not really create clarity because i already added
> options with "--" to -as mkisofs. Mainly to get out of
> the way of future mkisofs extensions. The current option
> set of xorriso -as mkisofs is strictly irregular.
>=20
In retrospect we should have put a --grub-<grub_option> there. But OTOH
--grub- makes options that longer. For rarely used options it's not a
problem though. Can we have --grub* space?



--goxHjN7pRKJWAl9qWUOuRpQGrxsiEPBhw
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlVLeV0ACgkQmBXlbbo5nOt43wEAmXVDGhoP3vORRXfcjSVuRRiI
uAZL4edJC6rKRwOYRNEA/Rh9Qtvf21vNVhZXdSgetLkcP7QcjLFEunzjfBQlLo9W
=g23Y
-----END PGP SIGNATURE-----

--goxHjN7pRKJWAl9qWUOuRpQGrxsiEPBhw--

