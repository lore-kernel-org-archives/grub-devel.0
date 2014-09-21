Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XVjIv-0000qq-GE
	for mharc-grub-devel@gnu.org; Sun, 21 Sep 2014 11:44:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57862)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XVjIo-0000pY-40
	for grub-devel@gnu.org; Sun, 21 Sep 2014 11:43:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XVjIi-0000Vu-LT
	for grub-devel@gnu.org; Sun, 21 Sep 2014 11:43:54 -0400
Received: from mail-wg0-x22a.google.com ([2a00:1450:400c:c00::22a]:42622)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XVjIi-0000Vd-EO
	for grub-devel@gnu.org; Sun, 21 Sep 2014 11:43:48 -0400
Received: by mail-wg0-f42.google.com with SMTP id a1so1601108wgh.13
	for <grub-devel@gnu.org>; Sun, 21 Sep 2014 08:43:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Dhfm14kW36/KlU6roWPEZlF12mQ+ua121sOOobvjh9E=;
	b=aheBGEp9BBThb/w0KsuA1wfNw101oupDrKsXXsD8p4x+6dSorpu3M/Oo8htprsbBia
	FbBqa1JMXS0sVsW2MTPXXRnPPVmBIYzcdIWqfyK52nZQc/PPh/uR+RkAAT2EoiXkFcMp
	a3PEij01oFJ4SYm9Aj9ToHbC+GHnntEkaXNiCpHdRizfmAU7/8LOSkQGT4WcNV4K/i4G
	sJzkRsqc9F3ChuzDL+MSHcDzrLr52SU9OAAYEWX90XGdl3jt7UHH31QIYjYLXRat9g9v
	RrRNtCGuqav/pmDjBkzeWtSYYwZThMS9SzXBr1CWrtYO7OxFfry4R5eXD5OY+jLQzs6v
	Gv5w==
X-Received: by 10.180.72.211 with SMTP id f19mr3446007wiv.39.1411314222528;
	Sun, 21 Sep 2014 08:43:42 -0700 (PDT)
Received: from [192.168.42.4] (160-228.197-178.cust.bluewin.ch.
	[178.197.228.160])
	by mx.google.com with ESMTPSA id a5sm9256934wjy.20.2014.09.21.08.43.40
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 21 Sep 2014 08:43:41 -0700 (PDT)
Message-ID: <541EF22A.8020602@gmail.com>
Date: Sun, 21 Sep 2014 17:43:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: lzmaio
References: <CAN9vWDJwL5n2U3RggX+RbQHmcdkhKpH6d34x35MetyMTuOsOiA@mail.gmail.com>
In-Reply-To: <CAN9vWDJwL5n2U3RggX+RbQHmcdkhKpH6d34x35MetyMTuOsOiA@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="Rpdoreg756SGU4QqoAKbxuDwOwgA5L1rv"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22a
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
X-List-Received-Date: Sun, 21 Sep 2014 15:43:59 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Rpdoreg756SGU4QqoAKbxuDwOwgA5L1rv
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 08.09.2014 20:50, Michael Zimmermann wrote:
> I need a lzmaio decompression module and I'd like to know if there is
> sbd. who is able to create this in a short time(the lzma lib maintainer=
?).=20
> If not I'll write it myself, ofc.
>=20
GRUB already has xzio. Please consider migration to xz rather than
investing time into lzma.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--Rpdoreg756SGU4QqoAKbxuDwOwgA5L1rv
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlQe8ioACgkQmBXlbbo5nOuBAwEAi1fxfc1xF3ohidMx6EO5CuNq
0yj3gM2Pas0ivx+nRNgA/16Vy6wjYpWuWZHxcgnUSahDGkRmH6Bpz3AsDMQNutl3
=rrPv
-----END PGP SIGNATURE-----

--Rpdoreg756SGU4QqoAKbxuDwOwgA5L1rv--

