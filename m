Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cCptd-0001EX-Me
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2016 10:37:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52448)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1cCptc-0001EJ-42
	for grub-devel@gnu.org; Fri, 02 Dec 2016 10:37:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1cCptX-0002HS-QI
	for grub-devel@gnu.org; Fri, 02 Dec 2016 10:37:08 -0500
Received: from mo6-p04-ob.smtp.rzone.de ([2a01:238:20a:202:5304::4]:19538)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1cCptX-0002GP-Ft
	for grub-devel@gnu.org; Fri, 02 Dec 2016 10:37:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1480693020;
	l=691; s=domk; d=aepfle.de;
	h=Content-Disposition:Content-Type:MIME-Version:Subject:To:From:Date;
	bh=HJ85b78mi/zfdpGsQNnXjkkcNFN9pVeZ98z8EWCO6u4=;
	b=iRts2sXWQM6GWGOuFfhutpQs7h+BqOmO+vP7O9v8uo3hGMPoTAGZTNuzwTiC/WZdF3
	IdOW8G6RJbbzEmKVfeZGTiupiF8wvpe/oKYXbO9Da0cJTM9ggIO/hWFoS5LbrXP9lutq
	dv34cTDVyI1VwgsEdSpuicMnLxOCXChs+sRcY=
X-RZG-CLASS-ID: mo04
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+zrwiavkK6tmQaLfoxNM57Q/BzQY4OEOycEc=
Received: from probook (aftr-62-216-207-245.dynamic.mnet-online.de
	[62.216.207.245]) by smtp.strato.de (RZmta 39.10 SBL|AUTH)
	with ESMTPSA id 908dc1sB2EptFEU
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve secp521r1
	with 521 ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Fri, 2 Dec 2016 15:51:55 +0100 (CET)
Received: by probook (Postfix, from userid 1000)
	id 0204A50BD8; Fri,  2 Dec 2016 15:51:54 +0100 (CET)
Date: Fri, 2 Dec 2016 15:51:54 +0100
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: consumer of mtime in grub-mkstandalone.c:add_tar_file
Message-ID: <20161202145154.GA8718@aepfle.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="qMm9M+Fa2AknHoGS"
Content-Disposition: inline
User-Agent: Mutt/1.7.1 (6878)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2a01:238:20a:202:5304::4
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
X-List-Received-Date: Fri, 02 Dec 2016 15:37:09 -0000


--qMm9M+Fa2AknHoGS
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Who is the consumer of the tar archive generated in util/grub-mkstandalone.c?
Why would that consumer need the current mtime of the added file?
It breaks what Debian sells as "reproducible builds".
I think the call to grub_util_get_mtime in add_tar_file should be removed.

Olaf

--qMm9M+Fa2AknHoGS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iFwEARECAB0WIQSkRyP6Rn//f03pRUBdQqD6ppg2fgUCWEGKhwAKCRBdQqD6ppg2
fmqXAJiTfWmns9b34il5kpYTqPRI8v7BAKC2ga+bMlV9rmC8Vn2z9mw7NDEqPQ==
=j+0P
-----END PGP SIGNATURE-----

--qMm9M+Fa2AknHoGS--

