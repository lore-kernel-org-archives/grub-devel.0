Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SdHgA-0001ZW-NX
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2012 05:09:54 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53668)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SdHg7-0001ZJ-Fr
	for grub-devel@gnu.org; Sat, 09 Jun 2012 05:09:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SdHg5-0001Bi-IW
	for grub-devel@gnu.org; Sat, 09 Jun 2012 05:09:51 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:52418)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SdHg5-0001Bd-9j
	for grub-devel@gnu.org; Sat, 09 Jun 2012 05:09:49 -0400
Received: by wefh52 with SMTP id h52so1395950wef.0
	for <grub-devel@gnu.org>; Sat, 09 Jun 2012 02:09:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=4pZeaeWo66oZa2WcN7IvAozss76wq9sp7T+MuygOKIU=;
	b=d2CggaDxmbEnMpCtYgwuTUFaVtB4yyXSF+NPiHQzFDfR74VKrEpDpG9Qg8iz7cJO/a
	WZ7jGoKo7yZ1MCOcroIzhsDBl7oFKE7HQiVoxVV9tKD8ukN8R0W9SiBRLP4FT3jM/02t
	vv9OYDKLItSsge+NwFU6t2i3r8T5Bf8Px1Y0mxg4qJeRSOGZ3qbG9PY6rkkQfClrMAij
	sLDg8rlHjBVopBK7m5MuVrWRviLAtdZEhELK17080iBedBs+oGKGhvGzjUDzLbkcY9av
	Yd8LwvnlGP2tAGJ5puX2BEk8OEr/u+bMUjSblE/Er9AUmKZn+Q3XQwESHnO9rr94gy2V
	6bfQ==
Received: by 10.216.142.194 with SMTP id i44mr3007530wej.88.1339232984694;
	Sat, 09 Jun 2012 02:09:44 -0700 (PDT)
Received: from debian.x201.phnet (42-66.62-81.cust.bluewin.ch. [81.62.66.42])
	by mx.google.com with ESMTPS id
	et10sm7507144wib.2.2012.06.09.02.09.43
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 09 Jun 2012 02:09:44 -0700 (PDT)
Message-ID: <4FD312D6.1040000@gmail.com>
Date: Sat, 09 Jun 2012 11:09:42 +0200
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
In-Reply-To: <654DF80AD31A344E93DBCC6280BD6DEF4ADA74FC@NL0230MBX08N1.DIR.slb.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7927BB982F0FE5F3F0BE3906"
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
X-List-Received-Date: Sat, 09 Jun 2012 09:09:53 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7927BB982F0FE5F3F0BE3906
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.06.2012 10:57, John Frankish wrote:

>>>>>>>> -----Original Message-----
>>>>>>>> From: grub-devel-bounces+j-frankish=3Dslb.com@gnu.org
>>>>>>>> [mailto:grub-devel-
>>>>>>>> bounces+j-frankish=3Dslb.com@gnu.org] On Behalf Of Vladimir 'f-
>>>>>>>> coder/phcoder' Serbinenko
>>>>>>>> Sent: Friday, 08 June, 2012 19:29
>>>>>>>> To: grub-devel@gnu.org
>>>>>>>> Subject: Re: FW: grub-efi with latest mac mini
>>>>>>>>
>>>>
>>>> What does grub-probe -t fs /boot/grub say Do you run everything as
>> root?
>>>
>>> $ sudo grub-probe -t fs /boot/grub
>>> Error: failed to get canonical path of /boot/grub $ sudo grub-probe -=
t
>>> fs /efi/boot
>>> Error: failed to get canonical path of /efi/boot
>>>
>>
>> Do you have those directories?
>=20
> Yes:
> /mnt/sda1/EFI/BOOT (fat)
> /mnt/sda2/boot/grub (hfs+)

/mnt/sda1/EFI/BOOT isn't /efi/boot.

>=20
>>> $ sudo grub-probe -d /dev/sda1
>>> Fat
>>> $ sudo grub-probe -d /dev/sda2
>>> Hfsplus
>>>
>>>
>>> Insmod videotest
>>> Insmod efi_gop
>>> Videotest
>>> [drops down a line, but no further output] <ctrl c> Color 0: ff000000=

>>> Color 1: ffa80000 ...
>>> Color 15: fffefefe
>>>
>>> Note that the video is output via hdmi -> dvi adapter that came with
>>> the mac mini
>>
>> What does "videoinfo" say? Does "videotext" work if you set
>> gfxmode=3D"800x600" explicitly? (try other resolutions as well)
>>
> videoinfo
> List of supported video modes:
> Legend: mask/position =3D red/green/blue/reserved
> Adapter: `EFI GOP driver`:
> 0x000 1280 x 1024 x 32 direct color, mask 8/8/8/8 pos: 16/8/0/24
>=20
> gfxmode=3D1280x1024x32
>=20

But does it make videotest work?

> [boot ]
> Booting a command list
> [boots, but no usb keyboard/mouse]
>=20

USB problem is on Linux side.

> I see "ls" reports (hd0,gpt1-4) and (hd1,gpt1-4), but there is only one=
 hd (actually a sdd)?!

This was fixed today (hit it on itanium)
--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig7927BB982F0FE5F3F0BE3906
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/TEtYACgkQNak7dOguQgkkNgD/WYJQNmE6pQ6AbjWGnCTjxhDu
nIwaWG3nxpkojhQw5nUBAL2CkPS7eHavkEQ35GhhEjZdFgD0Xmyo6prl4brMr4Px
=WCzD
-----END PGP SIGNATURE-----

--------------enig7927BB982F0FE5F3F0BE3906--

