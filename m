Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VPvjA-0002Oc-4f
	for mharc-grub-devel@gnu.org; Sat, 28 Sep 2013 10:42:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33964)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VPvj3-0002OR-Fd
	for grub-devel@gnu.org; Sat, 28 Sep 2013 10:42:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VPviy-0007g6-45
	for grub-devel@gnu.org; Sat, 28 Sep 2013 10:42:29 -0400
Received: from mail-ea0-x22e.google.com ([2a00:1450:4013:c01::22e]:46276)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VPvix-0007fq-Sp
	for grub-devel@gnu.org; Sat, 28 Sep 2013 10:42:24 -0400
Received: by mail-ea0-f174.google.com with SMTP id z15so1753113ead.33
	for <grub-devel@gnu.org>; Sat, 28 Sep 2013 07:42:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=OOxt9bM7hNnednVFzwiUdeXo5WPjhKNNyOyoTsZ/QUM=;
	b=L+wUiLZs4qzOHd4Sx/SvDIdoEI6RK8HBwfZqBdc/yDj8U0zG3L3i9DQSEJdxOPxe+T
	GfDhboehEj41RLsgX/qTSnG31T5Pudud8A0oUgoVFamaHKQWA9H+IPIWGbI46hck1Xjm
	/RCONp5eNB6An0aJXNlzXh6+O3DgMGG9aInBtD7nGe1UxF9MSPsLSG9HEC+1DXHAkq+4
	zSaupYrFhwptizyr6LXTZZ+qWYfFYiwVUAnI3hmi7xETh0HxYf8OmHcHpL/eIkW3zXg7
	YBzPNrddsJfdLM+5NzWC1ZMwgp+KMNL17M25bxiXCb9FJ/4yc01wQnc+gmErxB4v0L1V
	8oEQ==
X-Received: by 10.14.108.9 with SMTP id p9mr20197651eeg.8.1380379342559;
	Sat, 28 Sep 2013 07:42:22 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id j7sm28418688eeo.15.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 28 Sep 2013 07:42:22 -0700 (PDT)
Message-ID: <5246EAC2.5060703@gmail.com>
Date: Sat, 28 Sep 2013 16:42:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTsks+wtHLua6RsktGx1RHAwGQY0bGsSGYrP1Ao0uTciFzAQ@mail.gmail.com>
In-Reply-To: <CAPSTsks+wtHLua6RsktGx1RHAwGQY0bGsSGYrP1Ao0uTciFzAQ@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2BKFNFMIAXXNJXTDIHPMK"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22e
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
X-List-Received-Date: Sat, 28 Sep 2013 14:42:35 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2BKFNFMIAXXNJXTDIHPMK
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.09.2013 13:56, Beeblebrox wrote:
>>> I dare to guess - install zfs library.
>=20
> My system is FreeBSD - separate zfs library is a linuxism, since in
> FreeBSD zfs is part of base source (/usr/src) and vannot be installed
> as a separate package unlike in linux.
Look at config.log. We check that -lzfs provides libzfs_init and
-lnvpair provides nvlist_print.
>=20
> If you mean here that grub has separate zfslib source code, I have not =
found it.
>=20
>>> it is used only to build user level utilites
> What are those utilities, like zfsinfo in grub command-line?
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2BKFNFMIAXXNJXTDIHPMK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJG6soACgkQNak7dOguQgkY+AD+M29KTza0+F+bXW/eHyXbhKZx
zLOLCsFKLH96RFqe2zsBAKpSAcOyz63uol5vlgsX1mi72IbAPDkPl6gCIkS5Y0/E
=Kntt
-----END PGP SIGNATURE-----

------enig2BKFNFMIAXXNJXTDIHPMK--

