Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TV86W-0000v6-5a
	for mharc-grub-devel@gnu.org; Sun, 04 Nov 2012 16:51:40 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33056)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TV86S-0000rU-DX
	for grub-devel@gnu.org; Sun, 04 Nov 2012 16:51:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TV86Q-0006Rk-Bs
	for grub-devel@gnu.org; Sun, 04 Nov 2012 16:51:36 -0500
Received: from mail-ee0-f41.google.com ([74.125.83.41]:38726)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TV86Q-0006RL-1O
	for grub-devel@gnu.org; Sun, 04 Nov 2012 16:51:34 -0500
Received: by mail-ee0-f41.google.com with SMTP id c4so3151307eek.0
	for <grub-devel@gnu.org>; Sun, 04 Nov 2012 13:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=gDRmyepGL3cXtzSSWSN6FzRvyeJfOFr0lhoHMePexrc=;
	b=SXBUOfi88tjSCepNnlQFOOQgvzUvSZJgxSMzXy/3e8fLaFxZ1i1xLIsmAUzoTKQI2l
	JPPWs71gI+vj8Duc+8k7taOI9qb1jmutnOcEf7+vPsxWayy/UzGPWcY2/oc9nlUrzVam
	2EvX20rXNaEPyBVg2jDKQTkhI0aMc7KTYrS+KWGrBIiTdHMtKxudayDle9rpbQgLNyVE
	eWuCRD4Gkx5OAe8Tr6LSge+1kZwVufmEz2QPFfKQFJcaCzX0uK2VjqADoQUHMD2ae7Lf
	/UAd88MXO7EKPF9cKKOiAgnZpna520ohQL6yL//pgCvvRM8bzNLcje6RnYo6bMtF5r1U
	bi/Q==
Received: by 10.14.220.71 with SMTP id n47mr29424554eep.26.1352065892988;
	Sun, 04 Nov 2012 13:51:32 -0800 (PST)
Received: from debian.x201.phnet (23-233.197-178.cust.bluewin.ch.
	[178.197.233.23])
	by mx.google.com with ESMTPS id c6sm43184761eep.17.2012.11.04.13.51.31
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 04 Nov 2012 13:51:32 -0800 (PST)
Message-ID: <5096E358.5080304@gmail.com>
Date: Sun, 04 Nov 2012 22:51:20 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.9) Gecko/20121014 Icedove/10.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<CALUrRGc9gu-M_cMnd+uwTcBKXzpre3sFdPcRhVumRYh4RCBvaw@mail.gmail.com>
In-Reply-To: <CALUrRGc9gu-M_cMnd+uwTcBKXzpre3sFdPcRhVumRYh4RCBvaw@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig39324072884C64FBE08F7437"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Sun, 04 Nov 2012 21:51:37 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig39324072884C64FBE08F7437
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04.11.2012 18:31, Javier Vasquez wrote:

> On Sat, Nov 3, 2012 at 3:34 PM, Javier Vasquez <j.e.vasquez.v@gmail.com=

> <mailto:j.e.vasquez.v@gmail.com>> wrote:
>=20
>     On Tue, Oct 30, 2012 at 2:14 PM, Ale=C5=A1 Nesrsta <starous@volny.c=
z
>     <mailto:starous@volny.cz>> wrote:
>=20
>         Javier Vasquez p=C3=AD=C5=A1e v Po 29. 10. 2012 v 17:03 -0600:
>         > > According to USB keyboard: Maybe it sounds funny, but try
>         this, please:
>         > > Unplug and plug again keyboard when GRUB is loaded.
>         > > Does it help?
>         > >
>         > > BR
>         > > Ales
>         >
>         >
>         > Thanks, I tried, and it didn't work, :-(
>         >
>         > BTW, forgot to menion that I also tried adding usb and
>         usb_keyboard as
>         > GRUB_PRELOAD_MODULES (grub.cfg has the corresponding insmod
>         statements
>         > at the beginning), and that didn't work.  That's the current =
setup
>         > actually...
>         >
>         > Thanks,
>         >
>         OK, so it will be some another case.
>=20
>         There will be helpful additional information - does work USB at=
 all?
>         I.e. when You connect e.g. USB flasdisk, is it working, can You=

>         use it
>         in GRUB?
>         (Sorry if it is not possible to try such situation, I never see=
n
>         loongson (fuloong) mini-pc...)
>=20
>=20
>     No, it does not work.  pmon handles it correctly, but grub provides=

>     the error disk not found, :-(
>     =20
>=20
>=20
>         Another thing - You mentioned You used OHCI GRUB driver. As I s=
ee on
>         http://www.lemote.com/en/products/mini-computer/2010/0310/111.h=
tml ,
>         there is mentioned USB 2.0, i.e. it should be probably EHCI
>         controller
>         - ?
>=20
>=20
>     I also generated image including the ehci module, and it didn't mak=
e
>     a change...
>     =20
>=20
>         (OHCI is USB 1.1 controller - but it could be used together wit=
h
>         USB 2.0
>         EHCI as so called companion controller).
>         Is it possible that Your Mini-PC has USB 2.0 only (i.e. EHCI)
>         controller
>         (without companion controller)?
>         Are somewhere available more detailed information about Your
>         loongson-2f
>         Mini-PC HW?
>=20
>=20
>     I'm attaching more information about the mini-pc...  Notice dmesg
>     indicates linux used ohci for this device without problems:
>=20
>     % uname -a
>     Linux mini-1 3.2.0-4-loongson-2f #1 Debian 3.2.32-1 mips64 GNU/Linu=
x
>=20
>     % dmesg
>     ...
>     [    6.820000] usb 2-2: new low-speed USB device number 3 using ohc=
i_hcd
>     [    7.048000] usb 2-2: New USB device found, idVendor=3D04d9,
>     idProduct=3D1702
>     [    7.052000] usb 2-2: New USB device strings: Mfr=3D1, Product=3D=
2,
>     SerialNumber=3D0
>     [    7.056000] usb 2-2: Product: USB Keyboard
>     [    7.060000] usb 2-2: Manufacturer:=20
>     [    7.100000] input:   USB Keyboard as
>     /devices/pci0000:00/0000:00:0e.4/usb2/2-2/2-2:1.0/input/input1
>     [    7.116000] generic-usb 0003:04D9:1702.0002: input,hidraw1: USB
>     HID v1.10 Keyboard [  USB Keyboard] on usb-0000:00:0e.4-2/input0
>     [    7.144000] input:   USB Keyboard as
>     /devices/pci0000:00/0000:00:0e.4/usb2/2-2/2-2:1.1/input/input2
>     [    7.152000] generic-usb 0003:04D9:1702.0003: input,hidraw2: USB
>     HID v1.10 Device [  USB Keyboard] on usb-0000:00:0e.4-2/input1
>     ...
>=20
>     I'm attaching several logs and info, including dmsg output...
>     =20
>=20
>=20
>         BR,
>         Ales
>=20
>=20
>     Thanks,
>=20
>     --=20
>     Javier.
>=20
>=20
>=20
> Forgot lsusb output, now attached...

>=20

When time permits (most likely next Sunday) I'll make for you an image
that I've tested on my fuloong to see if it makes any difference.

> --=20
> Javier.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig39324072884C64FBE08F7437
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlCW414ACgkQNak7dOguQgke2QD+I3P+Nm7AHWRDhaitpnJNCyHy
0y9w05Q5ILzsEc5OnGgA/RG862/sDk2xWrRl8loxupTo1EwYl9QJHqfSqMEbgly6
=HuH3
-----END PGP SIGNATURE-----

--------------enig39324072884C64FBE08F7437--

