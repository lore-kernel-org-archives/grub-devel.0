Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P77NH-0000Tv-8V
	for mharc-grub-devel@gnu.org; Sat, 16 Oct 2010 10:04:39 -0400
Received: from [140.186.70.92] (port=52294 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P77NE-0000SW-Hc
	for grub-devel@gnu.org; Sat, 16 Oct 2010 10:04:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P77ND-0003E9-Di
	for grub-devel@gnu.org; Sat, 16 Oct 2010 10:04:36 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:50744)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P77ND-0003Dz-8C
	for grub-devel@gnu.org; Sat, 16 Oct 2010 10:04:35 -0400
Received: by bwz19 with SMTP id 19so2536264bwz.0
	for <grub-devel@gnu.org>; Sat, 16 Oct 2010 07:04:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=O6CrU+RH8dkq/GfkOaSJO4X18BakNX7RU6oFonlKU2g=;
	b=B54ZOo47oIxqhRFl6h9e/4gA80dxMdqzn9Hivc7FJ3jusRxpf9/gJnE/6oytTLGdaV
	vgxyH5fuPimzzCbaWeBVJO9EO88LRWg9DGSIW6CCt8M+ibIm8PdJ1u7yFKZXtQajjWR2
	we4JgVUdSSM9RBBh/yq6As6+Au+eB6Il7lzlE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=q5mrcj4WYVfilG5dgdJohmgXCVWExGiS8awSKLu4KpdGXzHeATZL4JZf9Y9gnZySV8
	HxTovIX60V5b2tt0IPPvA3oJCEicPRb9PQLCDyxgsxrEjuw+NfvcmvbdmDb+ZKVMeiri
	wb30fc1GZW13YLM6RsYxmddxwNEQ5YQQIwtC8=
Received: by 10.204.60.82 with SMTP id o18mr2012105bkh.174.1287237872901;
	Sat, 16 Oct 2010 07:04:32 -0700 (PDT)
Received: from debian.bg45.phnet (52.83.63.81.cust.bluewin.ch [81.63.83.52])
	by mx.google.com with ESMTPS id x13sm14347803bki.12.2010.10.16.07.04.30
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 16 Oct 2010 07:04:31 -0700 (PDT)
Message-ID: <4CB9B0E7.3090009@gmail.com>
Date: Sat, 16 Oct 2010 16:04:23 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.12) Gecko/20100917 Icedove/3.0.8
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4C9B8003.4090003@gmail.com> <4CB3460B.4010409@gmail.com>
In-Reply-To: <4CB3460B.4010409@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8D79C1AD341956365E555A08"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Portable mktemp invocation?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 16 Oct 2010 14:04:37 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8D79C1AD341956365E555A08
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead for mainline
On 10/11/2010 07:14 PM, Gr=C3=A9goire Sutre wrote:
> This is a new version of the patch.  Changes with respect to the previo=
us
> version:
>
> - use double quotes (i.e. "${TMPDIR:-/tmp}/tmp.XXXXXXXXXX")
> - apply the same scheme to util/grub-mkrescue.in (intead of
> MKTEMP_TEMPLATE)
>
> Gr=C3=A9goire
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig8D79C1AD341956365E555A08
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAky5sO0ACgkQNak7dOguQglOZwD/Rr+jY15BkoQ89mTco059G81t
sC5dSc6EUYGbRhu1U+gBAJ9IbgIv1Yt4rPczQk8bHF9IF9PkH51E6/Caw9kb1oML
=6Diy
-----END PGP SIGNATURE-----

--------------enig8D79C1AD341956365E555A08--

