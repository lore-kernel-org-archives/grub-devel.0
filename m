Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVp5t-0005UH-19
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 16:50:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46525)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VVp5m-0005TC-FB
	for grub-devel@gnu.org; Mon, 14 Oct 2013 16:50:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VVp5h-0007nX-Vi
	for grub-devel@gnu.org; Mon, 14 Oct 2013 16:50:18 -0400
Received: from mail-ee0-x22a.google.com ([2a00:1450:4013:c00::22a]:38679)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VVp5h-0007nO-O7
	for grub-devel@gnu.org; Mon, 14 Oct 2013 16:50:13 -0400
Received: by mail-ee0-f42.google.com with SMTP id b45so3668932eek.15
	for <grub-devel@gnu.org>; Mon, 14 Oct 2013 13:50:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=JO9iTLVcro0rFbwsOUBGiLg5fidFOk9gDPOSRSFC+wo=;
	b=EcOMPeJWWQIbwLZRbvjS4/NvUdInl9bQ2Ryghs2eKxpw77mx2x6fejYDA5N62v+Vwy
	CLl8nSKwTnHt0m0D9h0cZSf2h+8TBgcJ01kSGMeN31QmMWbm1qPJxzzBthqJSqhp2Imw
	bSO9AmGIspn9wxjsrZLiMDDOtYKPdtM3PppqAxAYqJGgAboZXu3DHb1TULCbzlbuYLCR
	Zs5GySkQfAshMgaS0zCb8LJLl8R3M9lritfPivLfjsuDXHGfK2VZwLm68veYiw7Etr3X
	mYKUf2lUwjT/47bWq7FXzo4W8WkQnEQiKoKfzJz6HtqmEKKuHKMPI+u/CIsD705fXJfV
	f4JQ==
X-Received: by 10.14.37.4 with SMTP id x4mr59608720eea.16.1381783812404;
	Mon, 14 Oct 2013 13:50:12 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	l49sm73625712eeo.12.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 14 Oct 2013 13:50:11 -0700 (PDT)
Message-ID: <525C5902.3050104@gmail.com>
Date: Mon, 14 Oct 2013 22:50:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: booting btrfs
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<04468BB2-5F2D-47BA-8CFC-7C5604FBE315@colorremedies.com>
In-Reply-To: <04468BB2-5F2D-47BA-8CFC-7C5604FBE315@colorremedies.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2EQPSHPSRULCURLAFNCCG"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22a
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
X-List-Received-Date: Mon, 14 Oct 2013 20:50:23 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2EQPSHPSRULCURLAFNCCG
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 14.10.2013 22:45, Chris Murphy wrote:
>=20
> On Oct 14, 2013, at 1:29 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko=
 <phcoder@gmail.com> wrote:
>=20
>>> So it seems that GRUB is using relative pathnames to the default subv=
olume.
>> This is not intentional. When this part of code was written there was =
no
>> set-default available at all so this couldn't be tested and I simply
>> followed the specification. It told to take root_tree and
>> root_dir_objectid from superblock then go to "default" directory. What=

>> of this needs to be changed? Just remove "default" and make it part of=

>> path? We would need to change grub-mkrelpath to match runtime behaviou=
r.
>> Is there a way to detect that mountinfo gives garbage and somehow get
>> where the real root points?
>=20
> Here's the response. It seems similar but not identical to what you des=
cribed above.
>=20
> http://www.mail-archive.com/linux-btrfs@vger.kernel.org/msg27955.html
>=20
I don't see what is the difference between that and what GRUB currently
does. Will look tomorrow morning.
>=20
> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2EQPSHPSRULCURLAFNCCG
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJcWQIACgkQNak7dOguQgn6yQD/fCm/wUbCRKHT/XyJpFMezF79
+opSX0UR4bLRjVeYG5AA/1gdeHcEdDbNxa/O76sdSdTNqO/9Xt2IDg/Erf1q6OfZ
=xI0N
-----END PGP SIGNATURE-----

------enig2EQPSHPSRULCURLAFNCCG--

