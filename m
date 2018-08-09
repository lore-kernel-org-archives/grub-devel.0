Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fnfOb-00030k-0O
	for mharc-grub-devel@gnu.org; Thu, 09 Aug 2018 03:30:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47639)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1fnfOY-0002qx-RW
	for grub-devel@gnu.org; Thu, 09 Aug 2018 03:30:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1fnfOY-0002gQ-4t
	for grub-devel@gnu.org; Thu, 09 Aug 2018 03:30:06 -0400
Received: from mail.gw90.de ([2a01:4f8:140:71f5::3]:41826)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1fnfOX-0002ff-SL
	for grub-devel@gnu.org; Thu, 09 Aug 2018 03:30:06 -0400
Received: from [2a02:8109:b5bf:f4d2:17a3:277b:5524:2d1] (helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.84_2) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1fnfOW-0002jv-1v; Thu, 09 Aug 2018 07:30:04 +0000
Message-ID: <ff4d44d2f8ca30cf9fa8eac3cf1421db5e7bd4be.camel@users.sourceforge.net>
Subject: Re: Questions about grub_video_set_mode()
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: Dexuan Cui <decui@microsoft.com>
Cc: grub-devel@gnu.org
Date: Thu, 09 Aug 2018 09:29:55 +0200
In-Reply-To: <PU1P153MB0169A76C9F032E22A5BA8301BF260@PU1P153MB0169.APCP153.PROD.OUTLOOK.COM>
References: <PU1P153MB0169A76C9F032E22A5BA8301BF260@PU1P153MB0169.APCP153.PROD.OUTLOOK.COM>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-MCw2XzVvWOyV7QtEerct"
X-Mailer: Evolution 3.28.5-1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a01:4f8:140:71f5::3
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
X-List-Received-Date: Thu, 09 Aug 2018 07:30:07 -0000


--=-MCw2XzVvWOyV7QtEerct
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear Dexuan,


Am Mittwoch, den 08.08.2018, 00:23 +0000 schrieb Dexuan Cui:

> I'm debugging a strange grub2 issue in a Linux Virtual Machine
> running on Hyper-V.

[=E2=80=A6]

> 4. What's the best way to debug grub_video_set_mode()?
>   grub_dprintf() can't output anything in this function.

Why? Because the display is not working?

> Does grub support remote debugging via network?
> I know gdb can debug grub in Qemu, but here the issue looks like
> Hyper-V specific.

If Hyper-V can emulate a serial port, then this should be one way to
go. Something like below for `/etc/default/grub`.

GRUB_TERMINAL=3D"console serial"
GRUB_SERIAL_COMMAND=3D"serial --unit=3D0 --speed=3D115200"


Thanks,

Paul

--=-MCw2XzVvWOyV7QtEerct
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQQ8+w9d414FAVARIpk9fVorbA4dWAUCW2vtdAAKCRA9fVorbA4d
WFk5AJ9dbxHGXOgXZE/R6taWtFBvXanaFgCcCpAFzX6LcAZbI8SkOMzB/gukh/w=
=ohc/
-----END PGP SIGNATURE-----

--=-MCw2XzVvWOyV7QtEerct--


