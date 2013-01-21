Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tx5VT-0002Ex-Tq
	for mharc-grub-devel@gnu.org; Sun, 20 Jan 2013 19:44:59 -0500
Received: from eggs.gnu.org ([208.118.235.92]:35091)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tx5VR-0002Dx-20
	for grub-devel@gnu.org; Sun, 20 Jan 2013 19:44:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tx5VP-0002k7-3E
	for grub-devel@gnu.org; Sun, 20 Jan 2013 19:44:56 -0500
Received: from mail-ea0-f179.google.com ([209.85.215.179]:61162)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tx5VO-0002jm-Qy
	for grub-devel@gnu.org; Sun, 20 Jan 2013 19:44:55 -0500
Received: by mail-ea0-f179.google.com with SMTP id d12so1409809eaa.38
	for <grub-devel@gnu.org>; Sun, 20 Jan 2013 16:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=QvL1HePbAeuZ2dYVeBlii1zDafruEmotTu2qT7+DzIY=;
	b=J/vekDGnlL74SbxShPKKW1Uf1JJEpM3OkrIMf7MAgQ2tYWDBBYGy7gtgdguKiASngC
	8+lFqBMUXa47aiR6Lic+Ts62KFDuRYBkq5rzkdfMfTe/8C2EMhuuW21V+fOL0WpDTnGt
	JwsnJvIPTfFpYCiuEAiWGqPp48gHWn1Tjb6t0Tx13jweJtYp/dOq9f5Se5v3ls+Ml1ER
	A5PYf7l9kocs1hul/NyYp+KHWCdwfuOpR6Oa38UVkuGoiBIsFU6zzinRQ2pdKy5A5b8/
	+0XYqep/ROtIYNjO6dGDRz09LtT1daWES9WEGnqYMHEIRNQ6rBkLnZbCFujMnNhL6oZe
	kh5Q==
X-Received: by 10.14.224.8 with SMTP id w8mr48421486eep.18.1358729093861;
	Sun, 20 Jan 2013 16:44:53 -0800 (PST)
Received: from debian.x201.phnet (130-164.78-83.cust.bluewin.ch.
	[83.78.164.130])
	by mx.google.com with ESMTPS id f6sm19887568eeo.7.2013.01.20.16.44.52
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 20 Jan 2013 16:44:53 -0800 (PST)
Message-ID: <50FC8F82.8090802@gmail.com>
Date: Mon, 21 Jan 2013 01:44:50 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Remove nested functions from filesystem directory
	iterators
References: <20130121002626.GA4066@riva.dynamic.greenend.org.uk>
In-Reply-To: <20130121002626.GA4066@riva.dynamic.greenend.org.uk>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC6C3A930222D9D8961BBA32F"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.215.179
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
X-List-Received-Date: Mon, 21 Jan 2013 00:44:58 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC6C3A930222D9D8961BBA32F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead.
On 21.01.2013 01:26, Colin Watson wrote:

> Part six.  This increases the size of the uncompressed kernel a bit
> (though by less than was gained from un-nesting device iterators), but
> it seems to still decrease the size of typical compressed core images.
>=20
> This is the biggest remaining single patch in this set.  Disk/file read=

> hooks still need to be un-nested, but that's less complex, and then I
> believe it's just a collection of little bits and pieces.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigC6C3A930222D9D8961BBA32F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF0EAREKAAYFAlD8j4IACgkQNak7dOguQgn3XAD+LWV28BMsl+gJzvJXnrPxipca
9wouP/Rx8GqMpG2xfsUA+OosTZGMbpBkqa9WrOlZwpZ2JZn/69PFbhs2/oReZOc=
=GVZm
-----END PGP SIGNATURE-----

--------------enigC6C3A930222D9D8961BBA32F--

