Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VRI8y-0006oU-HR
	for mharc-grub-devel@gnu.org; Wed, 02 Oct 2013 04:50:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34768)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VRI8o-0006oE-PO
	for grub-devel@gnu.org; Wed, 02 Oct 2013 04:50:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VRI8e-0000jy-G3
	for grub-devel@gnu.org; Wed, 02 Oct 2013 04:50:42 -0400
Received: from mail-ea0-x22d.google.com ([2a00:1450:4013:c01::22d]:57444)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VRI8e-0000jq-80
	for grub-devel@gnu.org; Wed, 02 Oct 2013 04:50:32 -0400
Received: by mail-ea0-f173.google.com with SMTP id g10so230768eak.4
	for <grub-devel@gnu.org>; Wed, 02 Oct 2013 01:50:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=vrABsLlMn6qwwf32nfo8+v0qZ9taBTxS3NTiEZP8Hpw=;
	b=R9EsTRFmmB2yWro64RBZKcoCbGuC3xgR/jGCqcVsyE9zQwX9i5m5AjaPZBBS8vOwMW
	QNvev1OXX09stziJGg2D3P5yxooyP76tlHL/y2rc4VZ4d0KpuiDjFxLkhrmVzpHk8tUS
	UGtyyzX089Mp//mwvRjU69zTGaZx0IK1ub2Ayv2Gjxw91rQvYYxiJP7slNrO6X8q0CKz
	Ya3psNYADaENJMV8cmYEQHBxl7r7VVzayiZJ2P+4qI3uHA7LcJH1Yb9o6VKYd0Q6XVyX
	ebzwJ8k073CKC3eCG75MpoROWaVfeazhp44LocMpQHO62X0/WD7KysYhuriUNBRqC1wo
	45Xg==
X-Received: by 10.14.224.198 with SMTP id x46mr1891072eep.53.1380703831303;
	Wed, 02 Oct 2013 01:50:31 -0700 (PDT)
Received: from [192.168.42.25] (23-237.197-178.cust.bluewin.ch.
	[178.197.237.23])
	by mx.google.com with ESMTPSA id x47sm1273328eea.16.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 02 Oct 2013 01:50:30 -0700 (PDT)
Message-ID: <524BDE4A.70006@gmail.com>
Date: Wed, 02 Oct 2013 10:50:18 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC][PATCH] Allow hotkeys to interrupt hidden menu
References: <20130911131804.GA10979@riva.ucam.org>
	<20130911133129.GB10979@riva.ucam.org>
	<CACtxs8r+hzwrBS9Oe8a7V+J83sroz3KhX7A9D_NZ30HsUP7cWA@mail.gmail.com>
	<CACtxs8pWwedHjgwRsShkAVPiYuAq=gyREq--AfUqVEsJHUJhEg@mail.gmail.com>
In-Reply-To: <CACtxs8pWwedHjgwRsShkAVPiYuAq=gyREq--AfUqVEsJHUJhEg@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2URLBMVOWMXMXHECNKWBA"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22d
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
X-List-Received-Date: Wed, 02 Oct 2013 08:50:51 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2URLBMVOWMXMXHECNKWBA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 02.10.2013 10:03, Franz Hsieh wrote:
> Hi, there
>=20
>   I had merged the patch for enabling hotkey in grub silent mode to
> grub-trunk.
>   The --function-key now has been removed from sleep.mod, now sleep.mod=
 will
>   monitor all function keys, delete, tab and backspace.
>=20
Have you missed on-going opposition, discussion and improvement
proposals from me?
I was going to revert the patch but found out that you didn't actually
commit it, please see my comments to make it acceptable and don't push it=
=2E


------enig2URLBMVOWMXMXHECNKWBA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJL3lAACgkQNak7dOguQgntEQD/UgrKnJO4sHf0j3BgJ232Op5f
WUssxqhGFt+AuqZhlBoA/iY7zGs3BJCKDRhXZZo25PQLQ7fnB1JHelJfEJaBTvKY
=pvNt
-----END PGP SIGNATURE-----

------enig2URLBMVOWMXMXHECNKWBA--

