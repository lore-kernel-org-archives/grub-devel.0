Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqN9d-0003PG-Ar
	for mharc-grub-devel@gnu.org; Thu, 07 May 2015 10:52:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48839)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqN9a-0003H7-6y
	for grub-devel@gnu.org; Thu, 07 May 2015 10:51:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqN9S-0006hz-N6
	for grub-devel@gnu.org; Thu, 07 May 2015 10:51:58 -0400
Received: from mail-wg0-x232.google.com ([2a00:1450:400c:c00::232]:34937)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqN9S-0006ht-HH
	for grub-devel@gnu.org; Thu, 07 May 2015 10:51:50 -0400
Received: by wgyo15 with SMTP id o15so46182961wgy.2
	for <grub-devel@gnu.org>; Thu, 07 May 2015 07:51:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=KyyeMnr28l+wnWz3/GnyO9Y0UOPNKzqdYN4s4z1YyCU=;
	b=wfPdcf26F7wwPh1vdfpaSCculY52oCanOmK+DkwPgxE8DLV88AovErceWXGRp0nr5X
	LUBiWFvc8bObGwUqNWP78fp5YtTdqF9pZlEB8QgLXa+a1ofTnszeo0D+6XPW2W+iIw4N
	Af5MWwh4N0Rp9eqCrJFWvsHT5FLoY53ZWIODvuBxpOdW5sdyNZ/XTrk6VFQ+bfcwTmrl
	Y6s5kC1xhF3Hi0LAZ/r3FRwx1tmE4q/2VWbnC3NafqPOFr+QX4e8fFAwFtjpNb1h3EJx
	quEVzTk7X2fQ2ltDVr5E9T5ifKM8+suyIruEg4pFNscQY00KNot/sHa/c4iasYBux9sR
	KLKA==
X-Received: by 10.194.63.9 with SMTP id c9mr8008160wjs.143.1431010307426;
	Thu, 07 May 2015 07:51:47 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id kc4sm3839642wjc.2.2015.05.07.07.51.46
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 07 May 2015 07:51:46 -0700 (PDT)
Message-ID: <554B7C02.3000605@gmail.com>
Date: Thu, 07 May 2015 16:51:46 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.6.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2] F2FS support
References: <1427185140-41120-1-git-send-email-jaegeuk@kernel.org>	<20150403224908.GB25673@jaegeuk-mac02.mot.com>
	<20150502201545.1ac3fead@opensuse.site>
In-Reply-To: <20150502201545.1ac3fead@opensuse.site>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="RuCpMjR2VkHdL0krjWHtF0903kcAqOd5I"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::232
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
X-List-Received-Date: Thu, 07 May 2015 14:51:59 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--RuCpMjR2VkHdL0krjWHtF0903kcAqOd5I
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


>   grub_uint8_t *addr;
>=20
>   byte =3D nr >> 3;
> #ifdef WORDS_BIGENDIAN
#ifdef GRUB_CPU_WORDS_BIGENDIAN actually
Also in general it's very good idea to check on big-endian machines.

We don't add __ prefix to function names.



--RuCpMjR2VkHdL0krjWHtF0903kcAqOd5I
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlVLfAIACgkQmBXlbbo5nOs6gwEAgHyftxOv6SurgYBcKptKYPBf
fXU/n94hDKW/DHdyYjAA/3UYCcG2SWU/5/cg/xHHuX0v7++KCWVf7hhsIYN18Jcu
=0Xp0
-----END PGP SIGNATURE-----

--RuCpMjR2VkHdL0krjWHtF0903kcAqOd5I--

