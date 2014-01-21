Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5bmB-0004np-4i
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 08:53:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36802)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5bm1-0004mf-Dz
	for grub-devel@gnu.org; Tue, 21 Jan 2014 08:53:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5blt-0000LE-14
	for grub-devel@gnu.org; Tue, 21 Jan 2014 08:53:49 -0500
Received: from mail-ee0-x22b.google.com ([2a00:1450:4013:c00::22b]:41342)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5bls-0000L8-Pw
	for grub-devel@gnu.org; Tue, 21 Jan 2014 08:53:40 -0500
Received: by mail-ee0-f43.google.com with SMTP id c41so4098117eek.30
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 05:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=JsNJPTFu3SGRWN41PoRF0XJ6fMI+jiK4c8TBcNnudps=;
	b=sjPsYJEWb9LEIa5RmZj5H4M2gvDN9IrttIKitPI/7Ym/wWSxrHHvX2UMPwGumfEzvK
	V0QZhdQwTEcqn+9rSkgeuHfuLbfpBCmH1wrQOcyAJff/qHtDGnPb5xFiflh3UoPW79Vw
	19F1/w5v8mjsaLviTQ2jflVy811AapiUmBFgUaRoBrhFE+rIKZz5CSLUxvSpZqvY1q8P
	9Vz0S+Q90e2DsFXATGqzEJGgFeLUacRWg5ZaGqkmpXKRPirq4DvE7C/zKd9oU+e8P1uP
	BW47Nmf+zoiuVNoFrklrPy4hJ2IZ59zuVURumAzMwhd2/F5dGtZ0wwlGUeZRlura3/1U
	P/hg==
X-Received: by 10.14.193.132 with SMTP id k4mr23473949een.55.1390312419883;
	Tue, 21 Jan 2014 05:53:39 -0800 (PST)
Received: from [192.168.42.236] (132-236.197-178.cust.bluewin.ch.
	[178.197.236.132]) by mx.google.com with ESMTPSA id
	z49sm15059270eeo.10.2014.01.21.05.53.38 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 05:53:38 -0800 (PST)
Message-ID: <52DE7BE0.8090702@gmail.com>
Date: Tue, 21 Jan 2014 14:53:36 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add linuxefi module
References: <1390260488-18091-1-git-send-email-lkundrak@v3.sk>	<CAKCeAn_TnmttA=WZttFcpWgWprYK39YgEeRaRAHewm9p0FBg3g@mail.gmail.com>
	<20140121134357.GA11502@riva.ucam.org>
In-Reply-To: <20140121134357.GA11502@riva.ucam.org>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="SkgphFGF4ili7udoAJBxe0WHDdsAf4Cuj"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22b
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
X-List-Received-Date: Tue, 21 Jan 2014 13:53:58 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--SkgphFGF4ili7udoAJBxe0WHDdsAf4Cuj
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 21.01.2014 14:43, Colin Watson wrote:
> I would be inclined to say that linuxefi should be essentially an
> internal implementation detail, and that linux should forward to
> linuxefi if appropriate.=20
Current 32-bit protocol is very useful on platforms like coreboot.
Removing its use in GRUB combined with Linux devs like hpa who are
hostile to coreboot (and blocked introduction of 32-bit interface for
years until bowing to EFI), I fear that 32-bit entry point might become
unusable very quickly.
Speaking of quirk handling, when I asked about mjg details he was very
vague and details are important.



--SkgphFGF4ili7udoAJBxe0WHDdsAf4Cuj
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLee+AACgkQmBXlbbo5nOv/hQEAibYxGeIL4IyDk268CAiOj2Id
heIJu4P24fgKzUZi+SYA/Alwv7r8757hBGjFDDCviaJsoLDyzEoPDL+Kw4EN4ybF
=6PZg
-----END PGP SIGNATURE-----

--SkgphFGF4ili7udoAJBxe0WHDdsAf4Cuj--

