Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ShFIR-00033u-D3
	for mharc-grub-devel@gnu.org; Wed, 20 Jun 2012 03:25:47 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43524)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ShFIL-00032v-Ke
	for grub-devel@gnu.org; Wed, 20 Jun 2012 03:25:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ShFIG-0001xy-BA
	for grub-devel@gnu.org; Wed, 20 Jun 2012 03:25:41 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:58984)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ShFIG-0001xm-2H
	for grub-devel@gnu.org; Wed, 20 Jun 2012 03:25:36 -0400
Received: by wgbds1 with SMTP id ds1so5145510wgb.30
	for <grub-devel@gnu.org>; Wed, 20 Jun 2012 00:25:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=Q0hQn58EUTqmAm02pWLrM9avZYT9UTRt/MGoOMCHWks=;
	b=z5FHraKYmwsRTNHDHLEkBY69/q2wCdWjy/y/RMnCwpONFZ6WmYfWADLuTI9W9RHHgo
	Vj/zfkc9AEN8qlfk64rc3yJN9DADTETMAqNWCMuUm9PnBy137xok1ETgv/UMSySF+P1a
	+LKXS2eDBa1RJ1luItge7lRzkaqh3aLGl5ptqrBOkvR1KGuRi3HkD9iQ3aIMhMqVheKX
	oKGc45OWEVGoKacKnaXn5YaSWsY5APYvS5w7tIdCbxSVplvl93kUCKTZr5/Dxl7FaUj7
	+e+VOarGRTosOjzxhqdD5D7EPpLEWbrtJtsmdb4j3ji/7c3JxTHZFPBodEWEXk3j6G/x
	trQA==
Received: by 10.216.131.150 with SMTP id m22mr11263564wei.111.1340177133861;
	Wed, 20 Jun 2012 00:25:33 -0700 (PDT)
Received: from debian.x201.phnet (105-234.197-178.cust.bluewin.ch.
	[178.197.234.105])
	by mx.google.com with ESMTPS id fm1sm37523143wib.10.2012.06.20.00.25.32
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 20 Jun 2012 00:25:33 -0700 (PDT)
Message-ID: <4FE17AE8.7050000@gmail.com>
Date: Wed, 20 Jun 2012 09:25:28 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.4) Gecko/20120510 Icedove/10.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: FW: grub-efi with latest mac mini
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
	<4FD23A37.9010503@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA72A1@NL0230MBX08N1.DIR.slb.com>
	<4FD513EA.9060505@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADABA02@NL0230MBX08N1.DIR.slb.com>
In-Reply-To: <654DF80AD31A344E93DBCC6280BD6DEF4ADABA02@NL0230MBX08N1.DIR.slb.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5B31E992DE9BFCDA0066923A"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Wed, 20 Jun 2012 07:25:46 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5B31E992DE9BFCDA0066923A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.06.2012 07:48, John Frankish wrote:

>>> -----Original Message-----
>>> From: grub-devel-bounces+j-frankish=3Dslb.com@gnu.org
>>> [mailto:grub-devel-
>>> bounces+j-frankish=3Dslb.com@gnu.org] On Behalf Of Vladimir 'f-
>>> coder/phcoder' Serbinenko
>>> Sent: Monday, 11 June, 2012 01:39
>>> To: grub-devel@gnu.org
>>> Subject: Re: FW: grub-efi with latest mac mini
>>>
>>> Can you give as exact reference about your mac?
>>>
>>> --
>>> Regards
>>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>> From dmesg:
>>
>> DMI 2.4 present.
>> DMI: Apple Inc. Macmini5,3/Mac-7BA5B2794B2CDB12, BIOS
>> MM51.88Z.0075.B00.1106271442 06/27/2011 Mac mini server - quad-core i7=
 -
>> 8gb ram - single 250gb ssd
>=20
> For some reason, I don't seem to be able to leave this alone...
>=20
> Some more testing:
>=20
> 1. I can boot from a usb stick on a dell latitude e6220 using uefi with=
out problems. If I take the same usb stick
> and try to boot on the mac mini using efi from power-on <alt gr>, it bo=
ots to X, but the usb keyboard/mouse do not work.=20
>=20
> 2. Using the same version of grub2.00~beta6, installed in the same way,=
 on the first (gpt) partition of the mac mini hd (ssd),
> it appears to start booting, but the screen remains blank.
>=20
> 3. With both usb stick/hd (ssd) boot on the mac mini, the grub-efi comm=
and line works and the following switches video mode:
>=20
> insmod font
> loadfont unicode
> insmod efi_gop
> insmod gfxterm
> set gfxterm=3Dauto
> terminal_output gfxterm
>=20
> With the usb stick boot, nothing is echoed to the screen after boot fro=
m the grub prompt until the kernel kmode driver loads,
> with the hd (ssd) boot nothing is echoed to the screen at all.
>=20
> What I have difficulty understanding is that the usb stick boot fails i=
n one way and the hd (ssd) boot fails in a different way on
> the same machine. Note that grub.cgf was copied from the usb stick to t=
he hd (ssd) and the only change made was the
> location of the kernel/initrd - (hd2,gpt2) -> (hd1,gpt4)
>=20
> Any ideas?
>=20

Did you modify the UUIDs in grub.cfg?

_______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig5B31E992DE9BFCDA0066923A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/heugACgkQNak7dOguQgmDmwD/bzYKcE2V5PC6+qu5MK0PyCdM
T+fwC7+c2nB2KbvqeXwA/1+UbP339BlTFOUZek+r82vB1g92/SPLggijxjN6mwxh
=4Akf
-----END PGP SIGNATURE-----

--------------enig5B31E992DE9BFCDA0066923A--

