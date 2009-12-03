Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGHt7-0002KP-U2
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 15:02:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGHt6-0002Hr-6S
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:02:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGHt1-0002Cr-5l
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:02:51 -0500
Received: from [199.232.76.173] (port=47127 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGHt0-0002Co-TQ
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:02:46 -0500
Received: from esemetz.metz.supelec.fr ([193.48.224.212]:54622)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1NGHt0-0005RJ-By
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:02:46 -0500
Received: from mx1.metz.supelec.fr (mx1.metz.supelec.fr [193.48.224.216])
	by esemetz.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nB3K2ehD012983
	for <grub-devel@gnu.org>; Thu, 3 Dec 2009 21:02:40 +0100
Received: from [127.0.0.1] (duboucher.rez-metz.supelec.fr [193.48.225.222]
	(may be forged))
	by mx1.metz.supelec.fr (8.14.1/8.14.1) with ESMTP id nB3K2Zth016709
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Thu, 3 Dec 2009 21:02:35 +0100
Message-ID: <4B181953.4050604@duboucher.eu>
Date: Thu, 03 Dec 2009 21:02:27 +0100
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.23 (Windows/20090812)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20091202202646.GD23641@turki.gavron.org>	<4B17D641.4070000@gmail.com>
	<20091203180151.GH23641@turki.gavron.org>
In-Reply-To: <20091203180151.GH23641@turki.gavron.org>
X-Enigmail-Version: 0.96.0
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=UTF-8
X-Virus-Scanned: ClamAV 0.94.1/10107/Thu Dec 3 02:29:05 2009 on
	mx1.metz.supelec.fr
X-Virus-Status: Clean
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(esemetz.metz.supelec.fr [193.48.224.212]);
	Thu, 03 Dec 2009 21:02:40 +0100 (CET)
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(mx1.metz.supelec.fr [193.48.224.216]);
	Thu, 03 Dec 2009 21:02:40 +0100 (CET)
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by esemetz.metz.supelec.fr
	id nB3K2ehD012983
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: USB device not seen by grub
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
X-List-Received-Date: Thu, 03 Dec 2009 20:02:52 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Chris Jones a =C3=A9crit :
> On Thu, Dec 03, 2009 at 10:16:17AM EST, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
>> Chris Jones wrote:
>=20
>>> I am trying to have grub boot off a partition on a USB stick.
>>>
>>>  =20
>> You can't chainload to disk invisible by BIOS. But you can load
>> supported OSes from it.
>>> I issued the following command from the grub command line:
>>>
>>> % insmod uhci
>>>
>>> grub was hung and I had to do a hard reset.
>>>  =20
>> Can you issue:
>> debug=3Dall
>> insmod uhci
>> insmod usbms
>> debug=3Dall
>> ls -l
>> debug=3D
>> ls -l
>> And to post the result?
>=20
> Certainly.
>=20
> Any way I could redirect the output to something like a file, both in
> the interest of efficiency and accuracy?
>=20
> CJ
>=20

	You could do this easily using a serial null-modem cable, but I don't
think you have one. :(
	Also, the uhci module was making Grub2 hang on an HP nc8430, though I
don' remember having reported this here.

	Thomas.

>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>=20

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAksYGVIACgkQBV7eXqefhqiO1gCfX3jZIoGe/f8bIx8OjeB4Obue
MmAAoLPb9uVbMN7b97Halx8NnitzJqkE
=3D2XT1
-----END PGP SIGNATURE-----


