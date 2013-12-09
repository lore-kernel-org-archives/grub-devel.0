Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vq3GX-0000N3-Fs
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 11:01:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40140)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vq3GQ-0000Gb-Rm
	for grub-devel@gnu.org; Mon, 09 Dec 2013 11:01:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vq3GL-0005cV-Fl
	for grub-devel@gnu.org; Mon, 09 Dec 2013 11:00:54 -0500
Received: from mail-bk0-x230.google.com ([2a00:1450:4008:c01::230]:52163)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vq3GK-0005cD-TT
	for grub-devel@gnu.org; Mon, 09 Dec 2013 11:00:49 -0500
Received: by mail-bk0-f48.google.com with SMTP id r7so569238bkg.21
	for <grub-devel@gnu.org>; Mon, 09 Dec 2013 08:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=GXY1+voH+ITlKyk0HYPfyMob7akg8+rhayxB7x3NPC8=;
	b=QYXfG7dfa9zDfzNl7JquH7Oj3J22h2Go+VordB7TsUYDDYVLli7X9jfCMIAOW59Fwe
	6e/K7MLthk6KrraMiBgf1oytf1Xmf4ihMz7bbfNb1LGqCylDpoPOSRusll6b9x6etHKp
	VV80YKQY7Ls4NBOVDlFFALjy7CDSVrBro6CSgtHWg5s0tz46F147C/r6Q36OHCBjRn8+
	DA3OvoX7Nkycaau2p3lbKBF/iPXiI3oB4tp4YNn423sBmoz0nNgomIcEaQKhIf/yjITC
	I3cb7oY3/VgxWaT92Rb8K4nqmGXiEFpsZhcCsLv63+XwOy0ftcx8Q/hJfRcgbLRXuD1k
	wfig==
X-Received: by 10.204.106.139 with SMTP id x11mr6220488bko.7.1386604847750;
	Mon, 09 Dec 2013 08:00:47 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id o5sm8948289bkz.4.2013.12.09.08.00.46
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 09 Dec 2013 08:00:46 -0800 (PST)
Message-ID: <52A5E92B.4020700@gmail.com>
Date: Mon, 09 Dec 2013 17:00:43 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
Subject: Re: Quick question?
References: <67BFA875989E5748A862DFF55409F2A21B14004F@IRSMSX104.ger.corp.intel.com>
In-Reply-To: <67BFA875989E5748A862DFF55409F2A21B14004F@IRSMSX104.ger.corp.intel.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="gD7hrsUsXjG3kiLmwlQH42KHbvCdhvOdl"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4008:c01::230
Cc: 'The development of GNU GRUB' <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 09 Dec 2013 16:01:00 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--gD7hrsUsXjG3kiLmwlQH42KHbvCdhvOdl
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.12.2013 16:59, Stojsavljevic, Zoran wrote:
> Hello,
>=20
> I see that grub-devel changed from bzr to git.
>=20
> What will be the equivalent of: http://bzr.savannah.gnu.org/lh/grub/tru=
nk/grub/changes ? This link does not work anymore.
>=20
> How to find what is the GRUB version, from the current snapshot taken f=
rom git (git clone git://git.savannah.gnu.org/grub.git)?
>=20
Doesn't sounds like question for grub-devel or something you'd add
persons manually to CC.
> Thank you,
> Zoran
> _______
> Most of The Time you should be "intel inside" to be capable to think "o=
ut of the box".
>=20
> Intel GmbH
> Dornacher Strasse 1
> 85622 Feldkirchen/Muenchen, Deutschland
> Sitz der Gesellschaft: Feldkirchen bei Muenchen
> Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lu=
sk
> Registergericht: Muenchen HRB 47456
> Ust.-IdNr./VAT Registration No.: DE129385895
> Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052
>=20
>=20



--gD7hrsUsXjG3kiLmwlQH42KHbvCdhvOdl
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKl6SsACgkQmBXlbbo5nOt0swD9HNQsO3b/KVDbfZ2NV9Y5N2Ml
wawtRM+HHilwZmMG3H0A/0/cdMs8oFxfvICSfIUi+88B/Vhf6QAuvO6KljgFoI1C
=G6tM
-----END PGP SIGNATURE-----

--gD7hrsUsXjG3kiLmwlQH42KHbvCdhvOdl--

