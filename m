Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hSnw6-0006hm-36
	for mharc-grub-devel@gnu.org; Mon, 20 May 2019 15:27:02 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33025)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1hSnw4-0006hO-1Z
	for grub-devel@gnu.org; Mon, 20 May 2019 15:27:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1hSnw2-00021C-LK
	for grub-devel@gnu.org; Mon, 20 May 2019 15:26:59 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::11]:19009)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1hSnw0-0001y9-BN
	for grub-devel@gnu.org; Mon, 20 May 2019 15:26:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1558380409;
	s=strato-dkim-0002; d=aepfle.de;
	h=Message-ID:Subject:To:From:Date:X-RZG-CLASS-ID:X-RZG-AUTH:From:
	Subject:Sender;
	bh=gPmbELOw040fk9bFKrATL1X9K1jm5VpwpZw0aSDsd6I=;
	b=Hkhcrj/3bly9F2/OyV4ZpheAjS0aw0nFcZS22ct5MAW+PzWhPzFlRMMBLlvBfnz8B/
	mpHvEKOOATmUrgy2T4Mq+Pl5oMbJxXyzxaIlvbBOXKMv1isD8U/lxkYjwqxWO28eAUo6
	NlCaFK5Y2p7bBKvrQfNuaR9BxNCoEX54pihmYRTbex+LzAgSlS+Ww2qMfw1WK7DnwStq
	ch/0CuYCpG0OKc83yey9aEhhojiZKiZQb5gmawSnQGh0QjB1adJLItD+ltVw0MS3sK7U
	utajREWQxVxQB8ClYkc0HXfycQgUQFid46LRiqbRL0fSCcAoYYHkW8ExRrcQX/GHn1pL
	JKiw==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC4oc0Nr2ihluivcDRdyQYd1tcFv0/JdfdtvRXB+qTKkPmBD1yBGL"
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 44.21 AUTH)
	with ESMTPSA id N09966v4KJQm3a5
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve secp521r1
	with 521 ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Mon, 20 May 2019 21:26:48 +0200 (CEST)
Date: Mon, 20 May 2019 21:26:38 +0200
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: grub.git fails to compiler after gnulib upgrade due to gettext
Message-ID: <20190520212638.236752eb.olaf@aepfle.de>
X-Mailer: Claws Mail 2019.05.14 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/FI.DutwYSLF2pecOlcW6xET";
	protocol="application/pgp-signature"; micalg=pgp-sha1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::11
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
X-List-Received-Date: Mon, 20 May 2019 19:27:01 -0000

--Sig_/FI.DutwYSLF2pecOlcW6xET
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Since the upgrade of gnulib grub.git#master fails to compile if gettext is =
"too old". This also happens with configure --disable-nls:

+ bash bootstrap --gnulib-srcdir=3D./grub-core/lib/gnulib --skip-po --no-gi=
t --no-bootstrap-sync
bootstrap: Error: 'gettext' version =3D=3D 0.17 is too old
bootstrap:        'gettext' version >=3D 0.18.3 is required

Is there a way to fix this before release?

Olaf

--Sig_/FI.DutwYSLF2pecOlcW6xET
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iF0EARECAB0WIQSkRyP6Rn//f03pRUBdQqD6ppg2fgUCXOL/bgAKCRBdQqD6ppg2
ft5mAJ9VWsdTf9jpIgWjFQ8YiAOQj0sERACg4QvdB6tOCScb+yqFxwOn0EF6MMs=
=Mu3c
-----END PGP SIGNATURE-----

--Sig_/FI.DutwYSLF2pecOlcW6xET--

