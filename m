Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXGrb-0003vJ-U6
	for mharc-grub-devel@gnu.org; Mon, 07 Apr 2014 17:13:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40428)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXGrU-0003uF-9K
	for grub-devel@gnu.org; Mon, 07 Apr 2014 17:13:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXGrO-0004JN-JG
	for grub-devel@gnu.org; Mon, 07 Apr 2014 17:13:48 -0400
Received: from mail-we0-x229.google.com ([2a00:1450:400c:c03::229]:39641)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXGrO-0004JD-C7
	for grub-devel@gnu.org; Mon, 07 Apr 2014 17:13:42 -0400
Received: by mail-we0-f169.google.com with SMTP id w62so17548wes.14
	for <grub-devel@gnu.org>; Mon, 07 Apr 2014 14:13:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=73P0kGFyMvZcwD6VXuWYaTMRVUHaQK/bE5dEr4oDVx8=;
	b=zdxEpbH5H/ibn+lQhqEqwJ531Usb5GVQaLPjOnpByQZm0c4b0iwAHPjhuerRQn6tXP
	HV1m00bBF1b/f3vQFZrZvo+bH/P3wAnwKBzw1gWCxfy8qh8PoPRDocX9VHNvBglyea27
	nXjUD1SVr3BFxDYOMXpIAsi/NO6s1/aOuIsyQGAkgdPvG3BBJlsrQoBifkn9q0PeMNIa
	+xeipWzBAB3naRmnJv5MVBg6NdFZfYd1Qk39C4lM+OW+AgyqU21kKehDlH/FxCbnkhTm
	ZlRzgaoaaC7helzfzyVP6Tj8IsM8optDvfLMi3wznjqUu/nelFtWVOMFhdr3NE+Rthjl
	mb0A==
X-Received: by 10.180.105.132 with SMTP id gm4mr2796302wib.39.1396905221576;
	Mon, 07 Apr 2014 14:13:41 -0700 (PDT)
Received: from [192.168.42.200] (57-237.197-178.cust.bluewin.ch.
	[178.197.237.57])
	by mx.google.com with ESMTPSA id q41sm44259419eez.7.2014.04.07.14.13.39
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 07 Apr 2014 14:13:40 -0700 (PDT)
Message-ID: <53431502.50703@gmail.com>
Date: Mon, 07 Apr 2014 23:13:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Patch to compile grub2 with Apple compiler
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>	<CAKCeAn_9z27qCE3e6_BFNcYPDv5Jnrrz7hXKUE2bfPQGfMhB0A@mail.gmail.com>	<53430217.5090801@gmail.com>
	<53430BF0.8050403@gmail.com>
In-Reply-To: <53430BF0.8050403@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="MnjWLWM5kO3eEqugEjnMPaBBcQrVVs6wX"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::229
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
X-List-Received-Date: Mon, 07 Apr 2014 21:13:54 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--MnjWLWM5kO3eEqugEjnMPaBBcQrVVs6wX
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.04.2014 22:34, SevenBits wrote:
> On 04/07/2014 03:52 PM, Vladimir '?-coder/phcoder' Serbinenko wrote:
>> On 07.04.2014 17:04, SevenBits wrote:
>>> On Monday, April 7, 2014, Yves Blusseau <blusseau@zetam.org
>>> <mailto:blusseau@zetam.org>> wrote:
>>>
>>> Hi,
>>>
>>> this is a patch to allow compilation of grub2 with Apple
>>> Compiler
>>>
>>>
>>> Haven't looked at it yet, but if it works, I'd be major.
>> GRUB was compilable under Apple compiler since quite a long time.
>> But nobody cared about it and nobody reported problems so it broke
>> again. If you care about Apple, then report problems, preferably
>> with patch
>=20
> Well... the issue is that Apple's compiler cannot build executables in
> anything except OS X's native Mach-O format. This obviously rules out
> one of GRUB's supported platforms (EFI) which requires PE binaries,
> unless we're going to ship (or require as a build dependency) a tool
> that can convert between the various object formats.
>=20
We use objconv.
> I'm not very knowledgeable about GRUB for non-EFI platforms, as EFI is
> my main focus for when I use GRUB. But Apple's compiler is finicky in
> general
This is not a GRUB problem


--MnjWLWM5kO3eEqugEjnMPaBBcQrVVs6wX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlNDFQIACgkQmBXlbbo5nOtZxgEAk0QO3m0eRa0/O7XOSXckL00z
ymkXzDBqntWUHCnlMgEA/2Z3UQnWMJ5GC9y/m2ufLdEvqLxWMprGYKQyU3qV8dEu
=1IUV
-----END PGP SIGNATURE-----

--MnjWLWM5kO3eEqugEjnMPaBBcQrVVs6wX--

