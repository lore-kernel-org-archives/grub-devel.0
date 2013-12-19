Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtgFA-0005bl-9j
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 11:14:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34185)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VtgF0-0005aw-Dd
	for grub-devel@gnu.org; Thu, 19 Dec 2013 11:14:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VtgEs-0003m4-07
	for grub-devel@gnu.org; Thu, 19 Dec 2013 11:14:26 -0500
Received: from mail-la0-x233.google.com ([2a00:1450:4010:c03::233]:44552)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VtgEr-0003m0-Nt
	for grub-devel@gnu.org; Thu, 19 Dec 2013 11:14:17 -0500
Received: by mail-la0-f51.google.com with SMTP id ec20so546454lab.24
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 08:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=CTL4ACYPE5X9UXv2N5FGxda019VqMa/tdjInFtCjAfw=;
	b=ijRx/G6uL5bL4TfY+lYDZp+5Mc5gpGxZiUr7POdxmhTFqsf4O3t2eSxQ1UDM7tIEJt
	xMcYZ1fHnOGSdPqW6vw1SYuQ9KDwGaPR9yImv+NLG52btGz9AQsGpS+o12e2X/vr9E7T
	wwiXJ3psDrjLsSNQvMsghbcK1l6fkjoi9UDoZDFYcHJ9xyPbPgb00S7S4aU+86mwR8oD
	NZ60+Q/3CuP5QbrYY4m3NTZJ2PdyHGo4Te9orwbd8VTAB0KqiTK+D+huWn7TnwcnnIm8
	K6IsYHE2//h4tovNT8RegL2p276SpEfJyyt5GmIYA50SB/rRXTNbtRJMZRRt/grOWoVS
	lAHg==
X-Received: by 10.112.78.33 with SMTP id y1mr1086124lbw.11.1387469656427;
	Thu, 19 Dec 2013 08:14:16 -0800 (PST)
Received: from opensuse.site (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134])
	by mx.google.com with ESMTPSA id mx3sm2678523lbc.14.2013.12.19.08.13.50
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Thu, 19 Dec 2013 08:13:51 -0800 (PST)
Date: Thu, 19 Dec 2013 20:13:50 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: booting btrfs
Message-ID: <20131219201350.289470c7@opensuse.site>
In-Reply-To: <526DB36A.7090201@gmail.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>
	<20131016065045.51027e72@opensuse.site>
	<CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
	<526DB36A.7090201@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/S4LJWYDILQC0/OfEaLlwIVZ";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::233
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
X-List-Received-Date: Thu, 19 Dec 2013 16:14:34 -0000

--Sig_/S4LJWYDILQC0/OfEaLlwIVZ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Mon, 28 Oct 2013 01:44:26 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> I changed in trunk to make / refer to real root and modified
> grub-mkrelpath to follow the same convention, even if disk is mounted
> with subvolid.
>=20

Can it cause compatibility issues? It means if config file that works
for grub before this change will stop working after. So e.g. attempt to
"configfile /file/from/partition/with/old/grub-mkconfig" will fail.

May be subvolume support should use different syntax. Something like

(hd0,1){sv=3Dsubvolume}/xxx
(hd0,1){svid=3DNNN}/yyy

And continue to interpret old syntax as relative to default.

--Sig_/S4LJWYDILQC0/OfEaLlwIVZ
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlKzGz4ACgkQR6LMutpd94wABACbBV2WOpXvFH5AV3wLmS+vPtaO
ylMAn273b1Gphqb9oao9CY2m3tVPPRnp
=y+dz
-----END PGP SIGNATURE-----

--Sig_/S4LJWYDILQC0/OfEaLlwIVZ--

