Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hT1jP-00057l-Ty
	for mharc-grub-devel@gnu.org; Tue, 21 May 2019 06:10:52 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47706)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1hT1jN-00051g-2N
	for grub-devel@gnu.org; Tue, 21 May 2019 06:10:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1hT1jM-0003V3-BE
	for grub-devel@gnu.org; Tue, 21 May 2019 06:10:49 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::6]:20871)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1hT1jK-0003M9-4I
	for grub-devel@gnu.org; Tue, 21 May 2019 06:10:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1558433443;
	s=strato-dkim-0002; d=aepfle.de;
	h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
	X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
	bh=v2YuaJPBaL6d9CXV09wvVm2E4Q6Fwts/voz11np0BO8=;
	b=TRIi5sPBm/6xLQ1azsnLmtVkOZudCuUlDeKMyI24oRiWmmReEaURRLGhDpcwFTgAP9
	GP4pklXsdxc54aa/NtKfYWXmxeDotXctj1T6XbasgCWkBLXHHBCr0Fb84Kp3hF9In1tH
	VKPRWDTbHBKASq681gt3wq8BtMFb1B+u8rTqxHkJZs+RejJ6PDW3ShQWdvTHhlRrhycK
	zrQGLismtMbL3D3OfqFDHSztcex7OO1HbY92RBLO2ZKlCL+DcPTxZPNcqymIz7k0k89B
	p/UB/i4nsU3+ipOVwEsBq6XZmYrXBNzduJH2gJWWuQEUNb2GgAsj1vmNm3ZNzRhNYgLz
	R5xw==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4oc0Nr2ihluivcDRdyQYd1tcFv0/JdfdtvRXB+qTKkPmBD1yBGL"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 44.21 AUTH)
	with ESMTPSA id N09966v4LAAd60S
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve secp521r1
	with 521 ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate);
	Tue, 21 May 2019 12:10:39 +0200 (CEST)
Date: Tue, 21 May 2019 12:10:33 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: grub.git fails to compiler after gnulib upgrade due to gettext
Message-ID: <20190521121033.3fdc37c7.olaf@aepfle.de>
In-Reply-To: <20190521114932.1362f99c.olaf@aepfle.de>
References: <20190520212638.236752eb.olaf@aepfle.de>
	<20190521092317.4iefbsq3li2544hr@tomti.i.net-space.pl>
	<20190521113218.1f4733e6.olaf@aepfle.de>
	<20190521114932.1362f99c.olaf@aepfle.de>
X-Mailer: Claws Mail 2019.05.14 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/oyFEzcgWQ..rQ.XwhUL3Ko4";
	protocol="application/pgp-signature"; micalg=pgp-sha1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::6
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
X-List-Received-Date: Tue, 21 May 2019 10:10:50 -0000

--Sig_/oyFEzcgWQ..rQ.XwhUL3Ko4
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Tue, 21 May 2019 11:49:32 +0200
schrieb Olaf Hering <olaf@aepfle.de>:

> Maybe gnulib has just no concept of --disable-nls in the project it serve=
s?

Even if I disable the gettext checks, there is no check to enforce a new en=
ough autoconf.
For short, the toolchain must be updated for the upcoming grub2. Both are n=
ot runtime dependencies, so it can not be considered a problem.

Olaf

--Sig_/oyFEzcgWQ..rQ.XwhUL3Ko4
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iF0EARECAB0WIQSkRyP6Rn//f03pRUBdQqD6ppg2fgUCXOPOmQAKCRBdQqD6ppg2
fq65AKDxJsrnDOOCdZdkxNiUbdtGaEKmXgCg8yMO3A5EXT7F3SnZO2A8iNUU8vE=
=CuHn
-----END PGP SIGNATURE-----

--Sig_/oyFEzcgWQ..rQ.XwhUL3Ko4--

