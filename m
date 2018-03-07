Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eth1D-0007qZ-5g
	for mharc-grub-devel@gnu.org; Wed, 07 Mar 2018 16:54:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38363)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1eth1B-0007q4-7n
	for grub-devel@gnu.org; Wed, 07 Mar 2018 16:54:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1eth1A-000588-F1
	for grub-devel@gnu.org; Wed, 07 Mar 2018 16:54:37 -0500
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::2]:14265)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1eth19-00057A-UT
	for grub-devel@gnu.org; Wed, 07 Mar 2018 16:54:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1520459673;
	s=strato-dkim-0002; d=aepfle.de;
	h=Content-Type:References:In-Reply-To:Message-ID:Subject:Cc:To:From:
	Date:X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
	bh=usObSa7/TLzKDdp4owQ1dRsCvSKhNOpuoZOgAsi2nbo=;
	b=lwnZjwk1ZiRhsaimBgykaC5irFB4JD/ZDrvxN6YcGXt+zM4fonfTscdpO7HNN6rkfA
	rEnYKIumMnX/6f8g1xctDVl+KAnKoVD3kjE200/ZL85x769Qgm/LFjy23s6xLdTspkCW
	nj9gLqtiuoYauGigFn8POIT2FKm6pvMmoWGn+tyYKjac2FgxgYAbUBoJFmsvMahvEwsi
	WoBkN1bW2VBspS5NsesEuh9npWYEXuoMqeqygoL4W75iUPe0r20JkQ5JjOoMDdt+JSNL
	gim4wwxdrLRKQTrRvSaqMkCW6pK2ziC0DeoyA0o+Z6V3uI01r+vHDUJ/2OBDM5wpUuPU
	T/KA==
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4oc0Nr2ihluivsBRtyRe2qcrldJj63vYUTRQR/0RqPSgWq+RVwc
X-RZG-CLASS-ID: mo00
Received: from sender ([2001:a62:816:91ff:a572:884d:f51d:1a86])
	by smtp.strato.de (RZmta 42.19 AUTH) with ESMTPSA id L0854au27LsW96F
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve secp521r1
	with 521 ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate);
	Wed, 7 Mar 2018 22:54:32 +0100 (CET)
Date: Wed, 7 Mar 2018 22:54:28 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] grub-install: locale depends on nls
Message-ID: <20180307225428.06912cd4.olaf@aepfle.de>
In-Reply-To: <20180307213053.GA19421@router-fw-old.local.net-space.pl>
References: <20180306080526.24617-1-olaf@aepfle.de>
	<20180307213053.GA19421@router-fw-old.local.net-space.pl>
X-Mailer: Claws Mail 3.16.1 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	boundary="Sig_/1KhrR/FKZKZPdbg2gJuIlGm";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 07 Mar 2018 21:54:38 -0000

--Sig_/1KhrR/FKZKZPdbg2gJuIlGm
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Wed, 7 Mar 2018 22:30:53 +0100
schrieb Daniel Kiper <dkiper@net-space.pl>:

> Sorry, I do not like it. Please use "__attribute__ ((unused))" for the fu=
nction
> arguments and put #if/#endif around its whole body.

It is not just this function body, many more parts will be unneeded.
Really polluted the entire file with #if and __attributes__?

Olaf

--Sig_/1KhrR/FKZKZPdbg2gJuIlGm
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iF0EARECAB0WIQSkRyP6Rn//f03pRUBdQqD6ppg2fgUCWqBflAAKCRBdQqD6ppg2
fu0zAKCsjDgmdkDZgRh66i5GzaxzgOBK/gCgtkwOyn8x46utlifRyPKaxn2HinQ=
=phUz
-----END PGP SIGNATURE-----

--Sig_/1KhrR/FKZKZPdbg2gJuIlGm--

