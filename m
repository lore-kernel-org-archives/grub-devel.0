Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlNiH-0002zn-UI
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 13:50:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52402)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlNi5-0002v7-A8
	for grub-devel@gnu.org; Tue, 26 Nov 2013 13:50:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlNhw-0005UP-S6
	for grub-devel@gnu.org; Tue, 26 Nov 2013 13:50:09 -0500
Received: from mail-la0-x233.google.com ([2a00:1450:4010:c03::233]:60432)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlNhw-0005UF-KN
	for grub-devel@gnu.org; Tue, 26 Nov 2013 13:50:00 -0500
Received: by mail-la0-f51.google.com with SMTP id ec20so4675702lab.10
	for <grub-devel@gnu.org>; Tue, 26 Nov 2013 10:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=v2qINx6pd+FDAm+psNVBc3HBjri9cnHBGlVkFWOSnnk=;
	b=rbba7IIPb7m3wm8B69tUHHcaiD8PId11H9brwifdgvr+A8Wdb63IPhwYTFqhJFUwwP
	9F5Do1OJ2cPnD5lvMJCPzmYJyB0rWcCUbz3IzQ1sMX7jrjBDuR8yPkCVs0QVYJTxYDfC
	6HN/n+ZpUvO2p4F9i59CTE/AaHmLjTL2b+xxk+NKgf36puD3sH3tH7Aoc6whrng5ElgZ
	O1om0T/UNdWFWWwG02b0EgKNEuYX6FKd8I5/4AB4HDavWIyQ1ndqEDr2BrfNwSC8bLDP
	O/7cAGAe9t6QBpxangGMJG03c1iCLNRsC6XX9rdL8uKkok/sxXlEqx2vG+Dcpy8mr2PN
	b2qg==
X-Received: by 10.112.155.70 with SMTP id vu6mr5360255lbb.41.1385491799474;
	Tue, 26 Nov 2013 10:49:59 -0800 (PST)
Received: from opensuse.site (ppp91-76-170-113.pppoe.mtu-net.ru.
	[91.76.170.113])
	by mx.google.com with ESMTPSA id r7sm42790428lbo.5.2013.11.26.10.49.58
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Tue, 26 Nov 2013 10:49:58 -0800 (PST)
Date: Tue, 26 Nov 2013 22:49:57 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: 2.02 Release roadmap
Message-ID: <20131126224957.14063c3d@opensuse.site>
In-Reply-To: <52938FB1.3000108@gmail.com>
References: <52938FB1.3000108@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/i4+h/w9NnAE0BC8IM.q1ZZS";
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
X-List-Received-Date: Tue, 26 Nov 2013 18:50:18 -0000

--Sig_/i4+h/w9NnAE0BC8IM.q1ZZS
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Mon, 25 Nov 2013 18:58:09 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> Hello, all. It's time to start gearing towards 2.02 release
> - 2.01 number will be skipped in order to follow odd/even convention for
> release/git.
> On 17th December will be the feature freeze, after it only bugfixes and
> documentation will be committed.
> Release will be when we're confifent enough in absence of major bugs.
> Features I expect to go in before freeze:
> - Leif Lindholm's arm64 port: it's pretty complete from what I saw.
> - multiboot2 extension to skip teminating boot services
> - mac HFS+ install
> - yeeloong 3A support (almost done)
> - grub-file
> - truecrypt
> - Andrey's inline inode patch
>=20
> In case anyone has unreviewed patches please inform me as soon as
> possible (mail could have been lost or I might have forgotten some of the=
m)
>=20

What is the state of new-autogen branch? That's something I'd
definitely welcome as autogen is not present in all distros which makes
maintaining patches that touch build system rather unpleasant.

--Sig_/i4+h/w9NnAE0BC8IM.q1ZZS
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlKU7VUACgkQR6LMutpd94whDQCdEhe9EW2QhdBCh6VQiciaCsth
+lsAn2RZgOM/trluY7RWbJUmEWmlt4OZ
=Nf3I
-----END PGP SIGNATURE-----

--Sig_/i4+h/w9NnAE0BC8IM.q1ZZS--

