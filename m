Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VknLI-0003Yr-GX
	for mharc-grub-devel@gnu.org; Sun, 24 Nov 2013 23:00:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44792)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VknL8-0003Ts-A9
	for grub-devel@gnu.org; Sun, 24 Nov 2013 23:00:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VknKz-0002JW-TH
	for grub-devel@gnu.org; Sun, 24 Nov 2013 23:00:02 -0500
Received: from mail-wi0-x22b.google.com ([2a00:1450:400c:c05::22b]:52042)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VknKz-0002JI-Lx
	for grub-devel@gnu.org; Sun, 24 Nov 2013 22:59:53 -0500
Received: by mail-wi0-f171.google.com with SMTP id ca18so2978327wib.4
	for <grub-devel@gnu.org>; Sun, 24 Nov 2013 19:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=jkqj5knlP85BATDw5lCCNfScFQjAEy17c2AVJ9PZgdI=;
	b=JLGWvfuGBEW0jM/hlNKBYgv8FeJ7ZqgBpDAO4yGZ4eFczhEfpp6vQnK3eLIowev2Jq
	tqSlA9dZnKwYSJ0TbJ5QcnWnpwA95PM9qWKT68eedQvRhoibcAkBj8wZ+GxuJnH5u/N+
	6UtI8ET+PI4aMeqTZsb7Xn6HaxS/Y50O3khsM5M+WydJmc1+IfD4iTOntjGY/59DFyIr
	Xd2ZwxorvV5j5cTMARVVVQQ8lrpPmZxgHhj8UirHNewO6znvpI+m1jJZcAM4RWXgh77I
	R2I7RLtCRmk7KqzS0wLoZoH2bBV2mcpoT/V7cEMQCDw5q63hMSjo8lPqfYqKNmjA2rTY
	IJMA==
X-Received: by 10.180.74.52 with SMTP id q20mr12016753wiv.60.1385351992412;
	Sun, 24 Nov 2013 19:59:52 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id a19sm44285450wib.1.2013.11.24.19.59.51
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 24 Nov 2013 19:59:51 -0800 (PST)
Message-ID: <5292CB2F.2050500@gmail.com>
Date: Mon, 25 Nov 2013 04:59:43 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Explicitly check for linking format to use for efiemu64
	module
References: <CAPSTsksxNk2Rz5EKHuDH3vZK1GT=WibQPjrc8GV-Anc2pu_h4g@mail.gmail.com>
	<1385313664-5982-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1385313664-5982-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2VBRSVDGOECCJDUTASWDX"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22b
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
X-List-Received-Date: Mon, 25 Nov 2013 04:00:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2VBRSVDGOECCJDUTASWDX
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 24.11.2013 18:21, Andrey Borzenkov wrote:
> +    for format in -melf_x86_64 -melf_x86_64_fbsd -melf_x86_64_obsd -me=
lf_x86_64_haiku -mx86_64pe -arch,x86_64; do
Remove x86_64pe. We skip it in first check as well since we have no
converter for 64-bit windows binaries and the format is name i386pep,
not x86_64pe
> +      CFLAGS=3D"-m64 -nostdlib -O2 -mcmodel=3Dlarge -mno-red-zone"
> +      LDFLAGS=3D"-m64 -Wl,$format -nostdlib"
It should be -nostdlib -static. (see my other thread)


------enig2VBRSVDGOECCJDUTASWDX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKSyzYACgkQmBXlbbo5nOtQzAEAjU6pSaqknMAEFQp1yqJmvMCO
Jjt5RoyhOFS9FgAiVRcA/jFv0mukI62QI+SxOzOKwwF2Jc+2/nhItMNhs9sc9FCI
=rkaZ
-----END PGP SIGNATURE-----

------enig2VBRSVDGOECCJDUTASWDX--

