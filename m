Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SnQzw-00049B-Ao
	for mharc-grub-devel@gnu.org; Sat, 07 Jul 2012 05:08:16 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35839)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SnQzt-00048f-Bs
	for grub-devel@gnu.org; Sat, 07 Jul 2012 05:08:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SnQzr-0003Tu-J6
	for grub-devel@gnu.org; Sat, 07 Jul 2012 05:08:12 -0400
Received: from mail-wi0-f169.google.com ([209.85.212.169]:49464)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SnQzr-0003To-AN
	for grub-devel@gnu.org; Sat, 07 Jul 2012 05:08:11 -0400
Received: by wibhm2 with SMTP id hm2so1154846wib.0
	for <grub-devel@gnu.org>; Sat, 07 Jul 2012 02:08:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=Opc/kSiazDsWB++e51KoodAU5lbnQHUx0wKmAS0RUmQ=;
	b=Fr6AlrxPk/76F+zJ93oKUGOKi0Tdi7rnrTqV2KF3+AISQAjJsMibpvx8P9Sia/kE2j
	0Eo3jhMn5jbTrDJyLFfeSlQauQPJa4LIs8/kFyHQEPGQ23JmMPiRtJeNNoGmq43CDi0p
	Arh+iROwGrFuqEw020yEaJuz/N5x/wAkFe80iE2qTyzgzBnE7kK/+1znESZwE4kneyTq
	ea+0UEMIllaKpfVrf2d+QhCCkpyZUuRH3xydXY4tBV5vVk84LeHSHmQc+AC5acPY6qnd
	YcS+Qn7/1DBWgsMiBUS11ue0IccgqYk0Szd9ZJaC+DVmv6YeX6Y226UB/11oTda/QYB1
	QLUA==
Received: by 10.180.86.226 with SMTP id s2mr14034699wiz.9.1341652089432;
	Sat, 07 Jul 2012 02:08:09 -0700 (PDT)
Received: from debian.x201.phnet (27-233.197-178.cust.bluewin.ch.
	[178.197.233.27])
	by mx.google.com with ESMTPS id w10sm15849382wix.9.2012.07.07.02.08.08
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 07 Jul 2012 02:08:09 -0700 (PDT)
Message-ID: <4FF7FC77.3050201@gmail.com>
Date: Sat, 07 Jul 2012 11:08:07 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.5) Gecko/20120624 Icedove/10.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re:
References: <CAPnd6cOApcmS1Xkn21jCCN87HdJnDtsXR8yca-DT0LbFH+Of6Q@mail.gmail.com>
In-Reply-To: <CAPnd6cOApcmS1Xkn21jCCN87HdJnDtsXR8yca-DT0LbFH+Of6Q@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCF59A9542E85457D7F41ABB4"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.169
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
X-List-Received-Date: Sat, 07 Jul 2012 09:08:14 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCF59A9542E85457D7F41ABB4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.07.2012 18:57, Pablo Trujillo wrote:

> Hi all,
>=20
> I've no idea if this is posible with grub, i hope you can help me:
>=20
> I need to parse tha output from the command lspci and take some
> considerations to boot diferents kernels
>=20
> it is posible to get something similar to grep or wak in grub?

Yes, it is. Write a patch.



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigCF59A9542E85457D7F41ABB4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/3/HcACgkQNak7dOguQgmGsAD/T6Dbt0iT/B/lfiHcxY3KVc+m
3qrdSX3a5y0vd2eTbzkA/jcIIzbR7TuEVOSzgsOjGIVAnx2FN4v6sdZDR03nvBuu
=90nV
-----END PGP SIGNATURE-----

--------------enigCF59A9542E85457D7F41ABB4--

