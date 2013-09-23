Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VO29B-0002NX-Io
	for mharc-grub-devel@gnu.org; Mon, 23 Sep 2013 05:09:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34354)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VO294-0002Fp-Nj
	for grub-devel@gnu.org; Mon, 23 Sep 2013 05:09:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VO28z-0004Rr-Cw
	for grub-devel@gnu.org; Mon, 23 Sep 2013 05:09:30 -0400
Received: from mail-ea0-x22c.google.com ([2a00:1450:4013:c01::22c]:56261)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VO28z-0004RF-5v
	for grub-devel@gnu.org; Mon, 23 Sep 2013 05:09:25 -0400
Received: by mail-ea0-f172.google.com with SMTP id r16so1578521ead.31
	for <grub-devel@gnu.org>; Mon, 23 Sep 2013 02:09:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=bCGVp0gkSrrmL42K27cbcYfUDEFlxFqevMvgJjEZ9dI=;
	b=a/lr3WIiUTvhynxS7ZfBJohTG8crni+UVR3+3yuhAfiU/xX+lipTxs2QWYwlU2tGi/
	4XPRDhjg26khWtA2lMO4A1LTQnqHNNBfaeeIknjBvFAj/IACrS1Mv96qfiQx1p8fkMTH
	hthnZwuLDQOWZ6G3GNbwUQ44rEi3ZZX37P008Fx/En8yg+rfh2dSc/HvbHH8k27w4XVs
	34BVxloeU0nrEi+7vhtJvTsv/e3a+keDNiAqjJZdTZwDuKpMGFnWSyXf3JBzikT1SmmU
	uiykYuTq7zwIRWIyp8UjJlHNS4Ks4MsK/ViptvV2xvkiIrBZvXGjXcDAOeFSijyp/C/h
	2xRA==
X-Received: by 10.14.211.4 with SMTP id v4mr1194783eeo.81.1379927360830;
	Mon, 23 Sep 2013 02:09:20 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	x47sm40282184eea.16.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 23 Sep 2013 02:09:19 -0700 (PDT)
Message-ID: <5240053D.3070200@gmail.com>
Date: Mon, 23 Sep 2013 11:09:17 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTskuR14ZOh45rVpyD4Xg2RtUD3F_J-w8R5hu0xcBfWmSAaQ@mail.gmail.com>
In-Reply-To: <CAPSTskuR14ZOh45rVpyD4Xg2RtUD3F_J-w8R5hu0xcBfWmSAaQ@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2PMKCHPMWVOPDJIUPGINQ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22c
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
X-List-Received-Date: Mon, 23 Sep 2013 09:09:36 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2PMKCHPMWVOPDJIUPGINQ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 30.08.2013 09:23, Raif S. Berent wrote:
> My system is FreeBSD_9.2-stable_amd64_HDD-layout=3DGPT
> grub version=3Dgrub2-2.00_1, and grub is on its own partition (/boot/gr=
ub)
> zpool version: 5000, with root on the zpool
> FreeBSD's bootloader is able to boot this pool, while various grub2
> attempts have failed. I think the reason is that grub2 has problems wit=
h
> recognizing FreeBSD's zpools. As an example of why I think this:
>=20
> # grub-probe /dev/ada0p2 (partition where zpool resides)
> grub-probe: error: cannot find a device for /dev/ada0p2 (is /dev mounte=
d?).
>=20
This doesn't demonstrate anything else than that you didn't use tools
correctly. It's either
grub-probe -d /dev/ada0p2
or
grub-probe /
Other than this this report doesn't contain any description of symptoms.
> # ls /dev/ada0*
> /dev/ada0   /dev/ada0p1  /dev/ada0p2  /dev/ada0p3
>=20
> Regards.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2PMKCHPMWVOPDJIUPGINQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJABT0ACgkQNak7dOguQgnr+wEAqbfBLvubNCTdWv626k5x7Kk1
MYTw0FUNvcwNdtue1xoBAK94AFo+j1VbZW/EGcgboWpVO77F4t3Ly/M47KnwfLs+
=ba4+
-----END PGP SIGNATURE-----

------enig2PMKCHPMWVOPDJIUPGINQ--

