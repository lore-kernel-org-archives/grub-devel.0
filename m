Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UWPcx-00011d-6t
	for mharc-grub-devel@gnu.org; Sun, 28 Apr 2013 07:18:43 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45020)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UWPct-000117-EH
	for grub-devel@gnu.org; Sun, 28 Apr 2013 07:18:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UWPcs-0004W1-A6
	for grub-devel@gnu.org; Sun, 28 Apr 2013 07:18:39 -0400
Received: from mail-ea0-x234.google.com ([2a00:1450:4013:c01::234]:47608)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UWPcs-0004Vj-3p
	for grub-devel@gnu.org; Sun, 28 Apr 2013 07:18:38 -0400
Received: by mail-ea0-f180.google.com with SMTP id q16so2159184ead.11
	for <grub-devel@gnu.org>; Sun, 28 Apr 2013 04:18:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=Rabm+Y7LGDoevA8LoC05WBBthEFYBJy8yh5q7chVpEA=;
	b=V2P22BwOPtbTsXNftXyExneU6HJImULaJoVcgTc7h7po3/qYjzCInfgwxiOrqp5sy7
	y2VRmMgz+OQf+LZ3+t2KUWS5nzHNSAleH4NQQxMKO/rJ9aaz1CgGT2La5f393Ke/gyhx
	N5PnOtecsdgDsAS6APNH1mEWo+mWnO10VZlwTyMkMvN9IDiobEqjVbJ/6d1Ar3UXzNEk
	WR5Hg7uV1jT14otl1My7QMZKHmerDFDz8o/lHvofJBH1RDXzTaRloltTXrDhICR2SmdP
	Bvg6uxYMEm18xOk0GryMyALUcnJd2AQMJoSxSwXOH0oTstPtEic6tx+wyqpz+QQosf2g
	Z/Tg==
X-Received: by 10.15.23.69 with SMTP id g45mr15938433eeu.25.1367147916709;
	Sun, 28 Apr 2013 04:18:36 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id
	e50sm10344400eev.13.2013.04.28.04.18.35 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 28 Apr 2013 04:18:35 -0700 (PDT)
Message-ID: <517D058A.5010605@gmail.com>
Date: Sun, 28 Apr 2013 13:18:34 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: 15 Patches, which aren't commented or accepted yet
References: <1473558.NjSsOkerik@icedphoenix>
In-Reply-To: <1473558.NjSsOkerik@icedphoenix>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB049D204DF246E144B3F5090"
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
X-List-Received-Date: Sun, 28 Apr 2013 11:18:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB049D204DF246E144B3F5090
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.04.2013 15:54, Vladimir Testov wrote:

> Hello again!
>=20
> I write this letter only for purpose of combining information in one pl=
ace and=20
> to make sure the patches I wrote weren't lost or forgotten.
>=20
> So, you can close this message if you don't need this information.
>=20

Could you come to IRC one of these da=C5=B7s so we can go through them qu=
icker?

> 1 (from March, 27)
> [PATCH][BUGFIX] wrong determination of first printed entry in some case=
s
> http://lists.gnu.org/archive/html/grub-devel/2013-03/msg00112.html
>=20
> 2-11
> [gfxmenu/list] patches (except 9th)
>=20
> 12-15
> 4 new patches:
>=20
> -start_angle patch
> -documentation update
> -remove outdated code
> -terminal window moving options
>=20
> and unresolved question about multistring support:
> I can't make it work with existing line-breaking mechanism and need som=
e help=20
> to understand why.
>=20
>=20
> Thanks to all!
>=20




--------------enigB049D204DF246E144B3F5090
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlF9BYoACgkQNak7dOguQgkawgD7BN8bPASeb46CjbbMPB39+ikn
zcIn/IMXV4Hzxmy9FmQA/i9anK6uODCfjElSSdeJdoRMmQhbAvzOvYDu0cezkqpr
=b/gi
-----END PGP SIGNATURE-----

--------------enigB049D204DF246E144B3F5090--

