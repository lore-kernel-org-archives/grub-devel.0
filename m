Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGl2t-0005Jr-1u
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 02:24:31 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56859)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGl2q-0005J9-IY
	for grub-devel@gnu.org; Wed, 26 Sep 2012 02:24:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGl2o-0007XR-Ni
	for grub-devel@gnu.org; Wed, 26 Sep 2012 02:24:28 -0400
Received: from mail-wi0-f171.google.com ([209.85.212.171]:36095)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGl2o-0007X9-HB
	for grub-devel@gnu.org; Wed, 26 Sep 2012 02:24:26 -0400
Received: by wibhj13 with SMTP id hj13so1315944wib.12
	for <grub-devel@gnu.org>; Tue, 25 Sep 2012 23:24:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=b5k7rhu22fiSBYiIDT1MZ4DsWFuDyY2vHRyvHXZT6T8=;
	b=uzZ2xACcWBfwTfeAb/zr5I47Bc4E+PXCpz7UpW4i6FIxLFI8KbR7dEiZFK1Spom8ML
	DfVn0WPmuPCzbgAilpxdqWkRmptvCS9ary6PoVx8JyxTaI1B3VlLeqgiDdHmhiXFz7Io
	S3s0gCQO8Wandwy2KOq7J8CDliGQufuSV1OUAUJinQ75aY7MfyTsf1SIDY14cW9ACiN6
	p+1lxoR1peUavxlCBUIyI3jfYvHWBMp8kiCTVP/R+3gKFrcCRk/EZJevHdmuqDfJgio/
	oUOK4HueXo2dG+zm/6a1XmqX74Ne/Ju9AuBp9we36SbDh6gUJqeiPyVfSD3uYjHSlxcH
	KP1Q==
Received: by 10.180.93.33 with SMTP id cr1mr26890151wib.8.1348640665831;
	Tue, 25 Sep 2012 23:24:25 -0700 (PDT)
Received: from debian.x201.phnet (39-233.197-178.cust.bluewin.ch.
	[178.197.233.39])
	by mx.google.com with ESMTPS id f10sm4875208wiy.9.2012.09.25.23.24.24
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 25 Sep 2012 23:24:25 -0700 (PDT)
Message-ID: <50629F93.6090103@gmail.com>
Date: Wed, 26 Sep 2012 08:24:19 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.7) Gecko/20120922 Icedove/10.0.7
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Bug#688799: grub-common: grub-mknetdir does not need to be run
	by root -- move out of sbin?
References: <20120925180646.4941.35599.reportbug@stylus.lair.fifthhorseman.net>
	<20120925220431.GE29365@riva.dynamic.greenend.org.uk>
	<20120925220613.GA14917@riva.dynamic.greenend.org.uk>
In-Reply-To: <20120925220613.GA14917@riva.dynamic.greenend.org.uk>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5B0976DBB659DEB2F4B33529"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.171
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
X-List-Received-Date: Wed, 26 Sep 2012 06:24:29 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5B0976DBB659DEB2F4B33529
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.09.2012 00:06, Colin Watson wrote:

> On Tue, Sep 25, 2012 at 11:04:31PM +0100, Colin Watson wrote:
>> It's a reasonable argument, yes.  If we do this, I think it should be
>> upstream, as in the following patch.  What do folks on grub-devel thin=
k?
>=20
> Oops, forgotten ChangeLog entry:
>=20
> 2012-09-25  Colin Watson  <cjwatson@ubuntu.com>
>=20
> 	* Makefile.util.def (grub-mknetdir): Move to $prefix/bin.
>=20

Go ahead.

>> =3D=3D=3D modified file 'Makefile.util.def'
>> --- Makefile.util.def	2012-09-22 20:19:58 +0000
>> +++ Makefile.util.def	2012-09-25 21:48:23 +0000
>> @@ -487,8 +487,8 @@ script =3D {
>>  };
>> =20
>>  script =3D {
>> -  mansection =3D 8;
>> -  installdir =3D sbin;
>> +  mansection =3D 1;
>> +  installdir =3D bin;
>>    name =3D grub-mknetdir;
>> =20
>>    common =3D util/grub-mknetdir.in;
>=20



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig5B0976DBB659DEB2F4B33529
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBin5MACgkQNak7dOguQgnL5gD/YYFNmvjINjN97AGS+6NGKT5U
zZBgqQGRdnUP1DVIArQBAJqLU1HL9XazmSqqN1XKf7kEl9FoE4GKBDmM3dtYmhnX
=pr6v
-----END PGP SIGNATURE-----

--------------enig5B0976DBB659DEB2F4B33529--

