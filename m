Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vq6LE-0000vn-FK
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 14:18:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59769)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vq6L6-0000th-79
	for grub-devel@gnu.org; Mon, 09 Dec 2013 14:18:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vq6L0-0000mp-RZ
	for grub-devel@gnu.org; Mon, 09 Dec 2013 14:17:56 -0500
Received: from mail-ee0-x230.google.com ([2a00:1450:4013:c00::230]:43009)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vq6L0-0000mj-LN
	for grub-devel@gnu.org; Mon, 09 Dec 2013 14:17:50 -0500
Received: by mail-ee0-f48.google.com with SMTP id e49so1746286eek.21
	for <grub-devel@gnu.org>; Mon, 09 Dec 2013 11:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=EeAWSieUYkWBVP1h3x+ourE4f7YU04pzxZQUHRMoaFU=;
	b=k/y78PtwzSdI6f8fKnZP3rLG3wUGB055TqLjBdUjMiOmwSBxH/LzIBbMwMPz8SrXyg
	dS4OB5LG10p/R7H8VPABiD+1Xo6WKg5+2glGooi4aRlHdq/CENL6xWxPbQiacFzE9+R5
	TNWS38WHjLutC506irbxlU9GMSHCahV9dSf1ShmbcoLse9bnHNuO/Ep1ydjOqyxnxFI9
	wxafHnhEVxbc55kmykrNH2VYtzWuoZGEy5vqbDoxVe9FPzsdeebjLRJRVqiKbVKPSFY/
	I6Ied4mYlXdYvFtgaBpqiGEPswO/7i9GF5vJXD65ZBReAJ6fI370ZOvjo/91VYNq8XTB
	mUHw==
X-Received: by 10.14.193.132 with SMTP id k4mr32192686een.55.1386616668166;
	Mon, 09 Dec 2013 11:17:48 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85]) by mx.google.com with ESMTPSA id
	j46sm32188801eew.18.2013.12.09.11.17.46 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 09 Dec 2013 11:17:47 -0800 (PST)
Message-ID: <52A6175A.3020005@gmail.com>
Date: Mon, 09 Dec 2013 20:17:46 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Arch Linux specific grub-mkconfig fixes
References: <CAMPnHXzmETcfrRoot4KqpiqKWzSpYicZuVeC51pZ86WQ2cxwZg@mail.gmail.com>
In-Reply-To: <CAMPnHXzmETcfrRoot4KqpiqKWzSpYicZuVeC51pZ86WQ2cxwZg@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="HAVMJDQ6480a2LpW0SXAtWI385qN4MooC"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::230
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
X-List-Received-Date: Mon, 09 Dec 2013 19:18:01 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--HAVMJDQ6480a2LpW0SXAtWI385qN4MooC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

This patch clearly doesn't have right attributions, not split according
to functional changes and some of parts were already discussed.  As-is
patch is unacceptable, the biggest problem being the lack of right
attribution. E.g. some parts are apparently by WIP patch by Alexander
Kurtz yet he's never mentioned at all.
Please never ever send patches to GRUB under wrong authorship acknowledge=
s.
On 09.12.2013 20:11, Keshav Padram Amburay wrote:
> Hi,
>=20
> This patch has been used in Arch Linux's GRUB(2) package for quite some=

> time (ever since the release of grub 2.00).=20
>=20
> The main feature that distinguishes Arch Linux from other distros is
> that its kernel and initramfs (core/linux pkg) are always installed at
> /boot/vmlinuz-linux and /boot/initramfs-linux.img and this path does no=
t
> contain the actual kernel version info and therefore does not change
> with kernel updates, unlike other distros.
>=20
> Also Arch Linux includes a secondary (fallback) initramfs image
> at /boot/initramfs-linux-fallback.img which contains modules, that are
> excluded by autodetect hook in the normal initramfs image
> at /boot/initramfs-linux.img . Thus if the user is unable to boot
> using /boot/initramfs-linux.img, he/she may be able to boot
> using /boot/initramfs-linux-fallback.img . Arch Linux and its
> derivatives use this kind of fallback initramfs setup. This patch also
> adds detection of this fallback initramfs image.
>=20
> I have attached the patch instead of sending this via git-send-mail,
> because 1) I haven't setup git-send-mail, and 2) Mail program seems to
> screw up the line indentation.
>=20
> With Best Regards,
>=20
> Keshav
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--HAVMJDQ6480a2LpW0SXAtWI385qN4MooC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKmF1oACgkQmBXlbbo5nOscSQD/SVjhhoa7ODzqs6brt/RGHZic
yllVmBsAniEr2HOfNrUA/0hbLGN2dL0pmGFjrNRGN9Vo8dSUqw/TRZ90aiU019PF
=0qlD
-----END PGP SIGNATURE-----

--HAVMJDQ6480a2LpW0SXAtWI385qN4MooC--

