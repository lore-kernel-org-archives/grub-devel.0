Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBz7A-00069c-4F
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2020 07:01:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51847)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jBz77-000691-Er
 for grub-devel@gnu.org; Wed, 11 Mar 2020 07:01:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jBz76-0002r6-GT
 for grub-devel@gnu.org; Wed, 11 Mar 2020 07:01:25 -0400
Received: from mo6-p01-ob.smtp.rzone.de ([2a01:238:20a:202:5301::1]:12991)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jBz76-0002pf-9l
 for grub-devel@gnu.org; Wed, 11 Mar 2020 07:01:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1583924482;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=oLwYLq1fFZmuJ/4LCznVDNQjGsukM9VAI5UPZxtGH9M=;
 b=DVvXafkiqUkosdbbyUVQEsq4ZDoBY4tqJ43yRpMv6matZal5Rv29PrT9nriNw8SgKb
 TfYepLDWwJzN28s3s2DuvW2h0dnE0jFyoSksDs01CExQdq0tSQ4BdtB5vlpxJN2P3d2d
 IkjexF0E46G9irbNPtaCqZdplwrDNRy5HnlqVoouidc3zpLy5uq7cgOi7IyEAsHLrSAC
 vb+K58jHDDtLBKDOUdQgmZGcQS+En5T8TwbhPTftU2E8mjRFa1brpPh5f+oFX3U9+z90
 nsCsEOd+tuY2Mk2Qzc5QuLWg9DM6baJ1Sr9lQG3Z3r1bh7CWpp2k9M29bV72WH8O+YI5
 g3Og==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4kV1cX92EW4mFvNjTRB"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 AUTH)
 with ESMTPSA id u021a0w2BB1InB7
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 11 Mar 2020 12:01:18 +0100 (CET)
Date: Wed, 11 Mar 2020 12:01:16 +0100
From: Olaf Hering <olaf@aepfle.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>, pjones@redhat.com
Subject: Re: compile error in master, restrict is missing
Message-ID: <20200311120116.1b3a1130.olaf@aepfle.de>
In-Reply-To: <f88b8a05-ab38-f213-c95b-f313834dff35@physik.fu-berlin.de>
References: <20200311084433.65e9d369.olaf@aepfle.de>
 <20200311103908.comjbljgbtyfrnsf@tomti.i.net-space.pl>
 <f88b8a05-ab38-f213-c95b-f313834dff35@physik.fu-berlin.de>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/s0emFUS/ETvqRl=kl_RB=Eg"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5301::1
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
X-List-Received-Date: Wed, 11 Mar 2020 11:01:26 -0000

--Sig_/s0emFUS/ETvqRl=kl_RB=Eg
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Wed, 11 Mar 2020 11:56:27 +0100
schrieb John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>:

> Which version of SUSE Linux is that, in case I want to reproduce that?

SLE_12 and Leap 42.3, everything with gcc-4.8. I may be able to work around=
 it by using a newer compiler.

Olaf

--Sig_/s0emFUS/ETvqRl=kl_RB=Eg
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5oxPwACgkQ86SN7mm1
DoDWBQ/+KvPwx8AokKkUJtLmLHBnGNu6QlCJvrJgYKZ+fdrTBV7fI6Td6SVhLxVb
eIPUksc2g1wo3JVY8ghZ+rhlGDa9AZiZoMudnc9gxzResFclol973jTL9B3DMkW2
MvpoEY3IHZHRnS1svZmXTLR9Ideb3c2XJv4jOoUFM7mxpOD9QQSMJCRDpqr+lI9o
yFpLo2Y9JOpiF1XPb9SdHV/V4CV/Ul6u5IsD9qsazeZPj8OrPsjJjk0rOLRg0ROc
F9bKrO64ctCRzeg0aEc+EDEnW/YqqslPpEYGH0l8lS6DcqvwCXkDPZEnARFPIhBd
banAFQRxxOQRwHJ4jwHnErX//7OumcOFfIv3A0bo45fpJcw/A7r84IMBGGioGye7
hfsKXu14eS4DEJgY/mLZDnvTNLWpKsf2IQSJFEwzD51u73YtNJTtnZxuFcnQMm+v
nXQVzvCLXq7wpdxtCRmjBuNk+V6XHjv7rjogv9fe9LBXZ+mAQd/2zstpkPnfkEt/
7ziLs7GemdJ95x2F4YDeoYjKJdX/KvTtoHxyFJD5nz7Qw1SqjG4PosAdIvJdi8B8
rXlER2t08shUjefbftcdni6XT1YE5s5XStEkMlVlK/6Op5P0Nvd80uTuGM35yAL1
i3yZXh8Ypi4Qch7CL2XezbOGEo5KyBvchjuvZyGr+GyIh0PfmKY=
=B8Hx
-----END PGP SIGNATURE-----

--Sig_/s0emFUS/ETvqRl=kl_RB=Eg--

