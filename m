Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfWK5-0001vm-8P
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 09:49:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39891)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfWJz-0001vf-Nc
	for grub-devel@gnu.org; Sun, 10 Nov 2013 09:49:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfWJt-0007CW-9e
	for grub-devel@gnu.org; Sun, 10 Nov 2013 09:49:03 -0500
Received: from mail-ee0-x232.google.com ([2a00:1450:4013:c00::232]:50804)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfWJt-0007CK-2I
	for grub-devel@gnu.org; Sun, 10 Nov 2013 09:48:57 -0500
Received: by mail-ee0-f50.google.com with SMTP id b45so1936976eek.9
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 06:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Lc0p2z7GztGN2N5sZDXq3fRyEx0JsIMwRYR6jJXXT0w=;
	b=vxPbAK+eRASmuF+uTI/e9BvXjSVwWFbYAXW3TB1hs6fpCQ+FJUh/tL1+QDoIp0hdU3
	Fh1uGpYxuppH/j6C4nqIh7GjYuEdT9Jdp2+Vp2TFbUBtbFcylZf4V8cIoTr1CUHr41Ef
	WdQ23K8XkerG4MGajMMcQg+jVtEvfSq8ajy+rkfMeP1BRXMsoAlw/fQNyeAPU1QAgJJQ
	N/6e2/8BYhLakptIvLh4DVt7c1S95+Okv2JvuYMx7qLc1xGMcMZCmmQDZHF1ZrFfoRDI
	UzDEJdsvPmrPjSi6c+1y6YSHuqs5dOEOkJwIjTSxyG8y/YjcPkh01/wCOZLHPxXHlQgM
	6KHQ==
X-Received: by 10.14.203.70 with SMTP id e46mr29318906eeo.33.1384094936174;
	Sun, 10 Nov 2013 06:48:56 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id m54sm41853955eex.2.2013.11.10.06.48.55
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 10 Nov 2013 06:48:55 -0800 (PST)
Message-ID: <527F9CD5.6050800@gmail.com>
Date: Sun, 10 Nov 2013 15:48:53 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] document GRUB_DISABLE_SUBMENU
References: <5276D8EA.6050305@gmail.com>
	<1383568994-3969-1-git-send-email-arvidjaar@gmail.com>
	<52779DFC.80107@gmail.com> <20131104182741.28ac7cc4@opensuse.site>
	<5277C6AB.5090808@gmail.com>
	<20131110172010.086e28cf@opensuse.site>
	<527F8BBC.4050203@gmail.com> <527F9151.6000906@zen.co.uk>
	<20131110183852.10035707@opensuse.site>
In-Reply-To: <20131110183852.10035707@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2OTJIDVUPDHLMFIISSVHF"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::232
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
X-List-Received-Date: Sun, 10 Nov 2013 14:49:08 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2OTJIDVUPDHLMFIISSVHF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.11.2013 15:38, Andrey Borzenkov wrote:
> =D0=92 Sun, 10 Nov 2013 13:59:45 +0000
> Barry Jackson <zen25000@zen.co.uk> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>
>> Is it not inconsistent to use  y/n for GRUB_DISABLE_SUBMENU when all=20
>> other variables accept true/false ?
>>
>=20
> GRUB_ENABLE_CRYPTODISK is y/n as well. Both were not officially
> documented up to now so I'm fine with changing it. Feel free to submit
> a patch :)
>=20
For cryptodisk we need backwards-ompatible acceptance. For
disable_submenu it's not necessary
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2OTJIDVUPDHLMFIISSVHF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ/nNUACgkQmBXlbbo5nOt3KwD9EN93XhDWOvf7mhnkQZ5n+fnL
mMmR+0ToYjf4sXV9Ge4BAJuNjnGlnDIRRRPoZHjBq98Gj/GavnLJi5EY4CazaTyD
=eMdm
-----END PGP SIGNATURE-----

------enig2OTJIDVUPDHLMFIISSVHF--

