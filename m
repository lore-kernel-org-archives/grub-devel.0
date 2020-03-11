Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBz6D-0005hd-9h
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2020 07:00:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51667)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jBz6A-0005gD-ED
 for grub-devel@gnu.org; Wed, 11 Mar 2020 07:00:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jBz65-0002Br-Ba
 for grub-devel@gnu.org; Wed, 11 Mar 2020 07:00:26 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::3]:13826)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jBz63-00024d-Sz
 for grub-devel@gnu.org; Wed, 11 Mar 2020 07:00:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1583924417;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=UpXX0qzP1cSJovJWJ2/HhQzPi93lcmpGSNqZT/Ct/5I=;
 b=cWm2lDez9b/SNiNN7snWPaHvWcawRzinb4EExQdaghl/jxl0R4j/bHgDUvRb8huUxK
 j+uanQB9/jWGUMtJB4Zn594gCr5SDxEhB8VPyC4YyqjHvIfwoAdwDJBrorc7a+dCpcoX
 Tq686ITSi+HMTQD1bJjnj8RA0A/ItOp2fYphNpfIzk0ynHY7B1fz27YpuOawMgczYZx0
 6vhiHhMjVEdYREqGLZ8lTaw6n1QJPGwTkLswLqS+sBty2SBjGhyn3PDMmP3JU1sie9MS
 akUkwWOFya1VQnonR/l8MAANi92JES16lDAiLgoGyacPQ7IkCcEkfLSRScGYGjshhWYR
 67HQ==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4kV1cX92EW4mFvNjTRB"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 AUTH)
 with ESMTPSA id u021a0w2BB08nAU
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 11 Mar 2020 12:00:08 +0100 (CET)
Date: Wed, 11 Mar 2020 11:59:57 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, pjones@redhat.com
Subject: Re: compile error in master, restrict is missing
Message-ID: <20200311115957.6aa21344.olaf@aepfle.de>
In-Reply-To: <20200311103908.comjbljgbtyfrnsf@tomti.i.net-space.pl>
References: <20200311084433.65e9d369.olaf@aepfle.de>
 <20200311103908.comjbljgbtyfrnsf@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/wIS5kvsaoMAsgNZ7d8nvp64"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::3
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
X-List-Received-Date: Wed, 11 Mar 2020 11:00:28 -0000

--Sig_/wIS5kvsaoMAsgNZ7d8nvp64
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Wed, 11 Mar 2020 11:39:08 +0100
schrieb Daniel Kiper <dkiper@net-space.pl>:

> Nothing suspicious pooped out. I expect that the issues you are
> hitting are related to set of configure flags which you are using.

It turned out --disable-mm-debug does for some reason fix the build with gc=
c7. But building with gcc48 does still trigger the failure.=20

Olaf

--Sig_/wIS5kvsaoMAsgNZ7d8nvp64
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5oxK0ACgkQ86SN7mm1
DoCRIQ/+LKamKc2wcu11+dq3tV1WKni7WJvngcndhb3MuAAPYJh4VJd6hcrxITPS
2mwtSzDBXUCgjavsbpIRduIq+yk+6xVNWJ+XKdgukid0pxxHnaZA9gKJ0GZnv+sr
zIXzgXQF9W5R6rOe0OWsW7bHv2R4FkIH/CARFcKxiYEqCYddNVL4JPdeF9S3qxEx
ARFISkPtc89EtvKRRAg+U7T3BZVE8yhFPm5zMLhPNUUnEgO8e5NPpw5hMSkowxQW
7HXUZoIhkuwdW/8SZlbNvWRWhlWGlL5bVzb7L08s8xD4r+kDM6LyGz5cINnbSgYQ
BZBC7xmquiuO0Gs1g6EseWIHTYK9Ga3vleKsrxDIbXURhbR7unQu2pu4DAh5UuAf
Opfk5G5sfKwWLtZfcmR+K7BD+kQrrn2EroWZX4qjlEPGqlGhOmyL0gOWZyptxmSP
9uSTV2LSzuZGR8Y0xnFF/HWxY61Sy1wwrOKYHgDTTvX8Zcpb6waYt5u063bUZPH6
cfF5CdBTdT7kel/bBUL65S2Uv3CPD73j1STapXIHou/eIvkOgPeQpk5JO25GFfyl
JBAbjutDc0PyMHH5Abb/5sv/Oi1jbSiJhB+IuQc9dT1KIT+cytBbgq/IYrz/mpzu
0eZtZYggA20spdkGt4p2mhbc0tfH8lGTz8gYYmgU4ZkJ6Nh/4os=
=z+WB
-----END PGP SIGNATURE-----

--Sig_/wIS5kvsaoMAsgNZ7d8nvp64--

