Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLM3P-00019K-3F
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2020 03:20:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55339)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jLM3N-00019D-CY
 for grub-devel@gnu.org; Mon, 06 Apr 2020 03:20:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jLM3M-0007gZ-GF
 for grub-devel@gnu.org; Mon, 06 Apr 2020 03:20:17 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::5]:12179)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jLM3M-0007f9-AK
 for grub-devel@gnu.org; Mon, 06 Apr 2020 03:20:16 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1586157614;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=RQizaboVExMCEPiRyJaCIenfHVw1jd3ZmciaaGS1qSI=;
 b=rCQmwzIvUe37tPZc6yDEso5fSLTE95XUUREGIfKQClAh5b3NWeW007C4y7xVZNsnLH
 ABFEezfzcaKsX2l5wmvGZI6HdQbsWkk2ejWRWPlzq07ettkg5TBIWuu3qo16dvWnu6iK
 1JvOJgCpoYhPmJjYQuUZbiegEuIl82k9R6i+llHUrLyzfMnI/2KoKpwQMny9MCYretz3
 SepqWSGYfj6DiMZE/V3W4FOiu9OusDwI2GHzvnAC4TPB7D9vVF1bsMXYhh/z3R8tm67e
 TQyFXTaaE+ZuwsV03GgM1Kg0rDBcKLmUgRZgJPWru4kAmMunG9u94SiRHNDlvFF+Lqde
 OPbQ==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4AUztn93FPS2dyuYMluXQ=="
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.1 DYNA|AUTH)
 with ESMTPSA id 204e5fw367KEZzR
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Mon, 6 Apr 2020 09:20:14 +0200 (CEST)
Date: Mon, 6 Apr 2020 09:20:12 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v1] http: return error on unhandled HTTP error responses
Message-ID: <20200406092012.242d5db5.olaf@aepfle.de>
In-Reply-To: <20200326193647.wfjjtjcmpftbkzy2@tomti.i.net-space.pl>
References: <20200317185614.7506-1-olaf@aepfle.de>
 <20200325185547.2pknd54rlihbrf3v@tomti.i.net-space.pl>
 <20200325203038.0eb13c46.olaf@aepfle.de>
 <20200326193647.wfjjtjcmpftbkzy2@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/BiLkUBW4zpn6skX17jH9e=c"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::5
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
X-List-Received-Date: Mon, 06 Apr 2020 07:20:18 -0000

--Sig_/BiLkUBW4zpn6skX17jH9e=c
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Thu, 26 Mar 2020 20:36:47 +0100
schrieb Daniel Kiper <dkiper@net-space.pl>:

> May I ask you to do the change for 404 and test it too? If it works
> please post a new patch.

I think "http" needs more surgery. It happens to work despite the (apparent=
ly) bogus error handling. But I do not have time to work on this now.

Olaf

--Sig_/BiLkUBW4zpn6skX17jH9e=c
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl6K2CwACgkQ86SN7mm1
DoACfQ/6An3lWg5KmcPwKMOWzssa/nNWAV70uyuMfgsxxUHYsmVxPawrPwaKrsfm
61Q0bln7BczyKgAgCrvrlF0uugk+2MKHMSU+rBpkaJ9y1g+fxPNaXjvBnZ/M0hEA
d+XvEgqMTXp+cHx+G7fAIrRJ/GEgc0FuRykJOX03JMb/OT13u+gYCUxGgdeSpgqN
faf9D09uFvFEdrz999CEJQFD0//q1SF2jOA5U5WpRTbtC9xbQshUIg4jTF8WM+Db
8XARJtAlZI+c5V2tFkboyDJrIfnRH7H6uQrN2uABEB769Xb+8Ka6xpHRjBFuE/0M
pCchQoPdEhBirPUOs1yBDvWytaqBgihRnAs8X9f5BgUpY7ISO3rzXjlBgKMUYRIM
W6pSVJo7aFr0hKmDs63BIKQmHff145Kfe2Wx7y80Qjhdc9IP9q0L4F98jGVIJ4tV
5VCJuME0pSd6Qa/R61eIqqteIYlvK/qRJwNEaaqIYuwZ2sEJJ0oqzXwyAMIXj8r2
H7+pft9TrTfiXgwWlcgni1fPYhcBy6H7uuLwBJMPAJRUOufahxhqVynp+a5zSy97
U81Kf2h2jQ5swLAE6bQoUY8cr8bU/aMDKNkJHpmr46aiudgyvRi5mSRXFS2TAzyK
37DCo/iCdyvPU9dnXsvzNOU6oLQtnGwqfx4pP4aYOUUfGp+PpgQ=
=tjqQ
-----END PGP SIGNATURE-----

--Sig_/BiLkUBW4zpn6skX17jH9e=c--

