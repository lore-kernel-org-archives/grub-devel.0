Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYes3-0000fr-Dq
	for mharc-grub-devel@gnu.org; Wed, 24 Feb 2016 14:13:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40800)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aYes1-0000fi-K7
	for grub-devel@gnu.org; Wed, 24 Feb 2016 14:13:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aYes0-0006LO-Mh
	for grub-devel@gnu.org; Wed, 24 Feb 2016 14:13:09 -0500
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:33962)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aYes0-0006LI-Fw
	for grub-devel@gnu.org; Wed, 24 Feb 2016 14:13:08 -0500
Received: by mail-wm0-x231.google.com with SMTP id b205so2619170wmb.1
	for <grub-devel@gnu.org>; Wed, 24 Feb 2016 11:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=RFex89liqygCai0DmBF0nB/hNlqB+bNyk5ZyvpGcpbI=;
	b=XaxAPgStdfERX4ZVemCdx4uaB0253czwF05emimY5CWq9BizrRkvmU3RqZ1CweX+O+
	hdBepojQE7XNOjFv3uKnr52y9qFIBhHA+JPdVfqBsQaac2Ln7Lvwo9vJrNz5qyH3+0or
	O73NZAv66nTbhChN6VOiTyGCFANbehrw6K1nsjyJOIFAnA/K42POZnb6Wnfvw+Q/RBpo
	fTvpcSdP57IPDMzmyGgX6MoAGm0kY3id+9tZ7colBSXDSlOyoB9L5QdBRs2otFNicCCJ
	xr+QdVzGeLrxaWmNyarWyQT1skHefBl88RQgUWtHyWgo/jFT+BaNHmTdwD0seea4ZWBR
	zdIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type;
	bh=RFex89liqygCai0DmBF0nB/hNlqB+bNyk5ZyvpGcpbI=;
	b=jAX1gQiNWujQRoTVxYKJrT0PX2H7YRh7sHlrayd0RCO/sUYmdwUkWOzG579ONM+AM4
	tDaEFdWdnP5PK7rhhid8SMUTVnzkg+kpVVg+tgI9A+TrLzImDhMc7ZF9dKQKdfYpCoYp
	y3v6F+6EDwwD6VUyMLfBT6pkiLQLvOaMGVqsOeQSVqh9OlxZq8MLyT046cOz8YI05eRM
	NuZWTl+D+A2h//1u6BekUDr/BEbsbqf1xi/+dRAR4E5CKlCK0gBdaMYUrLRYA9bZlitp
	lkulVGxph+/xSDiWJ9XjtHGO/DIlrfErHXeCZmUuNN7qtBCq07QxoVSwds4mkqB/mkPC
	N/Lg==
X-Gm-Message-State: AG10YORUS/T9eDfA78Q8YKqSG5N5yAOz+kn7+1sPJkKXuWGQIYVuKZ2t+cRBLGgVTbR/SQ==
X-Received: by 10.194.94.40 with SMTP id cz8mr40648112wjb.17.1456341187793;
	Wed, 24 Feb 2016 11:13:07 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:a2a8:cdff:fe64:b3b5?
	([2620:0:105f:fd00:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	xx3sm4339479wjc.32.2016.02.24.11.13.06 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 24 Feb 2016 11:13:06 -0800 (PST)
Subject: Re: aarch64 clang build failure
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <56CDF57C.3080803@gmail.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56CE00BA.3070503@gmail.com>
Date: Wed, 24 Feb 2016 20:12:58 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.6.0
MIME-Version: 1.0
In-Reply-To: <56CDF57C.3080803@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="b7neRX5j7BP0FPp09CoSoMrrlCvdtWJ1K"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Wed, 24 Feb 2016 19:13:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--b7neRX5j7BP0FPp09CoSoMrrlCvdtWJ1K
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


On 24.02.2016 19:25, Andrei Borzenkov wrote:
> TARGET_OBJ2ELF=3D sh genmod.sh moddep.lst disk.module
> build-grub-module-verifier disk.mod
> build-grub-module-verifier: error: unsupported relocation 0x10d.
>=20
https://llvm.org/bugs/show_bug.cgi?id=3D26030


--b7neRX5j7BP0FPp09CoSoMrrlCvdtWJ1K
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlbOALsACgkQmBXlbbo5nOtwJAD/TilSjUeNEeY64jiSeLwW8y4q
alqzLP2ZlHcYLEZzpG4BAIz7oopuMGMTV7ZeCdQfYRBWW5Z60rtn92OBH4GAgmxC
=gWVv
-----END PGP SIGNATURE-----

--b7neRX5j7BP0FPp09CoSoMrrlCvdtWJ1K--

