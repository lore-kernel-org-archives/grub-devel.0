Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UAG1q-0006bG-Gu
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2013 03:36:50 -0500
Received: from eggs.gnu.org ([208.118.235.92]:44860)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UAG1j-0006Sd-CA
	for grub-devel@gnu.org; Tue, 26 Feb 2013 03:36:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UAG1f-0002Hz-7f
	for grub-devel@gnu.org; Tue, 26 Feb 2013 03:36:43 -0500
Received: from mail-wi0-f181.google.com ([209.85.212.181]:50980)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UAG1e-0002Hk-WF
	for grub-devel@gnu.org; Tue, 26 Feb 2013 03:36:39 -0500
Received: by mail-wi0-f181.google.com with SMTP id hm6so4296800wib.8
	for <grub-devel@gnu.org>; Tue, 26 Feb 2013 00:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=s9xfri89J7PH3Fiunnf+K3SbOtJQrGV3HTz0pin9XD0=;
	b=dJxl21I3GF7ioOsDWsYCeo2DPuAG/xNHlSNDczjp4ne3eNVPPnwsQDtTMo4GCpc8pr
	TDGAVaQZ2GhOg6YU/WJ5BIWiVCrkmMTYT9uDnMOxVj7ehibkCQmZLyHKnFLHzuqMKKb8
	on+c3EG6u8ogAKO6HuWdm+Yr9ahNUl6rQocEiqMI4M5Lsp0TUayWStiugZ1DwfXO9Prq
	NpZJASgkJO5E8sf++2uRYrXYvLByi644O/HKEF1bjVfj3XO/b22lnJG7JdgCal+fF34O
	LIuTNkYcGHxBv3WFO2iKh5s+KooA1wNeuQQ6VrJiUWpA2msKoOy4GpNzh1f0pI9B27+3
	Vi1Q==
X-Received: by 10.180.74.228 with SMTP id x4mr17766221wiv.0.1361867798091;
	Tue, 26 Feb 2013 00:36:38 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id eo1sm19612810wib.8.2013.02.26.00.36.37
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 26 Feb 2013 00:36:37 -0800 (PST)
Message-ID: <512C7410.50306@gmail.com>
Date: Tue, 26 Feb 2013 09:36:32 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: I would like to contact with theming authors or to get commit
	rights and became responsible for grub2 theming.
References: <17687939.D05DH11mYN@icedphoenix>, <512B84A2.7030904@gmail.com>
	<BLU002-W36F4D27096971625E40FAAFDF30@phx.gbl>
In-Reply-To: <BLU002-W36F4D27096971625E40FAAFDF30@phx.gbl>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig60087FF3CDD98AAF54A00DFE"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.212.181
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
X-List-Received-Date: Tue, 26 Feb 2013 08:36:48 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig60087FF3CDD98AAF54A00DFE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.02.2013 23:35, Gerard Butler wrote:

> Can I be the official themer? I've already created a ton of grub themes=
=2E

Here we were speaking about code part, not theme itself. In order for
the theme to be accepted official it needs to adhere to very strict
liberty and copyright standards which i.a. excludes non-free fonts and
images. I think it would be better to have separate repository for
themes. If you want to create and maintain one, feel free to register a
project on savannah.

>=20
> Date: Mon, 25 Feb 2013 16:34:58 +0100
> From: phcoder@gmail.com
> To: grub-devel@gnu.org
> Subject: Re: I would like to contact with theming authors or to get
> commit rights and became responsible for grub2 theming.
>=20
> On 25.02.2013 14:07, Vladimir Testov wrote:
> =20
>> I would like to contact with the authors for discussing some ideas.
>>=20
>> Is there anyone responsible for this part of grub2?
>>=20
> =20
> Sorry, for delay. HDD failure has reduced my activity a lot (still got =
a
> pile of 2GiB of mostly useless lost+found files). I'll answer e-mails
> when I get to it.
> =20
>> Looks like messages and patches connected with grub2 theming are not b=
eeing=20
>> considered at all. At least I don't see any activity or reply from som=
eone=20
>> beeing responsible of grub2 theming. Andrey's patch wasn't commited to=
o (and I=20
>> find this patch adequate)
>>=20
>> Is there possibility to became responsible myself? (with commit rights=
 or smth=20
>> like that)
>>=20
>> There are a lot of things in grub2 theming waiting for being corrected=
, fixed=20
>> or updated. And I have many ideas to share.
>>=20
>> I wish to participate in developing. (maybe not only theming)
>>=20
>> :)
>>=20
> =20
> =20
> =20
>=20
>=20
> _______________________________________________ Grub-devel mailing list=

> Grub-devel@gnu.org https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enig60087FF3CDD98AAF54A00DFE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlEsdBAACgkQNak7dOguQgmAjgEAgJXpSyK+/sK7x/9d+jGTGEXv
ORbdjd2AnT+HQyC8ixMBAJyvm0LbaK/A/zpwaF5agGVi7H1LC/04iNVmwT02nWN9
=iHRX
-----END PGP SIGNATURE-----

--------------enig60087FF3CDD98AAF54A00DFE--

