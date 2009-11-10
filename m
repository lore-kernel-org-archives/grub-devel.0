Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7yId-0003CL-BJ
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2009 16:30:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7yIb-0003As-A8
	for grub-devel@gnu.org; Tue, 10 Nov 2009 16:30:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7yIW-00036m-37
	for grub-devel@gnu.org; Tue, 10 Nov 2009 16:30:48 -0500
Received: from [199.232.76.173] (port=40695 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7yIV-00036g-Vt
	for grub-devel@gnu.org; Tue, 10 Nov 2009 16:30:44 -0500
Received: from esemetz.metz.supelec.fr ([193.48.224.212]:33373)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1N7yIV-0002ui-Gy
	for grub-devel@gnu.org; Tue, 10 Nov 2009 16:30:43 -0500
Received: from mx1.metz.supelec.fr (mx1.metz.supelec.fr [193.48.224.216])
	by esemetz.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nAALUef2031494
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 22:30:40 +0100
Received: from [127.0.0.1] (duboucher.rez-metz.supelec.fr [193.48.225.222]
	(may be forged))
	by mx1.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nAALUYRD031606
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 22:30:35 +0100
Message-ID: <4AF9DB37.3090302@duboucher.eu>
Date: Tue, 10 Nov 2009 22:29:27 +0100
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.23 (Windows/20090812)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091109010422.GA23417@thorin>	<4AF885EE.7000709@duboucher.eu>	<4AF88AEF.8010102@gmail.com>	<ca0f59980911092139j243ea3a0r84981345010051cf@mail.gmail.com>	<ca0f59980911100028g696e1067n4a16f24d03e10d05@mail.gmail.com>	<ca0f59980911100046s39ca6a90ta69c686f2466d444@mail.gmail.com>	<ca0f59980911100052l366af89eje38b4fd86ad7febd@mail.gmail.com>	<ca0f59980911100105tc4f2acau4ef52f62600230d@mail.gmail.com>	<ca0f59980911100437w7b6f8bcdi5519bf199496be7d@mail.gmail.com>	<4AF977DD.5090801@duboucher.eu>	<ca0f59980911100647l5349f861g28bcc4d1df864948@mail.gmail.com>
	<4AF9B93F.9010009@gmail.com>
In-Reply-To: <4AF9B93F.9010009@gmail.com>
X-Enigmail-Version: 0.96.0
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=ISO-8859-1
X-Virus-Scanned: ClamAV 0.94.1/10005/Mon Nov 9 21:23:43 2009 on
	mx1.metz.supelec.fr
X-Virus-Status: Clean
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(esemetz.metz.supelec.fr [193.48.224.212]);
	Tue, 10 Nov 2009 22:30:40 +0100 (CET)
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(mx1.metz.supelec.fr [193.48.224.216]);
	Tue, 10 Nov 2009 22:30:40 +0100 (CET)
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by esemetz.metz.supelec.fr
	id nAALUef2031494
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
X-List-Received-Date: Tue, 10 Nov 2009 21:30:49 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Vladimir 'phcoder' Serbinenko a =E9crit :
> With this change grub_auth_strcmp becomes a misnomer. I would prefer to
> call it grub_auth_memcmp then. I'll also look into which other free
> secure strcmp are available

	Asking developpers of projects such as GPG for advice could be a good
idea. ;)
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAkr52zcACgkQBV7eXqefhqhz0ACgkQV+VVBiriyzqRUyKhZTqLmN
HaAAnR8HJqH2kpfqfQvGZsy7iKDhZlf5
=3Dv1Qb
-----END PGP SIGNATURE-----


