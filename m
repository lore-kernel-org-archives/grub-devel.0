Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VEh5t-0005wJ-IS
	for mharc-grub-devel@gnu.org; Wed, 28 Aug 2013 10:51:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59454)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VEh5l-0005uZ-OL
	for grub-devel@gnu.org; Wed, 28 Aug 2013 10:51:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VEh5f-0002b8-SK
	for grub-devel@gnu.org; Wed, 28 Aug 2013 10:51:29 -0400
Received: from mail-ee0-f48.google.com ([74.125.83.48]:43022)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VEh5f-0002az-Ls
	for grub-devel@gnu.org; Wed, 28 Aug 2013 10:51:23 -0400
Received: by mail-ee0-f48.google.com with SMTP id l10so2987436eei.21
	for <grub-devel@gnu.org>; Wed, 28 Aug 2013 07:51:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=LjwHqyH209YPINdMSMHrTf2jI8PWLFoG15a0Byb8Rv4=;
	b=j78jnq6mEJILjlSm1ZfwaRGtBMX2cS+jKVl7sl6JirFeMUrs1GT5OA9SniS4J0sckk
	j/8jIzmVZFIedrRQS+Qdgh6UWMmsvdV9Uiusso2oqCKNxJZqIYwxYtiHmyMxZnpzJNYo
	b4rolF9R3YS/5/f6EEtTH3+iHirPOWJsLk3eBVvBInhaSnVj5NU9UUfbUAqO2ZIiNpb1
	aIYOLTZXwiYgxmp8rdNCkzuf3QG5hdnwLYkzk5BiT649KKndzAPOuMlmoHaYIyF//bAV
	5GvHryLq9o3GFJkgNqndn0foySTMEq7RZEQ7ygFXujtuclAdqcKfn9kSbUc0O8mC1nL8
	J/cQ==
X-Received: by 10.14.198.72 with SMTP id u48mr3774720een.55.1377701467818;
	Wed, 28 Aug 2013 07:51:07 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id t6sm38023232eel.12.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 28 Aug 2013 07:51:07 -0700 (PDT)
Message-ID: <521E0E54.6000703@gmail.com>
Date: Wed, 28 Aug 2013 16:51:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: GRUB_CRYPTODISK_ENABLE undocumented
References: <20130329164335.6d89ab0a@opensuse.site>
	<CAOx4COUHBGsbPx0nC7B1HK20TZvn6FmNp-=2FJb4Y6xOkDy86A@mail.gmail.com>
In-Reply-To: <CAOx4COUHBGsbPx0nC7B1HK20TZvn6FmNp-=2FJb4Y6xOkDy86A@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2BCWRSFQFVNXHWTATRESB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.48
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
X-List-Received-Date: Wed, 28 Aug 2013 14:51:35 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2BCWRSFQFVNXHWTATRESB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.08.2013 09:05, Michael Chang wrote:
> Hi Andrey,
>=20
> 2013/3/29 Andrey Borzenkov <arvidjaar@gmail.com>:
>> Is it intentional? I hit it when testing grub on encrypted partition.
>> When no, I'll submit a patch.
>=20
> Do you have any progress on this? Besides document it, IMHO why not we
> consider to remove it or make it default enable to receive more
> testing from downstream ? Is there any consequence to enable it or
> because it's not officially supported yet?
>=20
This option authorizes GRUB to ask user for password and wait until the
password is supplied which can break unattended and remote boot. Think
of theme in /usr. With the option disabled GRUB would simply skip theme
and boot successfully. But with this option enabled it will wait for
password until user supplies it or presses ESC.
> Even if it's immature, more testing is welcome to get all bugs sorted
> and resolved.
>=20
> Thanks,
> Michael
>=20
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2BCWRSFQFVNXHWTATRESB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlIeDloACgkQNak7dOguQglDJQD/XRFWrtRwYSpmGspuCWOTxdlk
uwphczt7vBGtw6xBv9IA/i5StOoiRqihddO2SBG3GQksRgMyGSuTEZVgGfDLaPte
=jqbh
-----END PGP SIGNATURE-----

------enig2BCWRSFQFVNXHWTATRESB--

