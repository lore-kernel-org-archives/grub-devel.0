Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SdKL4-0005gk-Qz
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2012 08:00:18 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35953)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SdKL2-0005d5-0h
	for grub-devel@gnu.org; Sat, 09 Jun 2012 08:00:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SdKKy-00009h-T1
	for grub-devel@gnu.org; Sat, 09 Jun 2012 08:00:15 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:60461)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SdKKy-00007e-9P
	for grub-devel@gnu.org; Sat, 09 Jun 2012 08:00:12 -0400
Received: by wefh52 with SMTP id h52so1467128wef.0
	for <grub-devel@gnu.org>; Sat, 09 Jun 2012 05:00:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=z8EXZUxSxxp4Ic3O44qxPsSogfclOeFxtED/fjvDmdQ=;
	b=nAi8oKfi1mKrJr8xl0GPXe8FdP4jPtJ0lbGDYsBylp6lM/MKDzjEaTL7N08OrgtviV
	8EXvOSMhki+CJ9hPneoX+lgDJE/ZSnRX9Hhf3dA9anesf6sAvd9B1a0Cw3EZRZTCboOy
	CrUPPzeyCg2bLtQ3EENJBe8P6uLIo/OakE9IOp/03m7qHbzXjpnTPDJD/cajem0MJ/ef
	ESpBK6e+F/8VHGpQfxPR8uXzMHPyaePIr0lZaPGuSnC3qZptl+5hPGmF4LyPShWBJ8W4
	o5JpgJaP94CzMLdbCp95ilv2gNZZJ99lOh5zoNEs7xaLPgmHgeWkzBGmESU6pF4jIS0j
	GVhQ==
Received: by 10.216.218.83 with SMTP id j61mr3010002wep.137.1339243209956;
	Sat, 09 Jun 2012 05:00:09 -0700 (PDT)
Received: from debian.x201.phnet (42-66.62-81.cust.bluewin.ch. [81.62.66.42])
	by mx.google.com with ESMTPS id
	et10sm8570939wib.2.2012.06.09.05.00.08
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 09 Jun 2012 05:00:09 -0700 (PDT)
Message-ID: <4FD33AC7.4030701@gmail.com>
Date: Sat, 09 Jun 2012 14:00:07 +0200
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
	<4FD24266.105@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA74C1@NL0230MBX08N1.DIR.slb.com>
	<4FD2FDEC.8020102@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA74FC@NL0230MBX08N1.DIR.slb.com>
	<4FD312D6.1040000@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA754D@NL0230MBX08N1.DIR.slb.com>
	<4FD32A3B.105@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7583@NL0230MBX08N1.DIR.slb.com>
	<4FD331BA.8090908@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA75A6@NL0230MBX08N1.DIR.slb.com>
In-Reply-To: <654DF80AD31A344E93DBCC6280BD6DEF4ADA75A6@NL0230MBX08N1.DIR.slb.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigACD6415AFB84B99DAEBAC872"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Sat, 09 Jun 2012 12:00:17 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigACD6415AFB84B99DAEBAC872
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.06.2012 13:42, John Frankish wrote:

>>>> -----Original Message-----
>>>> From: grub-devel-bounces+j-frankish=3Dslb.com@gnu.org
>>>> [mailto:grub-devel-
>>>> bounces+j-frankish=3Dslb.com@gnu.org] On Behalf Of Vladimir 'f-
>>>> coder/phcoder' Serbinenko
>>>> Sent: Saturday, 09 June, 2012 14:50
>>>> To: grub-devel@gnu.org
>>>> Subject: Re: FW: grub-efi with latest mac mini
>>>
>>> I didn't try it again - I note that it did not create
>>> /mnt/sda1/EFI/BOOT/grub/fonts, nor copy unicode.pf2 into /fonts
>>>
>>
>> Do you have /usr/share/grub/unicode.pf2 ?
>=20
> No, I had to take unicode.pf2 from a deb
>=20

That explains why it wasn't copied.

>=20
> Sorry, but what is meant by "reverting r4365"?
>=20

bzr diff -r 4365..4364 | bzr patch

> This is a mid-2011 mac mini server.
>=20
> There's one graphics output (hdmi) unless you count the thunderbolt(?) =
connector

Is it possible to have different outputs on thunderbolt and hdmi?

>=20
> So we're saying that I cannot boot the mac mini into linux using grub2-=
efi/linux-3.0.21 as things stand today?

Do you really expect to run somewhat old kernel (3.0.21) on the hardware
featuring newest bugs? I'd recommend using 3.3 at least.

>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigACD6415AFB84B99DAEBAC872
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/TOscACgkQNak7dOguQgl6iAEAhuNzAsh/QOjjiOwahqZYGz1S
rC52qvC2CczwLNKtODoBALMol4ODEKCb8NJhtlgZuxrlvNqShLabBFw8r2U0aOLR
=cYlV
-----END PGP SIGNATURE-----

--------------enigACD6415AFB84B99DAEBAC872--

