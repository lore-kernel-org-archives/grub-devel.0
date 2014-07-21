Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X9LKs-0007hu-RF
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2014 17:41:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60378)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9LKo-0007gj-ST
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:41:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9LKo-0004Xm-2e
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:41:26 -0400
Received: from mail-wi0-x22e.google.com ([2a00:1450:400c:c05::22e]:32793)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9LKn-0004Xi-R7
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:41:26 -0400
Received: by mail-wi0-f174.google.com with SMTP id d1so4877575wiv.13
	for <grub-devel@gnu.org>; Mon, 21 Jul 2014 14:41:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ikFPFn0MJO/XOnevu8IYVWWSxGQbxybZ51Dg7VnIXxQ=;
	b=spO/5KrUyJgHbnQXxjiZAiBTRm1VfGAdoKlfpCnXwMBrszwbWD0Jx0LRwgRKtamM+P
	EFlGUx20q0JgatvD0lrBeTdVXt+Ycfhzhb0UuFzUMK9AUMl1sqwHsQ5vCHttWQZEsdpT
	0c8530We302YaDDvYAX37cDxoyTnMj1OrCGeQaaANFC/XGe2G4i+0ax5wzm7wBOB0h03
	oX7jIuNzDIimJKFgeHNtyddfwHCCXBKEXFWPFkdlOpXRvpdBMwpAIqJpAiDZwkKtFCyx
	i+FzEcq8qLq+PvKAFOtaN7v0aKutiZjpTulqk3Z5C7F/cbsagV38kJlfJVAXiQLSnwVz
	qU/w==
X-Received: by 10.180.79.202 with SMTP id l10mr8207138wix.18.1405978884928;
	Mon, 21 Jul 2014 14:41:24 -0700 (PDT)
Received: from ?IPv6:2a02:1205:34e1:3c90:21d:9fff:fe65:281c?
	([2a02:1205:34e1:3c90:21d:9fff:fe65:281c])
	by mx.google.com with ESMTPSA id d4sm46233233wiy.13.2014.07.21.14.41.23
	for <multiple recipients>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 21 Jul 2014 14:41:23 -0700 (PDT)
Message-ID: <53CD88F6.602@gmail.com>
Date: Mon, 21 Jul 2014 23:41:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.0
MIME-Version: 1.0
To: Ben Hildred <42656e@gmail.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>, rsb@berentweb.com
Subject: Re: Chainloadig from grub2 to isolinux
References: <20140702124650.683dd1a1@rsbsd.rsb>	<20140702163755.50be186b@rsbsd.rsb>	<20140702175254.5bc1b2ab@rsbsd.rsb>	<53CD678D.6090704@gmail.com>
	<CAKcyEGq9fJDEU5B=JBRJghQ5yF_YH-j9GPdhjLyjT0DETi9L5w@mail.gmail.com>
In-Reply-To: <CAKcyEGq9fJDEU5B=JBRJghQ5yF_YH-j9GPdhjLyjT0DETi9L5w@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="tV2gJEIuiSgKOBXNiUOLbFgHTtulwXKfr"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22e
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
X-List-Received-Date: Mon, 21 Jul 2014 21:41:27 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--tV2gJEIuiSgKOBXNiUOLbFgHTtulwXKfr
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 21.07.2014 23:37, Ben Hildred wrote:
>     Debian has no support of booting over image on a network server. It=
's a
>     problem with initrd scripts, not GRUB
>=20
> This is not entirely true (actually almost entirely wrong). Debain has
> no provisions for booting iso images from a server. The netboot images
> work just fine. (including live images)
I specifically meant booting iso images from server. That's what
original reporter tried to do.
>=20
> --=20
> --
> Ben Hildred
> Automation Support Services
> 303 815 6721



--tV2gJEIuiSgKOBXNiUOLbFgHTtulwXKfr
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlPNiQIACgkQmBXlbbo5nOuwIwD9EuFWzsynjLYTDm84wSmKIInf
xLZGSf5mFXVhYF5jb78A/RDYS2D/jV4QuoTIoQ4BmPif7nBHmmN/Lu6KRsSXxDtp
=BVbt
-----END PGP SIGNATURE-----

--tV2gJEIuiSgKOBXNiUOLbFgHTtulwXKfr--

