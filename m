Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VmSHn-00036i-JW
	for mharc-grub-devel@gnu.org; Fri, 29 Nov 2013 12:55:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41468)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VmSHd-0002vY-9a
	for grub-devel@gnu.org; Fri, 29 Nov 2013 12:55:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VmSHU-0001LE-Kd
	for grub-devel@gnu.org; Fri, 29 Nov 2013 12:55:17 -0500
Received: from mail-la0-x231.google.com ([2a00:1450:4010:c03::231]:49941)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VmSHU-0001J6-Cs
	for grub-devel@gnu.org; Fri, 29 Nov 2013 12:55:08 -0500
Received: by mail-la0-f49.google.com with SMTP id er20so6873814lab.22
	for <grub-devel@gnu.org>; Fri, 29 Nov 2013 09:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=hWiLPFEM87P8hKrbCPrCY4vpZsXIJ+X5jfFKoUS4ZV0=;
	b=QHbkl1aVDtglgtxHAKM1wKdPW6EdUtXlyQMTYo3/hm2t+yxFwr2kUZoDtwI0iWZmBK
	AYzSRj5wJJM0wGnqXAq63ExzUgod14YT5FC+hQurb9RZtISMJJZOxK5Nq5LoQnnq3oFa
	tLk+cFK+9BNLctqqtdhPI1uzpT2Xu/G5jOJv/f1ejmUud8q1IhvsxX95gEUvsbCAgrZq
	f4rx1xFS7DSfyIuvH378nsrk56uwJJPz82kx2RhyNbOJ0PWk+YO9RQ9VCK8IdOsIBrmg
	GjQWlTmTrCUg1BhTM1Nd/iLhfjcbUr1GVvHYAarDj+zvkZSAsa2j+qcQWx2qYnFSmKO/
	Jnsw==
X-Received: by 10.152.203.168 with SMTP id kr8mr1506812lac.44.1385747707094;
	Fri, 29 Nov 2013 09:55:07 -0800 (PST)
Received: from opensuse.site (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134])
	by mx.google.com with ESMTPSA id xl4sm61281047lac.9.2013.11.29.09.55.05
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 29 Nov 2013 09:55:06 -0800 (PST)
Date: Fri, 29 Nov 2013 21:55:05 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: 2.02 Release roadmap
Message-ID: <20131129215505.69e1c34a@opensuse.site>
In-Reply-To: <52938FB1.3000108@gmail.com>
References: <52938FB1.3000108@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/9V47V+jYPo2vRUDFcc_0r44";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::231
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
X-List-Received-Date: Fri, 29 Nov 2013 17:55:25 -0000

--Sig_/9V47V+jYPo2vRUDFcc_0r44
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Mon, 25 Nov 2013 18:58:09 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> - Andrey's inline inode patch
>=20

Should I commit it? I will be off next week and not sure how much time
I will have over next week until 16 December.

--Sig_/9V47V+jYPo2vRUDFcc_0r44
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlKY1PkACgkQR6LMutpd94we5QCdFWPfnRUKpmWCaDcR5NEFIh3J
EEwAn2HtnIDEQ4q6IVW9swAxhFrv3NUg
=KAGG
-----END PGP SIGNATURE-----

--Sig_/9V47V+jYPo2vRUDFcc_0r44--

