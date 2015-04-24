Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ylfkp-0006XV-FP
	for mharc-grub-devel@gnu.org; Fri, 24 Apr 2015 11:42:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43952)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ylfkm-0006WQ-Ie
	for grub-devel@gnu.org; Fri, 24 Apr 2015 11:42:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ylfki-0005ra-Fj
	for grub-devel@gnu.org; Fri, 24 Apr 2015 11:42:56 -0400
Received: from mail-wg0-x230.google.com ([2a00:1450:400c:c00::230]:35432)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ylfki-0005rB-8b
	for grub-devel@gnu.org; Fri, 24 Apr 2015 11:42:52 -0400
Received: by wgyo15 with SMTP id o15so54922305wgy.2
	for <grub-devel@gnu.org>; Fri, 24 Apr 2015 08:42:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Hkh8Bg/2btsxn+EwguvNxgBaTY/8OjW7dvSvQ1Wj9uU=;
	b=LICKyxxcYElgz+M0iWUnWCKbodw3IkRsK7rlWmPjNhQYbPz78Sd9uFwOv4YsU+nbym
	AI36B/i03mIFgvdfzdSKcA5xQMpuG4gqn/RIhJrgJHj4sSwABzdKw9NEAqE3Ss0Fsfnv
	kMZ7A1g8TLKLZMXQqbsIg/TEuskn/IfKe1ZDjsz8GuODuFHOaixbXliWfrhC/nrbqKEV
	6PCZZbziFD5KaVM/GjONM5BZTWP6njKanDZkqvHQ2KHiVL3zwHcMhQatCRLsJus05O+v
	iGj1a4NW2KmRO4GqMGQ8zDltpL/2+ERx0Ea7KVo7t5Vu0hnDhRv41EdxywHFDDtD7QCR
	InUg==
X-Received: by 10.194.78.12 with SMTP id x12mr16426482wjw.112.1429890171610;
	Fri, 24 Apr 2015 08:42:51 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id bi3sm4116144wib.5.2015.04.24.08.42.50
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 24 Apr 2015 08:42:50 -0700 (PDT)
Message-ID: <553A647A.5020609@gmail.com>
Date: Fri, 24 Apr 2015 17:42:50 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.6.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: how to add a new platform support with GRUB2
References: <14cb730d712.f8ac2b86186308.8072696517472569126@zoho.com>
In-Reply-To: <14cb730d712.f8ac2b86186308.8072696517472569126@zoho.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="IpbaLqIf6xCcdVjLEOf9RT5oqAeL7AuvQ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::230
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
X-List-Received-Date: Fri, 24 Apr 2015 15:42:57 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--IpbaLqIf6xCcdVjLEOf9RT5oqAeL7AuvQ
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 14.04.2015 11:25, derek yuan wrote:
> Hi, all:
>     I want to add Loongson3A+RS780E platform to grub, what i have to do=
?
> where to begin?
>     More information about this platform:
>     CPU: loongson3A (mips64el)
>     NorthBridge: RS780E
>     SourthBridge: SB710
>=20
>     Right now, grub supported loongson2F+cs5536 platform, loongson2F
> also the mips64el arch.
>=20
loongson 3A partially works in my prototype. It's mainly down to
squashing some critical bugs before it can be called a support.
> Thank you so much!
> Best regards!
>=20
> Derek
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--IpbaLqIf6xCcdVjLEOf9RT5oqAeL7AuvQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlU6ZHoACgkQmBXlbbo5nOsTQwD+KBuHpojJ18WJ4dlbOV0G7LOm
in5GHHgIjnjmLGetKe8BAI4i+0JVjytDENqS6k+lKJxCApWvKS9ckosm1xxgv6+7
=wj68
-----END PGP SIGNATURE-----

--IpbaLqIf6xCcdVjLEOf9RT5oqAeL7AuvQ--

