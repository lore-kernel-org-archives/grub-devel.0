Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VHJhJ-0006Gv-U6
	for mharc-grub-devel@gnu.org; Wed, 04 Sep 2013 16:29:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40090)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VHJhC-0006GU-Pm
	for grub-devel@gnu.org; Wed, 04 Sep 2013 16:29:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VHJh7-000850-F5
	for grub-devel@gnu.org; Wed, 04 Sep 2013 16:28:58 -0400
Received: from mail-ee0-x233.google.com ([2a00:1450:4013:c00::233]:64142)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VHJh7-00084u-7b
	for grub-devel@gnu.org; Wed, 04 Sep 2013 16:28:53 -0400
Received: by mail-ee0-f51.google.com with SMTP id c1so452607eek.10
	for <grub-devel@gnu.org>; Wed, 04 Sep 2013 13:28:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=/i3Xg78ZsELiqcDrLum2aFr+/PICt+YftiTZmzjq9Ig=;
	b=qolpnWk6wPbGy25Tn0eq0m8j2+6zRUMqZkQTCzDUMIShFlaa29vVLMFwjk0Dzppjzq
	fdvLVeaJ+7JfADyYtxFxi2H97eInX3iCHIERIQjENoyX6adJRWRxSvr27x1S2cl7BCby
	xSHJA9tHn9W2mmhHzIhGoeF9iEBO9Vcrbv61vfElRHjirY6VHUaYnulSsrYALltOXVM2
	EsjgJ8v4k5C6G1oZyqRU+raB5G/1lf8QrcGHk9UHT8V9yhW9o2FOXU9shPg5cvX7u4vJ
	+3101CD+Ls2DCmKgwBh0z+xXECHsFADQpdZ0AIsWCayraMgafmnnvXelG6h5zB08MMMZ
	CLMQ==
X-Received: by 10.14.223.1 with SMTP id u1mr7609729eep.10.1378326531684;
	Wed, 04 Sep 2013 13:28:51 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id d8sm42924700eeh.8.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 04 Sep 2013 13:28:51 -0700 (PDT)
Message-ID: <522797FA.8090308@gmail.com>
Date: Wed, 04 Sep 2013 22:28:42 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Patch(es) committing - (stupid) question
References: <5227816A.70803@volny.cz>
In-Reply-To: <5227816A.70803@volny.cz>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2PTEFQMUHEESKLTAUBSFN"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::233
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
X-List-Received-Date: Wed, 04 Sep 2013 20:29:04 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2PTEFQMUHEESKLTAUBSFN
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04.09.2013 20:52, Ale=C5=A1 Nesrsta wrote:
> Hi,
>=20
> I have stupid question related to organization of committing of patches=

> - I am currently little bit confused.
>
Sorry for not responding, I have a neural learning paper I have to hand
in shortly which is very important. I'll stay mostly inactive until 12th
of September.

> Vladimir wrote to me in some latest e-mail :
> "I don't see any messages in my mailbox from you tagged as pending
> patches."
>=20
> And, additionally, I see only Vladimir's commits in trunk ChangeLog in
> the last time.
>=20
> I.e. it looks for me like something changed here in the meantime and I
> missed it - maybe only Vladimir can commit patch(es) and I should ask
> him in some (for me currently unknown) way - ?
>=20
> So, my question is:
> How should I correctly ask commit of my patch(es) into trunk?
>=20
> (Question is not related to BZR procedure, only to development
> organization - how to ask commit of patch or how to get permission to d=
o
> commit myself, if it is still possible.)
>=20
> Sorry if it is written somewhere on GRUB web-pages - but for the first
> look I don't see any related information how the GRUB development is
> organized.
>=20
> BR,
> Ales
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2PTEFQMUHEESKLTAUBSFN
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlInmAIACgkQNak7dOguQgkFxQEAqaC25KBNGBOsnp6Z9ZBeErVN
f9Cpx3tDaxg6Oq85v2oA/1mStaeQzeglmw2N6pYN6w3cBHres9Y8W1szkOzFlU/p
=Szdt
-----END PGP SIGNATURE-----

------enig2PTEFQMUHEESKLTAUBSFN--

