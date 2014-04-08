Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXe9Q-00020U-GI
	for mharc-grub-devel@gnu.org; Tue, 08 Apr 2014 18:05:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36217)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXe9E-0001e2-Ez
	for grub-devel@gnu.org; Tue, 08 Apr 2014 18:05:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXe95-000442-29
	for grub-devel@gnu.org; Tue, 08 Apr 2014 18:05:40 -0400
Received: from mail-ee0-x229.google.com ([2a00:1450:4013:c00::229]:59921)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXe94-00043k-Lc
	for grub-devel@gnu.org; Tue, 08 Apr 2014 18:05:30 -0400
Received: by mail-ee0-f41.google.com with SMTP id t10so1211570eei.28
	for <grub-devel@gnu.org>; Tue, 08 Apr 2014 15:05:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=t0O3ChRzXMTWfiBgRNAbW6sS7YxSb0BEt8z5ujnkzF0=;
	b=zqIY3YzmxLpfqxRzYnCUwfTWrqRe0v2QLJ4mBfp0BwQAzAQ3IcyQK0vl06e5auY+uo
	aTRKeQN95esP1Us74UcS2ywL1Xz1z1vI9eBEUlrGNvwoOki+3lXyEOjtrRmii6Uwbf8W
	q5SYZlLds2N8OU+AtXJAyQGFp+/ZcLwI2ComfMiDGZqL/xTF1AXUiXreD6EBR8Zr++hP
	WtmfxO4Atlk0rgX3rL8RZ65S+1+8gP4Fo5f4Sp6Cubny1Nka8X2N5j2zHBQb0VWKu40S
	oQ2igVHFxTSCIM1mTT89L0kcCkUcPi8ePVwiFFJCU3ui8eQND/1UL7Z1vnOwep0pHhqK
	B+Cw==
X-Received: by 10.14.115.195 with SMTP id e43mr4971338eeh.76.1396994729644;
	Tue, 08 Apr 2014 15:05:29 -0700 (PDT)
Received: from [192.168.42.200] (22-225.197-178.cust.bluewin.ch.
	[178.197.225.22])
	by mx.google.com with ESMTPSA id o4sm7285214eef.20.2014.04.08.15.05.27
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 08 Apr 2014 15:05:28 -0700 (PDT)
Message-ID: <534472A6.4010307@gmail.com>
Date: Wed, 09 Apr 2014 00:05:26 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Patch to compile grub2 with Apple compiler
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>	<534301C7.9060306@gmail.com>	<8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>	<CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>	<C8BF8952-82F9-4207-8EE7-2461297D9585@zetam.org>	<53446E60.4040607@gmail.com>
	<57490760-FC00-4764-AF94-6AB8B47FC51F@gmail.com>
In-Reply-To: <57490760-FC00-4764-AF94-6AB8B47FC51F@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="SxDxcD4hKCS1adIQ1QIXP0OlEMPFqFTTa"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::229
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
X-List-Received-Date: Tue, 08 Apr 2014 22:05:49 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--SxDxcD4hKCS1adIQ1QIXP0OlEMPFqFTTa
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08.04.2014 23:50, SevenBits wrote:
> Yves: what I presume was meant was that your patch only needs to be app=
lied on Apple machines, and so you should surround certain parts in prepr=
ocessor statements so they don=E2=80=99t negatively effect compilation on=
 other platforms and compilers.
You say directly the opposite of what I said and the patch.


--SxDxcD4hKCS1adIQ1QIXP0OlEMPFqFTTa
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlNEcqYACgkQmBXlbbo5nOvMUAD/f5XvGDa6KQFtlRUp5084tPUm
A93YerzjWplCgdO4480A/3fwjsM3U6HrN/pjPovRMkm8ANBcdnkHWAtLCXNEBgRz
=2K8H
-----END PGP SIGNATURE-----

--SxDxcD4hKCS1adIQ1QIXP0OlEMPFqFTTa--

