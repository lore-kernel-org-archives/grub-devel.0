Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vll0W-0002c0-ID
	for mharc-grub-devel@gnu.org; Wed, 27 Nov 2013 14:42:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37240)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vll0O-0002bN-Vd
	for grub-devel@gnu.org; Wed, 27 Nov 2013 14:42:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vll0J-000146-Fe
	for grub-devel@gnu.org; Wed, 27 Nov 2013 14:42:36 -0500
Received: from mail-ea0-x231.google.com ([2a00:1450:4013:c01::231]:36722)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vll0J-00013y-92
	for grub-devel@gnu.org; Wed, 27 Nov 2013 14:42:31 -0500
Received: by mail-ea0-f177.google.com with SMTP id n15so4991311ead.8
	for <grub-devel@gnu.org>; Wed, 27 Nov 2013 11:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ENz+h4yQxcJnoC6dc90HRG3uVHAmD1DrHM9L4B62ccI=;
	b=bABGr/dYhBcY6RpYmxXIU//fyGUfa4qV5UGYL9W6tNqQqtBpb2yDnEdzFMq5J0dL0R
	H5MBaHVxm25CWqZkRISjOgi4DxyXN4ARKM8znsw5uyqlH/oeXyUR/CL/Ky9hF+tBGBJ5
	49elh9nZAqfZQSjbJucOYDNFimkk99n9uP2Li8+HW1u3leVi1Xab6/fuQh1HKNfb4kpO
	C/070Pg7nxxDqRezXp0Wyt8/23YbfsC/vPF2sLrJrySPr6XzsuNgKWCokqD/ZoBo8FyM
	qderZqThHIix6aqdHkVqV/sIQMdTK6ClTR3kmqM52N+ElQpGvZe14gD6vyLlTu9j8eJc
	4nzg==
X-Received: by 10.15.23.206 with SMTP id h54mr45700418eeu.17.1385581350345;
	Wed, 27 Nov 2013 11:42:30 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id o1sm22648047eea.10.2013.11.27.11.42.27
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 27 Nov 2013 11:42:28 -0800 (PST)
Message-ID: <52964B24.6050808@gmail.com>
Date: Wed, 27 Nov 2013 20:42:28 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Loading OS/X 10.7 by grub x86_64-efi fails
References: <20130509223205.2ce91646@opensuse.site>
	<518CE5A2.3060500@gmail.com>
	<20131127222630.404b1ca2@opensuse.site> <52963A9A.70501@gmail.com>
	<011AB731-4704-4B1E-AB91-EE6D0F65F804@colorremedies.com>
In-Reply-To: <011AB731-4704-4B1E-AB91-EE6D0F65F804@colorremedies.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2WETQMHHHUJVOLQQDHXPE"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::231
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
X-List-Received-Date: Wed, 27 Nov 2013 19:42:42 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2WETQMHHHUJVOLQQDHXPE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.11.2013 20:38, Chris Murphy wrote:
>=20
> On Nov 27, 2013, at 11:31 AM, Vladimir '=CF=86-coder/phcoder' Serbinenk=
o <phcoder@gmail.com> wrote:
>=20
>> On 27.11.2013 19:26, Andrey Borzenkov wrote:
>>>
>>> Any progress on it?
>> What is the exact panic message?
>=20
> http://savannah.gnu.org/bugs/?39460
>=20
Ok, that's helpful. I forgot about it. I'll look into it this weekend.
>=20
> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2WETQMHHHUJVOLQQDHXPE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKWSyQACgkQmBXlbbo5nOvmwQEAi9gL5i56oxKuiWtJX4e3vPmi
KOBFnArhX9Soi74R0coBAKQhxDqSEv9V+927KqoHgUYQJv/6Ii8hoVW0wXkPwvac
=mqFg
-----END PGP SIGNATURE-----

------enig2WETQMHHHUJVOLQQDHXPE--

