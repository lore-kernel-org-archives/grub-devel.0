Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYYLs-0003IH-55
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2013 05:34:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59451)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYYLh-0003HF-HQ
	for grub-devel@gnu.org; Tue, 22 Oct 2013 05:34:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYYLZ-0000U4-55
	for grub-devel@gnu.org; Tue, 22 Oct 2013 05:34:01 -0400
Received: from mail-ee0-x234.google.com ([2a00:1450:4013:c00::234]:60469)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VYYLY-0000TH-TL
	for grub-devel@gnu.org; Tue, 22 Oct 2013 05:33:53 -0400
Received: by mail-ee0-f52.google.com with SMTP id d51so1932023eek.25
	for <grub-devel@gnu.org>; Tue, 22 Oct 2013 02:33:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=3KyPpEfDK379ZX/Co4jWWW/P/l86lfutK1G4ZwPXLpQ=;
	b=ifGssDHbVYAhyUW2rofiZY2/fHyQY7WGbQiCZh10JIJR+R4wM0iE3F7Hv0Q80FOdpL
	Y7VpsF5XpI0Pj5DVIRVTiEOjPhxj+3jgdIwbI+iPQrG/+vdBZ1Q5yw+kHP9pHURG0gbO
	r32HheyL+VbugkfBwGoCpqE9iUqbDs0QhgylWK70uOANbAclh8MxhQzWSBpjzDAPq7HQ
	ZddHG/nSqe3r+70BIdQXntd8U4XRCPlnCGy66C8fGJE31JrtgzrCp1X75MDWcC2mpX/q
	jNf41xo3IsqvR32ZfAab6PAtDwbDI5B/Eu1r1B11pWRJ+JZ4lBeRC6V9fkWHSWxynF85
	QLqQ==
X-Received: by 10.14.104.5 with SMTP id h5mr7576445eeg.58.1382434432087;
	Tue, 22 Oct 2013 02:33:52 -0700 (PDT)
Received: from [10.2.131.241] (public-docking-pat-cx-mapped-0018.ethz.ch.
	[195.176.111.19]) by mx.google.com with ESMTPSA id
	u46sm54521949eep.17.2013.10.22.02.33.51 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 22 Oct 2013 02:33:51 -0700 (PDT)
Message-ID: <5266467F.2060508@gmail.com>
Date: Tue, 22 Oct 2013 11:33:51 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Experiments with git. Hold your commits for today
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2KVMXSBEPEMFLPFVJLHEP"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::234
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
X-List-Received-Date: Tue, 22 Oct 2013 09:34:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2KVMXSBEPEMFLPFVJLHEP
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

As was discussed previously, move to git is generally considered
positive with noone opposing it strongly. So I'll try to do the move.
5405 is the latest currect revision. I back up the whole bzr repo
including personal branches. After this I'll attempt to do git.
Depending on results I'll either move forward or rollback.


------enig2KVMXSBEPEMFLPFVJLHEP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJmRn8ACgkQNak7dOguQgkoYgD/Ws0DBYp21fLXjglb2WCdntpK
sqdJ1mvJMm1N3w8EwkQA/jMq06BeOnFKKBzUz0bKtO7okLp+rOKeKxHnOP5/FyQS
=puYW
-----END PGP SIGNATURE-----

------enig2KVMXSBEPEMFLPFVJLHEP--

