Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nwx91-0003ci-Hd
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2010 08:35:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nwx8z-0003c7-MV
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:35:37 -0400
Received: from [140.186.70.92] (port=48666 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nwx8u-0003ZX-AT
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:35:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nwx8q-0006SX-H3
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:35:32 -0400
Received: from mail-fx0-f224.google.com ([209.85.220.224]:38415)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nwx8q-0006S3-C3
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:35:28 -0400
Received: by fxm24 with SMTP id 24so19063fxm.26
	for <grub-devel@gnu.org>; Wed, 31 Mar 2010 05:35:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=jcv95OUogQT4otKbcL5HHKnrg3f0qHTvP/xdimuK+Zk=;
	b=j06XCiJcjL1O8feWuBfw85vbl2lPlmZ7OeiP9Y8UbpOAulqzCLlVRwbduo58rXTrw6
	kDi/PQAzwGT4iloKJwNdy6UVYaqC3SjcpZduc0oKbItgHktD8TE2WgeelBUxIAfECznt
	7s5CwDgAVJiSNcmpJ4SPq8aKX+3ax1vb0qZ5o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=fNT8mQl1XtHe9Xdesx//RysjK00xN9x5mDvXAVTWJJV5SgxNyEnCMQhJIGfZTcEIFW
	bBt4rT30yOeOmolWpu5SwxLtVignJVr+nrfp1VRakp9/nQ1MhW4CBg0Pe6xLJT4mFjAn
	atZSh0pDQxfOSmRTbkmjPbXniwHEuiDgICv+Y=
Received: by 10.86.239.33 with SMTP id m33mr8858730fgh.31.1270038922297;
	Wed, 31 Mar 2010 05:35:22 -0700 (PDT)
Received: from debian.bg45.phnet (public-docking-hg-3-246.ethz.ch
	[129.132.246.246])
	by mx.google.com with ESMTPS id d4sm8553446fga.5.2010.03.31.05.35.20
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 31 Mar 2010 05:35:20 -0700 (PDT)
Message-ID: <4BB34181.6000808@gmail.com>
Date: Wed, 31 Mar 2010 14:35:13 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <g2wae3f58471003310527uca19e85bpe6ecd68239121789@mail.gmail.com>
In-Reply-To: <g2wae3f58471003310527uca19e85bpe6ecd68239121789@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3A36BBA522B9B75A9F32C749"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Disable grub2 from writing to HDD
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 31 Mar 2010 12:35:38 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3A36BBA522B9B75A9F32C749
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Casey McGinty wrote:
> Hi,
>
> I'm running a flash-based system w/ grub2. I do not want grub2 writing
> to my boot partition? How can I prevent the grubenv file from being
> written in any (and all) cases?
Just remove grubenv file. But I doubt a single (at most) write per boot
would wear your flash in its lifetime even if you reboot every 10 minutes=

> Thank you.
> Casey McGinty
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig3A36BBA522B9B75A9F32C749
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuzQYcACgkQNak7dOguQgld3AD9GBENXYzhaE1GFuvO8+SLDjLW
MyCQJwbYu2unvv/9xtQA/jOLP83PtOHGXv531cl+ALx17+62brN4r7X5cU1A+U46
=h16Z
-----END PGP SIGNATURE-----

--------------enig3A36BBA522B9B75A9F32C749--


