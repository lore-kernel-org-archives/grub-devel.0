Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCSRj-0006it-7N
	for mharc-grub-devel@gnu.org; Thu, 12 Mar 2020 14:20:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55830)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jCSRg-0006cS-2T
 for grub-devel@gnu.org; Thu, 12 Mar 2020 14:20:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jCSRf-000053-36
 for grub-devel@gnu.org; Thu, 12 Mar 2020 14:20:35 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::4]:30128)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jCSRe-0008Oq-Db
 for grub-devel@gnu.org; Thu, 12 Mar 2020 14:20:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1584037229;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=sjElgDnLvhpcD+4gWPdWo6/cuzdEMTiSLRF0AH38lAM=;
 b=qiyUnGHu3t2U6cCOuYPBQottCoobgqJRoRGXZLvg99J/ntaiQC/Lmun5MuNBT/rg02
 S93BPdDPfV7venTRfY02ChH90+2dWBFq0ymLBJ/oCWMuy8LAchma+ZzpmfS7rtQs91Cm
 nRd/WqoFCxS2HgH6GkQpL1Tc5n54NRhcOxxIk51ZXQ9wabogqtLHAcX4hxKupgRM+QJU
 lPiy81a53vnDLq2a0n9GAQ7WosB6zHwaO3Wp9DNlAjySdrwqsfoTTCRPzqPBRJdPNgP5
 PBQfCkpyWTtCGc2/obQO9r7wl4Uumkk3NwnTI9C036QM1B2+TrrqMUvFWpc6DAlFyMwQ
 XpWA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC44eztn93Z9OGdNZlwIP8Q=="
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 SBL|AUTH)
 with ESMTPSA id u021a0w2CIKSupL
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Thu, 12 Mar 2020 19:20:28 +0100 (CET)
Date: Thu, 12 Mar 2020 19:20:22 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: javierm@redhat.com, The development of GNU GRUB <grub-devel@gnu.org>,
 pjones@redhat.com
Subject: Re: compile error in master, restrict is missing
Message-ID: <20200312192022.047df1d8.olaf@aepfle.de>
In-Reply-To: <20200312180126.3am5lxggurokvffa@tomti.i.net-space.pl>
References: <20200311084433.65e9d369.olaf@aepfle.de>
 <20200311103908.comjbljgbtyfrnsf@tomti.i.net-space.pl>
 <20200311115957.6aa21344.olaf@aepfle.de>
 <c55d2220-f79a-803f-8681-7e57bfc7821b@redhat.com>
 <20200311164149.5763e1e5.olaf@aepfle.de>
 <b4348893-c6e0-cb1a-3044-3fbfb1ccb5ef@redhat.com>
 <20200312180126.3am5lxggurokvffa@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/fWS_=S29qZyisjGsRhWxPH="; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::4
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 12 Mar 2020 18:20:37 -0000

--Sig_/fWS_=S29qZyisjGsRhWxPH=
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Thu, 12 Mar 2020 19:01:26 +0100
schrieb Daniel Kiper <dkiper@net-space.pl>:

> Olaf, could you try the patch in the attachment?=20

Yes, this fixes the compile errors. Thanks.

Olaf

--Sig_/fWS_=S29qZyisjGsRhWxPH=
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5qfWYACgkQ86SN7mm1
DoBoWxAAkp+zdU6gm+Hc/gSW/SKBMie8ppkDg8+C1PYb+vlnPkYTM/oJOd4JUiV3
5MdJNHp6sOabIdfYHWxWZ9JdjdH7CWTPilulAJYnZS21xFLBXecZGDEZe++zXzL6
qEVIfDql0yqbhPzUnO/j8jdjRMDYL0j0PWlUvOjueA0U1CaQI9ZYRbbuhB0g/TYa
O0HXq24QyDhV7kje0RfR/4DC9Kbdm2oQQ+SNXAzhhXy0Et450anLGT2zKGmHTNSL
6o/pS3mPByX0AUXk966ZHMJJyNResP00ETR83zVJFP0jfkkxFK2/+YN3staRTuFP
NgOrN+v6qu+XBfSSI5Rct7hoMC2QDg7yOzMhNRpzot+RCETxZMg4UNSQwyVrMvnO
YyHg/pUKd+BMMLtlgiqem4kCz1STaRE3t06grctv3H4XyNGYpqfYBYW+GuC1XvPC
vDJNEfPdGm3z/0udLnJkfufy4IQahIbIi/EoC4AcrB4GRc5V9eLI2esWIvnDaYi/
OeQk46Euwmu07SHyW/Rz1un51jZd6Q72S/RpOFBZl+Iy7ZoUoCSFzy0kmZ0RxAoL
808tiXnCqiFcVeJN9o1LhauE8xilnaoxamgfBiAagLd7g7aFL4FaXCtvJoQGlokD
7EepUCjeTU+zc6K/3jgTzHnmLhMvWe+UZDZFiL8LrmNmibOKZH4=
=uXcT
-----END PGP SIGNATURE-----

--Sig_/fWS_=S29qZyisjGsRhWxPH=--

