Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ikdAd-0003h5-Al
	for mharc-grub-devel@gnu.org; Thu, 26 Dec 2019 19:07:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41448)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <DebBug@Think-Future.com>) id 1ikdAa-0003gc-Qz
 for grub-devel@gnu.org; Thu, 26 Dec 2019 19:07:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <DebBug@Think-Future.com>) id 1ikdAZ-0001dR-OE
 for grub-devel@gnu.org; Thu, 26 Dec 2019 19:07:56 -0500
Received: from tf.think-future.com ([193.7.177.244]:33761
 helo=think-future.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <DebBug@Think-Future.com>)
 id 1ikdAZ-0001WU-E5
 for grub-devel@gnu.org; Thu, 26 Dec 2019 19:07:55 -0500
Received: by tf.think-future.de (Postfix, from userid 114)
 id DF98140014; Fri, 27 Dec 2019 01:07:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=think-future.com;
 s=mail; t=1577405264;
 bh=GLOwKDTP1HODLPv/LKEe+MN/v3GpvhNI5CxNyX2OejE=;
 h=Date:From:To:Subject:From;
 b=3pDqua943kfMnJ372PXUCSUu2QO8WFKdja/xlL8yk7KczjJb1A27s56nfCTHAX7PU
 GmOxWrzm/9/NdDDhRktohepiT4q3rW1dwHYo+Zu5hjYw85FgmJzZixXf2qbcRiXEOI
 fuUsdUw/J+RGdpvqi2rJDkP/EMyCGDoaWS775jyU=
Date: Fri, 27 Dec 2019 01:07:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=think-future.com;
 s=mail; t=1577405264;
 bh=GLOwKDTP1HODLPv/LKEe+MN/v3GpvhNI5CxNyX2OejE=;
 h=Date:From:To:Subject:From;
 b=GJYeuwEci9lNkgl32obLALr6uiif6GGUfmAWzC+R9KK/bJwt0WKPKI93XbBnOFMwS
 GnOcBJWU3p9OrrNyxjyWffxiuK06Fz8SRprbFvfsEelX0ELr/vrXJc9X+G5un3C8L+
 ZDM5m2d6jEe4nf3rvCe9JrztMV+cVGQmy+1KyrQY=
From: DebBug <DebBug@Think-Future.com>
To: grub-devel@gnu.org
Subject: SSH into GRUB2
Message-Id: <20191227000735.GJ27729@think-future.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="54ZiyWcDhi/7bWb8"
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 193.7.177.244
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
X-List-Received-Date: Fri, 27 Dec 2019 00:07:58 -0000


--54ZiyWcDhi/7bWb8
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello grub-devel,

Is there any support for or are there any=20
intentions to support SSHing into GRUB2?

I realize this would require a network stack=20
to be integrated. Is this feasible with=20
reasonable effort? Would it be accepted at all?

The idea behind this is to be able to SSH into GRUB,=20
having remote unlock capability for true Full Disk=20
Encryption where /boot is equally encrypted.

Thanks for your input. Evaluations welcome ;-)

Happy holidays!

Nils

--54ZiyWcDhi/7bWb8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQGzBAABCgAdFiEEwf9apxeQ2+h5ycNrZbuCk7AhYlEFAl4FS0UACgkQZbuCk7Ah
YlHjqQwAsxbPXWz/r/F8stlvRH8K3QEwVoRioRRh4YM0dwIIzKGRSslp0bkLZj2x
vc2B9aZ2NuYXSCOamBqVtQybRIoS52ft9kz5sRctnEUlC2NdqXANdugEkM5RA2Vb
qRL/gUqKm/YKkeZFHyBMwXFWOD11UNjxr/DEKgq2jybOYE1ZtzSIAj5v4TS+/Ozi
kDrhpt0ptbkVSmSf90ybIMZT7/50R532Z6svezwlXORd6GVnyU8UEW0PCOMCEoos
xSdEGqqrBHmFO9+gpBOl+1uGMuEjU6iS8099ezso5GZWaVdXadUezkfO2PAG4/MX
gMHezeh8UpzjpL1P5/GYDwSVDXELNnO7ULTn/NiA9XrnaBLl4zjXVGngtl10w7YM
S2MScMymTWUl/HLqNza9rrMiSQ9PMo+2MfcQj/PYlbi/zny/x+NUFoYlKJmgENYj
NOSNdERzGWPpl8Ts6bef4hS08nuiY716wIuXcl/vHFoxwX0AYdegInE5HTBCiDZJ
f8ll9+ib
=jCEa
-----END PGP SIGNATURE-----

--54ZiyWcDhi/7bWb8--

