Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U2d1B-0006b2-QQ
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2013 02:32:37 -0500
Received: from eggs.gnu.org ([208.118.235.92]:60051)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U2d18-0006af-5F
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:32:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U2d16-0005fL-3w
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:32:34 -0500
Received: from mail-bk0-f52.google.com ([209.85.214.52]:37153)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U2d15-0005ek-SF
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:32:32 -0500
Received: by mail-bk0-f52.google.com with SMTP id jk13so3103782bkc.39
	for <grub-devel@gnu.org>; Mon, 04 Feb 2013 23:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=JoWK32tFLCJS/mrEPzQblg1dfStg1Ylaruyn55kMp3Y=;
	b=gntrSVPaG5m6bPDGWVqPZrJn26LI7eiVANmJZwe2E072T/roVljjZhqmsctLPwnBRT
	QQo+VKoSDG4XDOmiKjXWND/+H7dIFVTMJJnTgCzqTxMkRrXzLvlm9SqrUGjaDeREgB21
	x0HhXu2jgCReiaakyhTdkAjKjnaHyld+FLapucliC7XSK1GE5An1x4ms/VJCuy3F6sa1
	w5oTa3IWUUybWU7WvxcoWEDzPLr1G83CEBnLYtFL/i0b6wKvMs6UW0wV9M6jPl8mHxr5
	Z2gF3Mr59cxrVdSkrvpdvkCurI/8Cs91v24QrszmgU+OQmuhdPraOsvX4QkSCK/7TI0N
	HRXw==
X-Received: by 10.205.129.16 with SMTP id hg16mr6336753bkc.11.1360049550849;
	Mon, 04 Feb 2013 23:32:30 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id hc16sm6006768bkc.2.2013.02.04.23.32.29
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 04 Feb 2013 23:32:30 -0800 (PST)
Message-ID: <5110B58C.7080708@gmail.com>
Date: Tue, 05 Feb 2013 08:32:28 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Console Resolution with GRUB2
References: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
	<5110AAE4.2040302@gmail.com>
	<7f2421a7-875f-4289-8b7d-901c887372f3@email.android.com>
In-Reply-To: <7f2421a7-875f-4289-8b7d-901c887372f3@email.android.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB01F7960CCB891C05FC86A43"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.214.52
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
X-List-Received-Date: Tue, 05 Feb 2013 07:32:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB01F7960CCB891C05FC86A43
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.02.2013 08:29, David J. J. Ring, Jr. wrote:

> Can a line be included in default /etc/default/grub to automatically im=
pliment this in the next release of GRUB2?
>=20
> It would help many.
>=20

I don't see what you mean? Do you mean to change the defaults? This
sounds more like downstream issue.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigB01F7960CCB891C05FC86A43
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlEQtYwACgkQNak7dOguQgmHLwD+NrhVHYemNtZz5oUoHlhmU5/Q
UmJdSYJfOHM7u+zQag4BAIdKe4AoDHecVODjxFxIKWq2gmSoaTrSEbbs+BREB37c
=V7TW
-----END PGP SIGNATURE-----

--------------enigB01F7960CCB891C05FC86A43--

