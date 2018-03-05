Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1estl4-0001o6-Nb
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2018 12:18:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44882)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1estl1-0001mo-RF
	for grub-devel@gnu.org; Mon, 05 Mar 2018 12:18:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1estl0-0008TQ-V2
	for grub-devel@gnu.org; Mon, 05 Mar 2018 12:18:39 -0500
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::9]:17494)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1estl0-0008Sw-CO
	for grub-devel@gnu.org; Mon, 05 Mar 2018 12:18:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1520270315;
	s=strato-dkim-0002; d=aepfle.de;
	h=Content-Type:References:In-Reply-To:Message-ID:Subject:Cc:To:From:
	Date:X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
	bh=xkLBM6gY891pX+Y3gZnlm2oc/sSqRNcJ2LId1lwHc0U=;
	b=efSND3aVfht7yalGgcI+vysQqWRU4mnxl/cnnHQO3XRTZfrwEfm/jMJ26WDZ3kD1dA
	u9EfM97XoWokicPnxxfgbM4z47kbAtR29zzbg9H0zMmt5WChsvfvPjsRvdH8Sihc/2nn
	yw4kZ1TjX+q9vaLJT/9SZAv0IsvbwL46Y9zQ2sTRF3tzdPquUL7KtJyGP9B4W1Hg+KIe
	LXx+RKOgDgub1pKmpGJwNNDm5+R1FJ+HVD4+Afwgez7+qKwFvYWQyjDWw1iCv1oksCZp
	iqbiM1z06lPdtRSyWI1J0BAcw4ek4QsuLZ/YkyMNjeR/1VowKCZUDD7/zqClOh4a3IGi
	cgeQ==
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4oc0Nr2ihluivsBRtyRe2qcrldJj63vYUTRQR/0RqPSgWq+RVwc
X-RZG-CLASS-ID: mo00
Received: from sender ([2001:a62:816:91ff:a572:884d:f51d:1a86])
	by smtp.strato.de (RZmta 42.19 AUTH) with ESMTPSA id L0854au25HIZw9z
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve secp521r1
	with 521 ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate);
	Mon, 5 Mar 2018 18:18:35 +0100 (CET)
Date: Mon, 5 Mar 2018 18:18:30 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-install: locale depends on nls
Message-ID: <20180305181830.253b2739.olaf@aepfle.de>
In-Reply-To: <20180305162312.GC27749@router-fw-old.local.net-space.pl>
References: <20180227083920.24703-1-olaf@aepfle.de>
	<20180305162312.GC27749@router-fw-old.local.net-space.pl>
X-Mailer: Claws Mail 3.16.1 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	boundary="Sig_/ahX0vdAkmZ/kH=o9lhZXCH5";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::9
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
X-List-Received-Date: Mon, 05 Mar 2018 17:18:40 -0000

--Sig_/ahX0vdAkmZ/kH=o9lhZXCH5
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Mon, 5 Mar 2018 17:23:12 +0100
schrieb Daniel Kiper <dkiper@net-space.pl>:

> On Tue, Feb 27, 2018 at 09:39:20AM +0100, Olaf Hering wrote:
> > +grub_install_copy_nls(const char *src, const char *dst) =20
> Does not compiler complain that arguments are unused if ENABLE_NLS is not=
 defined?

There are indeed a few non-fatal warnings after the change.

> > +#if (defined (GRUB_UTIL) && defined(ENABLE_NLS) && ENABLE_NLS) =20
> Is not "#if defined(GRUB_UTIL) && defined(ENABLE_NLS)" sufficient?

I copied that from elsewhere.

Will send v2 shortly.

Olaf

--Sig_/ahX0vdAkmZ/kH=o9lhZXCH5
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iF0EARECAB0WIQSkRyP6Rn//f03pRUBdQqD6ppg2fgUCWp175gAKCRBdQqD6ppg2
flpEAJ4s+v/wWzje5Pdk0o13LAXezs/ghwCfbBYqrAbrOCFQ479xFz4ZMHmfA+8=
=tN2N
-----END PGP SIGNATURE-----

--Sig_/ahX0vdAkmZ/kH=o9lhZXCH5--

