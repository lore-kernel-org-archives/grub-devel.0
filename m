Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N90DP-0006me-PA
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2009 12:45:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N90DO-0006lj-3f
	for grub-devel@gnu.org; Fri, 13 Nov 2009 12:45:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N90DJ-0006kt-GA
	for grub-devel@gnu.org; Fri, 13 Nov 2009 12:45:41 -0500
Received: from [199.232.76.173] (port=46906 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N90DJ-0006kq-8k
	for grub-devel@gnu.org; Fri, 13 Nov 2009 12:45:37 -0500
Received: from esemetz.metz.supelec.fr ([193.48.224.212]:58939)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1N90DI-00014g-ID
	for grub-devel@gnu.org; Fri, 13 Nov 2009 12:45:36 -0500
Received: from mx1.metz.supelec.fr (mx1.metz.supelec.fr [193.48.224.216])
	by esemetz.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nADHjVe4020437
	for <grub-devel@gnu.org>; Fri, 13 Nov 2009 18:45:31 +0100
Received: from [127.0.0.1] (duboucher.rez-metz.supelec.fr [193.48.225.222]
	(may be forged))
	by mx1.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nADHjP93024346
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Fri, 13 Nov 2009 18:45:25 +0100
Message-ID: <4AFD9AEC.1040906@duboucher.eu>
Date: Fri, 13 Nov 2009 18:44:12 +0100
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.23 (Windows/20090812)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4AFD9755.90805@gmx.de> <4AFD9860.8050102@gmx.de>
In-Reply-To: <4AFD9860.8050102@gmx.de>
X-Enigmail-Version: 0.96.0
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=ISO-8859-15
X-Virus-Scanned: ClamAV 0.94.1/10020/Thu Nov 12 16:04:59 2009 on
	mx1.metz.supelec.fr
X-Virus-Status: Clean
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(esemetz.metz.supelec.fr [193.48.224.212]);
	Fri, 13 Nov 2009 18:45:31 +0100 (CET)
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(mx1.metz.supelec.fr [193.48.224.216]);
	Fri, 13 Nov 2009 18:45:31 +0100 (CET)
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by esemetz.metz.supelec.fr
	id nADHjVe4020437
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Booting TrueCrypt Windows Hard Drive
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
X-List-Received-Date: Fri, 13 Nov 2009 17:45:42 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Johannes Bauer a =E9crit :
> Johannes Bauer schrieb:
>=20
>> I've read a whole lot about problems booting Windows through Grub - bu=
t
>> found no solution at all. By playing around with the options, I found =
a
>> solution which *almost* works:
>=20
> [...] Using 1.97 - I forgot to mention that, sorry.
>=20
> Kind regards,
> Johannes
>=20

	I suggest chainloading from bootmgr to Grub2, instead of the opposite.
You should give a try and it's not difficult to do.
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAkr9muwACgkQBV7eXqefhqh38wCeLEwuoemAjn3771HDFqIa1Z4m
SnQAnRf0ECsJqHWqCi3zE3UNxO/Dk/6d
=3Dyu7F
-----END PGP SIGNATURE-----


