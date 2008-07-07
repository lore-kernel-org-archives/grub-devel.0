Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFsAq-0005S3-BN
	for mharc-grub-devel@gnu.org; Mon, 07 Jul 2008 10:58:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFsAo-0005OC-CN
	for grub-devel@gnu.org; Mon, 07 Jul 2008 10:58:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFsAm-0005Iw-Gg
	for grub-devel@gnu.org; Mon, 07 Jul 2008 10:58:37 -0400
Received: from [199.232.76.173] (port=52787 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFsAm-0005Ic-0s
	for grub-devel@gnu.org; Mon, 07 Jul 2008 10:58:36 -0400
Received: from mx1.apinc.org ([88.191.250.15]:53938 helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1KFsAl-0007dj-3p
	for grub-devel@gnu.org; Mon, 07 Jul 2008 10:58:35 -0400
Received: from mei67-1-81-56-34-227.fbx.proxad.net ([81.56.34.227]
	helo=[192.168.0.17])
	by smtp.apinc.org with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1KFs0O-0000b0-MX
	for grub-devel@gnu.org; Mon, 07 Jul 2008 16:47:53 +0200
From: Jean-Christophe Haessig <jean-christophe.haessig@dianosis.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-OfTg7aMwzZ+NJx8A7yO6"
Date: Mon, 07 Jul 2008 16:50:22 +0200
Message-Id: <1215442222.3238.157.camel@sycorax>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-Scan-Signature: d4663ec30b4d74b415a48fd84f675b26
X-auth-smtp-user: jean-christophe.haessig@dianosis.org 
X-abuse-contact: apinc-admins@apinc.org
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Still unable to install grub 2 on my lvm setup
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Jul 2008 14:58:38 -0000


--=-OfTg7aMwzZ+NJx8A7yO6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello,

I'm still trying to build and use the latest GRUB cvs version when there
seems to be some movement in the LVM field. There was a thread in the ML
three weeks ago and I tried it again, but I still get the same errors as
I got, back in January.

The system can be booted with a floppy where the latest GRUB was
installed, but the same version is unable to install itself on the hard
drive. It tries to =C2=ABembed=C2=BB the =C2=ABcore.img=C2=BB because the r=
oot is on LVM,
but reports that there is not enough space to do this.

I'm still puzzled about where GRUB wants to embed this image (after the
boot sector, it seems), but looking at the LVM structures it doesn't
seem to be any room there... Last January I couldn't get a clear answer
about this, neither if what I'm trying to do is even supported.

Thanks,
JC

--=-OfTg7aMwzZ+NJx8A7yO6
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBIci0uv04Nz8dVki8RAtM7AKC6s/g7MvEP/VQ7c+ssQumWLxLtUgCfUzWs
ETaDDs/TqZkfOxlz/ArMLIA=
=M5Aa
-----END PGP SIGNATURE-----

--=-OfTg7aMwzZ+NJx8A7yO6--



