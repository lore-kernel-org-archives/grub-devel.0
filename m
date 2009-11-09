Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7d1V-0005LO-Uf
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 17:47:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7d1T-0005Ko-Eu
	for grub-devel@gnu.org; Mon, 09 Nov 2009 17:47:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7d1P-0005K5-48
	for grub-devel@gnu.org; Mon, 09 Nov 2009 17:47:43 -0500
Received: from [199.232.76.173] (port=45805 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7d1P-0005K2-0C
	for grub-devel@gnu.org; Mon, 09 Nov 2009 17:47:39 -0500
Received: from esemetz.metz.supelec.fr ([193.48.224.212]:33246)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1N7d1O-0000Vq-Hb
	for grub-devel@gnu.org; Mon, 09 Nov 2009 17:47:38 -0500
Received: from mx1.metz.supelec.fr (mx1.metz.supelec.fr [193.48.224.216])
	by esemetz.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nA9Mlaoq008082
	for <grub-devel@gnu.org>; Mon, 9 Nov 2009 23:47:36 +0100
Received: from [127.0.0.1] (duboucher.rez-metz.supelec.fr [193.48.225.222]
	(may be forged))
	by mx1.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nA9MlVxO001275
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Mon, 9 Nov 2009 23:47:32 +0100
Message-ID: <4AF89BC1.5040608@duboucher.eu>
Date: Mon, 09 Nov 2009 23:46:25 +0100
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.23 (Windows/20090812)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4AF85568.7080105@duboucher.eu>
	<20091109181010.GA7372@thorin>	<4AF85C54.3080302@gmail.com>
	<20091109182518.GA14767@thorin>	<ca0f59980911091036n36a74f10r12fbe67434eeaf8d@mail.gmail.com>	<4AF86387.7090307@gmail.com>	<ca0f59980911091049u2114ac5ft5bcf17178a3d2b77@mail.gmail.com>	<4AF885EE.7000709@duboucher.eu>
	<4AF88AEF.8010102@gmail.com>	<4AF88D14.2030108@duboucher.eu>
	<20091109220654.GA22226@thorin>
In-Reply-To: <20091109220654.GA22226@thorin>
X-Enigmail-Version: 0.96.0
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=ISO-8859-1
X-Virus-Scanned: ClamAV 0.94.1/9999/Sat Nov 7 09:23:30 2009 on
	mx1.metz.supelec.fr
X-Virus-Status: Clean
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(esemetz.metz.supelec.fr [193.48.224.212]);
	Mon, 09 Nov 2009 23:47:36 +0100 (CET)
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(mx1.metz.supelec.fr [193.48.224.216]);
	Mon, 09 Nov 2009 23:47:36 +0100 (CET)
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by esemetz.metz.supelec.fr
	id nA9Mlaoq008082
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
X-List-Received-Date: Mon, 09 Nov 2009 22:47:44 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Robert Millan a =E9crit :
> On Mon, Nov 09, 2009 at 10:43:48PM +0100, Duboucher Thomas wrote:
>> 	Well, the only way to solve that problem would be IMHO to add a limit
>> to the size of s2, and use this maximum size as an end condition for t=
he
>> 'for' statement. Any better idea? :)
>=20
> We have a maximum line read size anyway.  If we do this, we might as
> well make that limit global so that the macro can be shared with
> this routine.
>=20

Sounds good to me. :)
Any ideas for renaming s1 and s2?

Thomas.
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAkr4m8EACgkQBV7eXqefhqj9SgCgjHomnoIkzzu5WuTCZQVcB/8t
cwcAn1EkevCL3PXGlIuhLzFPlER9fXD3
=3DokR/
-----END PGP SIGNATURE-----


