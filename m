Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NMSQY-0003Cs-Tf
	for mharc-grub-devel@gnu.org; Sun, 20 Dec 2009 15:30:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NMSQV-0003CU-Hk
	for grub-devel@gnu.org; Sun, 20 Dec 2009 15:30:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NMSQQ-0003B4-Rw
	for grub-devel@gnu.org; Sun, 20 Dec 2009 15:30:51 -0500
Received: from [199.232.76.173] (port=56771 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NMSQQ-0003B1-MN
	for grub-devel@gnu.org; Sun, 20 Dec 2009 15:30:46 -0500
Received: from fg-out-1718.google.com ([72.14.220.157]:53541)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NMSQQ-0006Ys-02
	for grub-devel@gnu.org; Sun, 20 Dec 2009 15:30:46 -0500
Received: by fg-out-1718.google.com with SMTP id 16so1655608fgg.12
	for <grub-devel@gnu.org>; Sun, 20 Dec 2009 12:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=OGNQrW6wRc+S4X8s0ms/CfEcDLBn/MzpuIFRXVzmbkE=;
	b=qxU7+YeYWGh/KDMYwnBlZ0DlsNQKRG3iGUkdMjoIZYTeXN1ppM9lHtlJX6/p6E35FL
	zAtQsuOwRAw97yFRvnG1nnexi3blFsl+hJxS3noRlcbnYLDTTZisbjbYySVqwXqMGVS7
	37YTO8EMk51BS5++o//89hgn95IOD49HXfuEs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=JTNNuw5bXK4rvgqCKBA9qKwQ8Vbd66TXB5su+yKcnPO6U1Q06aXlTHu2PULtcQgcrf
	o0WL7EObZDU7kA9ivnKfPC3Ub+fBmfWYAQ2R3/g0RoDXqxS3sD2fLDJAfkA72frTvM8F
	7pGecp6vyfOX6w8sipIFHUm1tYEgC2P4nwb28=
Received: by 10.86.249.26 with SMTP id w26mr8360980fgh.49.1261341043328;
	Sun, 20 Dec 2009 12:30:43 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.161.118])
	by mx.google.com with ESMTPS id d6sm20078285fga.14.2009.12.20.12.30.41
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 20 Dec 2009 12:30:41 -0800 (PST)
Message-ID: <4B2E8967.1050405@gmail.com>
Date: Sun, 20 Dec 2009 21:30:31 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1257772954.2145.82.camel@lenovo>
In-Reply-To: <1257772954.2145.82.camel@lenovo>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig41A398C4EF8A9163005A887F"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub EFI ia32 in QEMU using TianoCore EFI BIOS
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 20 Dec 2009 20:30:51 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig41A398C4EF8A9163005A887F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Colin Ian King wrote:
> Hi,
>        =20
> I've noticed only just recently that an EFI BIOS has been ported to
> QEMU http://www.qemu.org/efi-bios.tar.bz2 from the TianoCore EFI
> sources.
>  =20
This file is quite old. Try this
http://download.savannah.gnu.org/releases-noredirect/grub/phcoder/qemu-ti=
anocore-x64.tar.lzma
(note: it's 64-bit so you need qemu-system-x86_64)
>        =20
> Has anyone had any success at getting EFI enabled grub2 to load and boo=
t
> a kernel inside of QEMU using this TianoCore EFI BIOS?=20
>        =20
> I'm trying to get it to work based on the Ubuntu Karmic grub-efi-ia32
> package (based on grub2-1.97 beta4) and I'm having all sorts of problem=
s
> trying to make it parse and execute the commands in a menu correctly.
>        =20
> Any one else had any luck with this?
>  =20

>        =20
> Colin
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig41A398C4EF8A9163005A887F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksuiXAACgkQNak7dOguQgnMKwEAvxmr+zxy161KI8bQkGOShgEG
6gtms14uQfaf6Oe4vEMA/3IV2sHahczV+hd3Wv0M8SAiBSCvl2QHQLYPe4oo8fq/
=mMdH
-----END PGP SIGNATURE-----

--------------enig41A398C4EF8A9163005A887F--


