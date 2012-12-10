Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ti5GB-0007uA-1n
	for mharc-grub-devel@gnu.org; Mon, 10 Dec 2012 10:27:11 -0500
Received: from eggs.gnu.org ([208.118.235.92]:51749)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ti5Fz-0007ti-No
	for grub-devel@gnu.org; Mon, 10 Dec 2012 10:27:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ti5Fq-0002OX-6i
	for grub-devel@gnu.org; Mon, 10 Dec 2012 10:26:59 -0500
Received: from mail-bk0-f41.google.com ([209.85.214.41]:41416)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ti5Fq-0002ND-0e
	for grub-devel@gnu.org; Mon, 10 Dec 2012 10:26:50 -0500
Received: by mail-bk0-f41.google.com with SMTP id jg9so1264315bkc.0
	for <grub-devel@gnu.org>; Mon, 10 Dec 2012 07:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=MQM5kgA+HgCUDQteOKz4yzgFxQTBareHpGVMIOVk2YA=;
	b=c+G9wcbyeEyWkkRU1HPpNpJHSagRmskcuEbNYWbg+LZXXIi6vGUqF/ujSlKgE3Hp9D
	5hv5eJxdthCv62GvIO0EBdYiakTaeP1AdImimMXkYgvXf/SfjZPZVijnFCo3CW0OYOQ9
	5jnP2g9v8l2zl6+wCvNYeAjvHhqpJZLTK4ZISge1mpmnXU7Tz6gVMag91f2NGK1K9j9M
	pSa7hKO2JAS4OfNdq4cLhi1kJh27uej0m08uTyZr1P9937e7rzUlrP7WYAvjX9CaC583
	d/GHS/DjvClX9NI8u2CuD5KLylMcb0Y/eTJMyfOWdkcbKyghPnTiWRrPMXinlOG2HoLZ
	HMMg==
Received: by 10.204.4.90 with SMTP id 26mr4748491bkq.76.1355153209158;
	Mon, 10 Dec 2012 07:26:49 -0800 (PST)
Received: from debian.x201.phnet (125-234.197-178.cust.bluewin.ch.
	[178.197.234.125])
	by mx.google.com with ESMTPS id q22sm14521370bkv.16.2012.12.10.07.26.47
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 10 Dec 2012 07:26:48 -0800 (PST)
Message-ID: <50C5FF32.2070001@gmail.com>
Date: Mon, 10 Dec 2012 16:26:42 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Add Virtual LAN (VLAN) support
References: <20121030115631.Horde.R-j6cJir309Qj-iveJbRu0A@imap.linux.ibm.com>
In-Reply-To: <20121030115631.Horde.R-j6cJir309Qj-iveJbRu0A@imap.linux.ibm.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig860A0285C366C5705DF2E295"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Mon, 10 Dec 2012 15:27:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig860A0285C366C5705DF2E295
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 30.10.2012 16:56, Paulo Flabiano Smorigo/Brazil/IBM wrote:

> Hi all,
>=20
> This patch adds support for virtual LAN (VLAN) tagging. VLAN tagging
> allows multiple VLANs in a bridged network to share the same physical
> network link but maintain isolation:
>=20
> http://en.wikipedia.org/wiki/IEEE_802.1Q
>=20

vlan_tag should be an interface property, not a global variable. Also
you need to increase the maximal ethernet size, otherwise you may get
out of packet error.

>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig860A0285C366C5705DF2E295
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlDF/zIACgkQNak7dOguQgkG8wD9GBtRcYhvvt3oRXUJilx3UTRd
fzka+TbHj+0dXCgXnRIA/0nh/FagQxQry9b38j9ILT1avj2jzIm+xUW+B9QIrqsU
=p8Wh
-----END PGP SIGNATURE-----

--------------enig860A0285C366C5705DF2E295--

