Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hT18L-0003PT-QL
	for mharc-grub-devel@gnu.org; Tue, 21 May 2019 05:32:33 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39434)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1hT18J-0003P8-Ls
	for grub-devel@gnu.org; Tue, 21 May 2019 05:32:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1hT18H-0000Fx-Oi
	for grub-devel@gnu.org; Tue, 21 May 2019 05:32:31 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::12]:17721)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1hT18E-00009t-7f
	for grub-devel@gnu.org; Tue, 21 May 2019 05:32:29 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1558431142;
	s=strato-dkim-0002; d=aepfle.de;
	h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
	X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
	bh=FGxgMmlT/1K7ngEsaG7dW/271W/u82t3qIT7DSJswlQ=;
	b=S/0GVN/fcVGg4vBxFFaqBj9OWofmAceO4A39eooKKGF8vC1VFtSJQ+NHJdPrn1xd0w
	79d7ZfPpKyNBeg5iA4EKjyifPNrwZ+c5mTcuRUmVNP6EwXe2Fq5JaLXowvo6EdEaomTm
	z3Zd6BQ5wddoWB/P+0SGehX++3qtJVR3Bn7O5cKVNSoQbPY8mt4C8/Kbkop/VgiYNVQd
	c2Kp0PF4l1B4kUk+UFUZCzWzB/xdpjs3p0baRHDNUUf89RnBIqz9yLIweWkvkDlmrPOk
	KmkGxjfhbvJ0kd1q+fkmI8di4C7W8V7uCW7hy0ZsRZTMN1qPIgC92OtuzgCBlvHeFDl4
	fJnA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4oc0Nr2ihluivcDRdyQYd1tcFv0/JdfdtvRXB+qTKkPmBD1yBGL"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 44.21 AUTH)
	with ESMTPSA id N09966v4L9WK5mc
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve secp521r1
	with 521 ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate);
	Tue, 21 May 2019 11:32:20 +0200 (CEST)
Date: Tue, 21 May 2019 11:32:18 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: grub.git fails to compiler after gnulib upgrade due to gettext
Message-ID: <20190521113218.1f4733e6.olaf@aepfle.de>
In-Reply-To: <20190521092317.4iefbsq3li2544hr@tomti.i.net-space.pl>
References: <20190520212638.236752eb.olaf@aepfle.de>
	<20190521092317.4iefbsq3li2544hr@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.05.14 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/gkTI6qj/D9mm5Z5hrDa+TrZ";
	protocol="application/pgp-signature"; micalg=pgp-sha1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::12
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
X-List-Received-Date: Tue, 21 May 2019 09:32:32 -0000

--Sig_/gkTI6qj/D9mm5Z5hrDa+TrZ
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Tue, 21 May 2019 11:23:17 +0200
schrieb Daniel Kiper <dkiper@net-space.pl>:

> Could you tell us more? OS version, etc...

Well, SLES11. But most importantly, the old gettext. Does gettext matter at=
 all with --disable-nls?

Olaf

--Sig_/gkTI6qj/D9mm5Z5hrDa+TrZ
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iF0EARECAB0WIQSkRyP6Rn//f03pRUBdQqD6ppg2fgUCXOPFogAKCRBdQqD6ppg2
fhrmAKDqBP4Rujm7+VasC3cz5PKbvxx8JgCaAssPJVsxrjCniRRNGSpJsq2X3Sg=
=ylQx
-----END PGP SIGNATURE-----

--Sig_/gkTI6qj/D9mm5Z5hrDa+TrZ--

