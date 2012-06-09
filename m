Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SdJEk-0005Eq-5i
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2012 06:49:42 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44092)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SdJEh-0005Ek-Mw
	for grub-devel@gnu.org; Sat, 09 Jun 2012 06:49:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SdJEf-0003Gw-BR
	for grub-devel@gnu.org; Sat, 09 Jun 2012 06:49:39 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:56651)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SdJEf-0003Gk-2U
	for grub-devel@gnu.org; Sat, 09 Jun 2012 06:49:37 -0400
Received: by wgbds1 with SMTP id ds1so1190573wgb.30
	for <grub-devel@gnu.org>; Sat, 09 Jun 2012 03:49:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=/xg5WUNWGG7i2vlhbiCCKuZHhz2JgNunTbSr0l2dCFs=;
	b=XgSo9t4uv3e+BjjCAr66xpfsOdDXke3muaPXzy8LfjPJRAao587X/kyGd+6y3IaTsM
	1siXiYeBIXgCVFMg9WV3zm0pQ6vLCkDLYgyoGEMHCqb4yu6TnqgMqofu0tNmOfxIMcog
	R8TsiHQhf7Cs3LZdcdsVQ6lvwLC+2OdWLp8EKWuoe1tU1SyPBNCmWHY7fTztR53rPkjA
	P04GW/Fu9h66OE5L4/e5r+RbX2+gx7E0aGVVy3TF/dTINuQxjQPLbgojXOTTA632J3Yx
	Qgo4fknj7R0qIj203kKmFh5C2/JZdgKcLk5tC5IszNvA6V4yPmhYzItEjSIKnBBlfmuh
	dyLg==
Received: by 10.216.198.162 with SMTP id v34mr3163316wen.75.1339238974853;
	Sat, 09 Jun 2012 03:49:34 -0700 (PDT)
Received: from debian.x201.phnet (42-66.62-81.cust.bluewin.ch. [81.62.66.42])
	by mx.google.com with ESMTPS id z8sm13100874wiy.1.2012.06.09.03.49.33
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 09 Jun 2012 03:49:33 -0700 (PDT)
Message-ID: <4FD32A3B.105@gmail.com>
Date: Sat, 09 Jun 2012 12:49:31 +0200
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
In-Reply-To: <654DF80AD31A344E93DBCC6280BD6DEF4ADA754D@NL0230MBX08N1.DIR.slb.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8C75BF399815D5E8E4BEA5DE"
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
X-List-Received-Date: Sat, 09 Jun 2012 10:49:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8C75BF399815D5E8E4BEA5DE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.06.2012 12:29, John Frankish wrote:

>>>>>>>>>> -----Original Message-----
>>>>>>>>>> From: grub-devel-bounces+j-frankish=3Dslb.com@gnu.org
>>>>>>>>>> [mailto:grub-devel-
>>>>>>>>>> bounces+j-frankish=3Dslb.com@gnu.org] On Behalf Of Vladimir 'f=
-
>>>>>>>>>> coder/phcoder' Serbinenko
>>>>>>>>>> Sent: Friday, 08 June, 2012 19:29
>>>>>>>>>> To: grub-devel@gnu.org
>>>>>>>>>> Subject: Re: FW: grub-efi with latest mac mini
>>>>>>>>>>
>>>>>>
>>>>>> What does grub-probe -t fs /boot/grub say Do you run everything as=

>>>> root?
>>>>>
>>>>> $ sudo grub-probe -t fs /boot/grub
>>>>> Error: failed to get canonical path of /boot/grub $ sudo grub-probe=

>>>>> -t fs /efi/boot
>>>>> Error: failed to get canonical path of /efi/boot
>>>>>
>>>>
>>>> Do you have those directories?
>>>
>>> Yes:
>>> /mnt/sda1/EFI/BOOT (fat)
>>> /mnt/sda2/boot/grub (hfs+)
>>
>> /mnt/sda1/EFI/BOOT isn't /efi/boot.
>=20
> Agreed, but it didn't find /mnt/sda2/boot/grub either...
>=20

I don't have the exact output for those. Do you still have any problem
with grub-install.

>>>>> Insmod videotest
>>>>> Insmod efi_gop
>>>>> Videotest
>>>>> [drops down a line, but no further output] <ctrl c> Color 0:
>>>>> ff000000 Color 1: ffa80000 ...
>>>>> Color 15: fffefefe
>>>>>
>>>>> Note that the video is output via hdmi -> dvi adapter that came wit=
h
>>>>> the mac mini
>>>>
>>>> What does "videoinfo" say? Does "videotext" work if you set
>>>> gfxmode=3D"800x600" explicitly? (try other resolutions as well)
>>>>
>>> videoinfo
>>> List of supported video modes:
>>> Legend: mask/position =3D red/green/blue/reserved
>>> Adapter: `EFI GOP driver`:
>>> 0x000 1280 x 1024 x 32 direct color, mask 8/8/8/8 pos: 16/8/0/24
>>>
>>> gfxmode=3D1280x1024x32
>>>
>>
>> But does it make videotest work?
>=20
> No, same thing - after <ctrl c> I get color 0, etc
>=20

Hm, sounds like there is a firmware bug in GOP. What a surprise.

>> USB problem is on Linux side.
>=20
> A combination of rEFIt/grub classic on the 4th (ext3) partition boots t=
he same vmlinuz/initrd without problems.

You probably boot in BIOS mode with GRUB Legacy which results in
completely different hardware init and presence of BIOS tables in
0xa0000-0x100000 range. This probably makes difference but the issue is
either Linux or Apple hardware init.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig8C75BF399815D5E8E4BEA5DE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/TKjsACgkQNak7dOguQgnbwgD+NLUHlhcDHtqEXi8a9HrT2HN9
4fjGmRF/knPOpjAk5d0A/2HqSmPXVwoUGysvBbTcuwKzXB90DKwgQYt1kMy8ay3x
=Y/oB
-----END PGP SIGNATURE-----

--------------enig8C75BF399815D5E8E4BEA5DE--

