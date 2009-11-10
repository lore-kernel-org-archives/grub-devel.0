Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7uhA-0006eo-89
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2009 12:39:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7uh8-0006cB-A7
	for grub-devel@gnu.org; Tue, 10 Nov 2009 12:39:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7uh3-0006T1-8I
	for grub-devel@gnu.org; Tue, 10 Nov 2009 12:39:53 -0500
Received: from [199.232.76.173] (port=38441 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7uh3-0006Sy-1a
	for grub-devel@gnu.org; Tue, 10 Nov 2009 12:39:49 -0500
Received: from esemetz.metz.supelec.fr ([193.48.224.212]:60014)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1N7uh2-0000Rh-HB
	for grub-devel@gnu.org; Tue, 10 Nov 2009 12:39:48 -0500
Received: from mx1.metz.supelec.fr (mx1.metz.supelec.fr [193.48.224.216])
	by esemetz.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nAAHdkDE028673
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 18:39:46 +0100
Received: from [127.0.0.1] (duboucher.rez-metz.supelec.fr [193.48.225.222]
	(may be forged))
	by mx1.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nAAHdfTt004546
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 18:39:41 +0100
Message-ID: <4AF9A51A.8020702@duboucher.eu>
Date: Tue, 10 Nov 2009 18:38:34 +0100
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.23 (Windows/20090812)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091109010422.GA23417@thorin>
	<4AF885EE.7000709@duboucher.eu>	<4AF88AEF.8010102@gmail.com>	<ca0f59980911092139j243ea3a0r84981345010051cf@mail.gmail.com>	<ca0f59980911100028g696e1067n4a16f24d03e10d05@mail.gmail.com>	<ca0f59980911100046s39ca6a90ta69c686f2466d444@mail.gmail.com>	<ca0f59980911100052l366af89eje38b4fd86ad7febd@mail.gmail.com>	<ca0f59980911100105tc4f2acau4ef52f62600230d@mail.gmail.com>	<ca0f59980911100437w7b6f8bcdi5519bf199496be7d@mail.gmail.com>	<4AF977DD.5090801@duboucher.eu>
	<2e59e6970911100727w2373bedch7691bd8d15edf646@mail.gmail.com>
In-Reply-To: <2e59e6970911100727w2373bedch7691bd8d15edf646@mail.gmail.com>
X-Enigmail-Version: 0.96.0
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=UTF-8
X-Virus-Scanned: ClamAV 0.94.1/10005/Mon Nov 9 21:23:43 2009 on
	mx1.metz.supelec.fr
X-Virus-Status: Clean
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(esemetz.metz.supelec.fr [193.48.224.212]);
	Tue, 10 Nov 2009 18:39:46 +0100 (CET)
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(mx1.metz.supelec.fr [193.48.224.216]);
	Tue, 10 Nov 2009 18:39:46 +0100 (CET)
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by esemetz.metz.supelec.fr
	id nAAHdkDE028673
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Imminent bugfix release (1.97.1)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 10 Nov 2009 17:39:54 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

richardvoigt@gmail.com a =C3=A9crit :
>
>  for (it =3D retval =3D 0; it < PASSPHRASE_MAXSIZE; it++, input++, key+=
+)
>=20
>> After changing the parameter type, those postincrements won't do what
>> you expect.
>

Damn examinations; I really need to sleep! =3D)

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAkr5pRoACgkQBV7eXqefhqgzwwCgh9BMUl9V7kQ6M/YjscwDIVRP
OVIAoJj+WMW+tZ58wLg03oCuvEuxj77n
=3D6gXS
-----END PGP SIGNATURE-----


