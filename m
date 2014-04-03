Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVmAW-0001qE-CZ
	for mharc-grub-devel@gnu.org; Thu, 03 Apr 2014 14:15:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47475)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVmAL-0001TM-Vi
	for grub-devel@gnu.org; Thu, 03 Apr 2014 14:15:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVmAA-0001mo-BE
	for grub-devel@gnu.org; Thu, 03 Apr 2014 14:15:05 -0400
Received: from mail-lb0-x22c.google.com ([2a00:1450:4010:c04::22c]:61252)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVmAA-0001mR-2m
	for grub-devel@gnu.org; Thu, 03 Apr 2014 14:14:54 -0400
Received: by mail-lb0-f172.google.com with SMTP id c11so1649695lbj.31
	for <grub-devel@gnu.org>; Thu, 03 Apr 2014 11:14:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type;
	bh=9a6xVZ2n4MRQlKTIcYy06kfiM9B0Mv7pQV4ulDu1MCE=;
	b=fv6dih1mOn2ZzaOhjNGQYywpBtDzhkkJpRD1EAcusp0ulXn3NxDiaekpDCQ5cvdWoW
	Ae8rXOrqK9m7RFLvSImdCcKNEzivq5ya4yj0rHOyHeuCTcDZiiQnZRQb+e9fd1ycQ9iR
	MN2WaLfGCfpgIarTypgeuZVdIjasw4zeO/7XWD/Vcj8QUFFtcJfi0Nz3mQJCwl8M637e
	v6eJ58hlqi/c0B127V2ShaPUEALmebM/1eIZKvw9emDhmxOqJjwidf+G6emqBqdhe+tu
	zYxCBpcbPFRuqcviiEfPG+Xf8qpkixtficuMJUDeNzwn8CVmZ9ilKpiWJ4AJZzEg6PUi
	PRrw==
X-Received: by 10.152.87.71 with SMTP id v7mr5436911laz.10.1396548892874;
	Thu, 03 Apr 2014 11:14:52 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id am9sm5503938lac.11.2014.04.03.11.14.51
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 03 Apr 2014 11:14:51 -0700 (PDT)
Date: Thu, 3 Apr 2014 22:14:50 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] sort target list in grub-mkimage help output to make it
	easier to read
Message-ID: <20140403221450.71c5f509@opensuse.site>
In-Reply-To: <52A65723.3020107@gmail.com>
References: <1386422873-20547-1-git-send-email-arvidjaar@gmail.com>
	<52A65723.3020107@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/.nABX1QKHutt23Bm3k3u.hU";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22c
Cc: phcoder@gmail.com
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
X-List-Received-Date: Thu, 03 Apr 2014 18:15:15 -0000

--Sig_/.nABX1QKHutt23Bm3k3u.hU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Tue, 10 Dec 2013 00:49:55 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> What about similar architectures with dissimilar name? Like i386-efi and
> x86_64-efi ? And do we really want arm to come first with most common
> platforms ending somewhere in the middle?

That's exactly what grub-install does in help output. Any reason
grub-mkimage should behave differently?

--Sig_/.nABX1QKHutt23Bm3k3u.hU
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlM9pRoACgkQR6LMutpd94zybgCggqodRFlT8Am29KfukWGWlua8
IuIAnib3Tws2EcZrN7iC49N0IevmdXEP
=9s2Y
-----END PGP SIGNATURE-----

--Sig_/.nABX1QKHutt23Bm3k3u.hU--

