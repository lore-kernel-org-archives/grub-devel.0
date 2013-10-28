Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vaawl-0000VQ-6m
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 20:44:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35124)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vaawd-0000LH-3w
	for grub-devel@gnu.org; Sun, 27 Oct 2013 20:44:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaawX-0007EZ-2d
	for grub-devel@gnu.org; Sun, 27 Oct 2013 20:44:35 -0400
Received: from mail-ea0-x22c.google.com ([2a00:1450:4013:c01::22c]:50530)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaawW-0007ES-Oe
	for grub-devel@gnu.org; Sun, 27 Oct 2013 20:44:28 -0400
Received: by mail-ea0-f172.google.com with SMTP id r16so1850564ead.17
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 17:44:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=fBxWAWUQ7CtGnxc9zbwS15J1BVGS84/ySD2+xaKx/YI=;
	b=E3YqTmWQKR4kkLHtI3xmYf0nhRKxVuz3EaZuMo44mKQ9+Gx9wjh2kwriiVqdanC9CL
	YzWHrfGf67WXaazfcU10euX0pp2bgKeZ+p49fmEyQEyaZLI+My57m7saEft9/whCehVu
	kfq3pGTD8kPj/G1urAGkhHOymiV2VcQe0Vji9OPlGrPfZPwEv8yWBXoUSIakCP8+Z6WC
	5OfFFlaban4bY8JLrIe24bZ0X9fwrbEHDOX+636U8qMw5x/U8v6bbR1qjqyffP1dO1S0
	cVzyr+lNql7a/AxHlBh3mxl48x5ZHX8bpdIhHZG+aMkjXr0uJ0J3d2Cvt0Lr2hD+7b5c
	2hMA==
X-Received: by 10.15.98.9 with SMTP id bi9mr933737eeb.67.1382921067774;
	Sun, 27 Oct 2013 17:44:27 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	bn13sm50379683eeb.11.2013.10.27.17.44.27 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 27 Oct 2013 17:44:27 -0700 (PDT)
Message-ID: <526DB36A.7090201@gmail.com>
Date: Mon, 28 Oct 2013 01:44:26 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: booting btrfs
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>
	<20131016065045.51027e72@opensuse.site>
	<CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
In-Reply-To: <CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2DCVMPBRNOIAUEVLEIMFI"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22c
Cc: Chris Murphy <lists@colorremedies.com>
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
X-List-Received-Date: Mon, 28 Oct 2013 00:44:41 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2DCVMPBRNOIAUEVLEIMFI
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 16.10.2013 05:37, Chris Murphy wrote:
>=20
> On Oct 15, 2013, at 8:50 PM, Andrey Borzenkov <arvidjaar@gmail.com> wro=
te:
>=20
>> =D0=92 Mon, 14 Oct 2013 14:20:14 -0600
>> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:=

>>
>>>
>>>> Is there a way to detect that mountinfo gives garbage and somehow ge=
t
>>>> where the real root points?
>>>
>>> I don't know. I've asked on linux-btrfs@. Instead of rebooting, I mer=
ely tried mounting without options after changing the default subvolume t=
o a nested subvolume (one attempt subvolume in a subvolume, another a sub=
volume in a directory): in both cases /proc/self/mountinfo reports / as t=
he root, not the full path or ID of the subvolume actually mounted.
>>>
>>> Somehow it seems like the mountinfo root field should return a block =
device and full path to the mounted subvolume or its ID. Currently it see=
ms like a problem.
>>>
>>
>> To quote one of btrfs developer (I had unrelated discussion on openSUS=
E
>> list):
>>
>> --><--
>> This is a known problem, on my todo list, with a few non-working
>> solutions.
>>
>> If you mount via subvol=3D/subvol then /proc/self/mountinfo will show
>> 'subvol' as the mounted subvolume (4th column)
>>
>> 4 19 0:17 /subvol /mnt/ rw,relatime - btrfs /dev/sda15 rw,space_cache
>>
>> but if the subvolume is set-default and then implicitly mounted,
>> mountinfo will not show that (that's the bug).
>=20
> If mounted with subvolid=3D the same thing happens. Mountinfo doesn't s=
how the subvolume name, it's just /. It's also a problem understanding fr=
om mountinfo all of the devices that make up a btrfs volume. This can be =
learned from btrfsprogs.
>> --><--
>>
>> That said, information can be obtained also using different means
>> (btrfs utility or directly btrfs IOCTL). The question is to which
>> extent we want to depend on existence of btrfsprogs.
>=20
> Yeah at the moment if I use subvolid=3D to mount, I then have no idea h=
ow to find out what subvolume is mounted. As far as I know btrfsprogs doe=
sn't a way to determine what subvols are mounted. It must be inferred (by=
 mountpoint or by contents of the mountpoint).
>=20
> Anyway, as for support for subvolid in GRUB, I still think it would be =
nice as it's shorter than full paths. But this is not an enhancement hill=
 I'm willing to die on by any means.
>=20
I changed in trunk to make / refer to real root and modified
grub-mkrelpath to follow the same convention, even if disk is mounted
with subvolid.


------enig2DCVMPBRNOIAUEVLEIMFI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJts2oACgkQNak7dOguQgkcZgD8D0U2q0S8P5yQbGBFK6JvwbkB
JxlS55dBodbfPHnO87MA/2qnpTL+2/WBBtpxGkjsflRybElIB3qlHRHgPHSu5G3w
=iYfg
-----END PGP SIGNATURE-----

------enig2DCVMPBRNOIAUEVLEIMFI--

