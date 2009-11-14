Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N9J1C-0007Od-5j
	for mharc-grub-devel@gnu.org; Sat, 14 Nov 2009 08:50:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N9J19-0007OK-Vl
	for grub-devel@gnu.org; Sat, 14 Nov 2009 08:50:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N9J15-0007Nk-Hl
	for grub-devel@gnu.org; Sat, 14 Nov 2009 08:50:19 -0500
Received: from [199.232.76.173] (port=51892 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N9J15-0007Nh-B3
	for grub-devel@gnu.org; Sat, 14 Nov 2009 08:50:15 -0500
Received: from esemetz.metz.supelec.fr ([193.48.224.212]:53006)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1N9J14-0004Yr-RR
	for grub-devel@gnu.org; Sat, 14 Nov 2009 08:50:15 -0500
Received: from mx1.metz.supelec.fr (mx1.metz.supelec.fr [193.48.224.216])
	by esemetz.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nAEDoC6o031950
	for <grub-devel@gnu.org>; Sat, 14 Nov 2009 14:50:12 +0100
Received: from [127.0.0.1] (Java_cJ@duboucher.rez-metz.supelec.fr
	[193.48.225.222] (may be forged))
	by mx1.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nAEDo75i013992
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Sat, 14 Nov 2009 14:50:08 +0100
Message-ID: <4AFEB54B.4010001@duboucher.eu>
Date: Sat, 14 Nov 2009 14:48:59 +0100
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.23 (Windows/20090812)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4AFD9755.90805@gmx.de>
	<1258135011.2703.63.camel@fz.local>	<4AFEA0FF.7090002@gmx.de>
	<1258205170.2825.2.camel@fz.local>
In-Reply-To: <1258205170.2825.2.camel@fz.local>
X-Enigmail-Version: 0.96.0
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=UTF-8
X-Virus-Scanned: ClamAV 0.94.1/10023/Fri Nov 13 18:59:18 2009 on
	mx1.metz.supelec.fr
X-Virus-Status: Clean
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(esemetz.metz.supelec.fr [193.48.224.212]);
	Sat, 14 Nov 2009 14:50:12 +0100 (CET)
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(mx1.metz.supelec.fr [193.48.224.216]);
	Sat, 14 Nov 2009 14:50:12 +0100 (CET)
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by esemetz.metz.supelec.fr
	id nAEDoC6o031950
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
X-List-Received-Date: Sat, 14 Nov 2009 13:50:20 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Felix Zielcke a =C3=A9crit :
> MBR would be (hd1) or (hd0) not (hd1,1)
>=20
> But maybe it's really like Vladimir thinks and Truecrypt loader and
> windows bootloader are different in this case.
>=20

If you have a 'pro' version of Windows Seven, you can give a try with
Windows BitLocker.
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAkr+tUsACgkQBV7eXqefhqj6aACfSbfDldbCXa//qS6olc4gai6P
mqMAnjqRA+2mEh9icRjsU4dYrFNHgKa1
=3Dlo04
-----END PGP SIGNATURE-----


