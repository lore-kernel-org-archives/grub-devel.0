Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vsaxn-0000Na-Kj
	for mharc-grub-devel@gnu.org; Mon, 16 Dec 2013 11:24:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53252)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vsaxe-0000AN-SX
	for grub-devel@gnu.org; Mon, 16 Dec 2013 11:24:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VsaxZ-0003rd-EU
	for grub-devel@gnu.org; Mon, 16 Dec 2013 11:24:02 -0500
Received: from mail-ee0-x229.google.com ([2a00:1450:4013:c00::229]:60788)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VsaxZ-0003qv-7k
	for grub-devel@gnu.org; Mon, 16 Dec 2013 11:23:57 -0500
Received: by mail-ee0-f41.google.com with SMTP id t10so2378956eei.28
	for <grub-devel@gnu.org>; Mon, 16 Dec 2013 08:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=vPjj69r8HcMV7n5SAzEkoc3KTXrN0m9gAIeYBKqz+no=;
	b=f5tKX7XfN9yZsD98Ig7x9cO3q/mftYKQyfjkzGQjdEO4zA2i2J34UhCQmOzHEFjclW
	6ihyTwkDvWYe+cu47oSPrLakLmW10v8jU7fXYtp3ohWeMkQCLlS1/3tsbvi7HdnKmSvx
	eJCc3UXd1jR9fC+IaMIvHxFtcIvYc20QUrYyGByImBMapsHtShZ/27mw//ASB3lc1PMs
	DSHUK+yECGy+vnoFpBjg4RTsRhkRqLVWUSijH9YEdwEAcIZBUNe5MWTqYL8pRI4dX/ul
	vs6LS8QpPnMJjB4QdsX65AeHl1O0WhneKaYtGRoJVMuPlEOKYGOHBetfLgN1AuwPw9Af
	VH3A==
X-Received: by 10.14.210.200 with SMTP id u48mr17602421eeo.63.1387211035979;
	Mon, 16 Dec 2013 08:23:55 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id a51sm43961166eeh.8.2013.12.16.08.23.53
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 16 Dec 2013 08:23:54 -0800 (PST)
Message-ID: <52AF2906.3020106@gmail.com>
Date: Mon, 16 Dec 2013 17:23:34 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add arm64 UEFI Linux loader
References: <20131216135551.GV22356@rocoto.smurfnet.nu>
In-Reply-To: <20131216135551.GV22356@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="3UbeVWRGSlabK4pInEaRDg006sASmJkKB"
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
X-List-Received-Date: Mon, 16 Dec 2013 16:24:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--3UbeVWRGSlabK4pInEaRDg006sASmJkKB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 16.12.2013 14:55, Leif Lindholm wrote:
> This loader supports booting using the UEFI stub method only.
>=20
I don't see any loader attached to mail at all.
> Currently debugging an issue with using the load_image method,
> so usurping the current GRUB image context instead.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> .
>=20



--3UbeVWRGSlabK4pInEaRDg006sASmJkKB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKvKRkACgkQmBXlbbo5nOvDuQD+OOADyTTp+NoX3NF49LL5Nurf
Blezj7JgfDpPGmlHTPcA/3EbpSeOgvVEjtCzRPmKPimx3LFsxe7GphKsqCJFaWkD
=EvTY
-----END PGP SIGNATURE-----

--3UbeVWRGSlabK4pInEaRDg006sASmJkKB--

