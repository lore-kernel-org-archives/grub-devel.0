Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SeTa8-0005uY-DK
	for mharc-grub-devel@gnu.org; Tue, 12 Jun 2012 12:04:36 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56328)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1SeTa1-0005rJ-Vi
	for grub-devel@gnu.org; Tue, 12 Jun 2012 12:04:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1SeTZv-00038O-Fm
	for grub-devel@gnu.org; Tue, 12 Jun 2012 12:04:29 -0400
Received: from ausc60pc101.us.dell.com ([143.166.85.206]:7549)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Stuart_Hayes@Dell.com>) id 1SeTZv-00037N-BP
	for grub-devel@gnu.org; Tue, 12 Jun 2012 12:04:23 -0400
X-Loopcount0: from 10.170.28.41
From: <Stuart_Hayes@Dell.com>
To: <j-frankish@slb.com>
Date: Tue, 12 Jun 2012 11:04:19 -0500
Subject: RE: Boot dell in uefi mode from usb stick
Thread-Topic: Boot dell in uefi mode from usb stick
Thread-Index: Ac1IOsWS255Yr0TuSX+vHWPaDK6nEQAeZaRw
Message-ID: <959D45574D89AF41A9DADF6F446A2E9A2AE56AE5A8@AUSX7MCPS310.AMER.DELL.COM>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA8783@NL0230MBX08N1.DIR.slb.com>
In-Reply-To: <654DF80AD31A344E93DBCC6280BD6DEF4ADA8783@NL0230MBX08N1.DIR.slb.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.166.85.206
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Jun 2012 16:04:35 -0000

On a USB stick, the grub executable might need to be at exactly /EFI/BOOT/B=
OOTx64.EFI (and the partition must be FAT of course).  See section 3.4.1.1 =
of the UEFI 2.1 spec.  You could probably just copy the grub executable to =
that location from wherever it is.

Stuart

> -----Original Message-----
> From: grub-devel-bounces+stuart_hayes=3Ddell.com@gnu.org [mailto:grub-
> devel-bounces+stuart_hayes=3Ddell.com@gnu.org] On Behalf Of John Frankish
> Sent: Monday, June 11, 2012 8:38 PM
> To: grub-devel@gnu.org
> Subject: Boot dell in uefi mode from usb stick
>=20
> I'm not sure if this is possible, but I've been trying to boot a dell
> laptop (latitude e6220) in uefi mode from a usb stick without success.
>=20
> Using:
>=20
> $ sudo grub-install --target=3Dx86_64-efi --boot-directory=3D/mnt/sdc1/ef=
i
> --removable
> Installation finished. No error reported.
>=20
> ..but on booting the dell in uefi mode, no bootable device is found.
> Needless to say, it will boot from a usb stick in legacy bios mode.
>=20
> Does anybody know if the above is possible?
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

