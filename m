Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vu1jT-0008Ja-2m
	for mharc-grub-devel@gnu.org; Fri, 20 Dec 2013 10:11:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41705)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vu1jL-0008If-VJ
	for grub-devel@gnu.org; Fri, 20 Dec 2013 10:11:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vu1jD-00068P-Ms
	for grub-devel@gnu.org; Fri, 20 Dec 2013 10:11:11 -0500
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:49962)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vu1jD-00068J-CC
	for grub-devel@gnu.org; Fri, 20 Dec 2013 10:11:03 -0500
Received: by mail-ea0-f178.google.com with SMTP id d10so1115360eaj.23
	for <grub-devel@gnu.org>; Fri, 20 Dec 2013 07:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=i5qagYeciRwyDHKrCpifZGT3Ir6C0AlY9bJasqO5g/s=;
	b=YYuN58MhIf2ssAQwzYJMkvT/GUn/owxXhF/YDuN941+MxMsWQNz5TNlfQXMKO0AOS3
	MmgBqpNIj9MbtV+1hm7hdqHq2+7PHiaGSRdCvziss16oD9oos6MBH2+ri3xkjHT21Won
	ysxPLxQl8VIGm87m5Asr1BBPjmgXyUOZV41Cey23aEuOieTcgD7Yk/H6zeJER7jGjiIW
	1J8e0sVEN3XX4uBDTbQ/UNwy6/3q/ZbcdpW/ps7L6IwugMsCfp0bk3pIMFTm2KjRGe8W
	HeArwIgwFzQkjnBt95Z4zld2N3VEYPzFSBI9s8yuOA+DnPbr4LJZ7IOJgqaZE5/KBHRg
	5r0Q==
X-Received: by 10.14.246.202 with SMTP id q50mr3601648eer.58.1387552262375;
	Fri, 20 Dec 2013 07:11:02 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id e3sm19364007eeg.11.2013.12.20.07.11.00
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 20 Dec 2013 07:11:00 -0800 (PST)
Message-ID: <52B45E02.2060006@gmail.com>
Date: Fri, 20 Dec 2013 16:10:58 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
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
	<526DB36A.7090201@gmail.com>
	<20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
In-Reply-To: <CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="MiA5Ex32BAEAgQNWtuOm6pkB7B2h8tPA3"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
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
X-List-Received-Date: Fri, 20 Dec 2013 15:11:17 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--MiA5Ex32BAEAgQNWtuOm6pkB7B2h8tPA3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.12.2013 15:54, Michael Chang wrote:
> 2013/12/20 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>> On 20.12.2013 10:46, Michael Chang wrote:
>>> 2013/12/20 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.=
com>:
>>>> On 19.12.2013 17:13, Andrey Borzenkov wrote:
>>>>> =D0=92 Mon, 28 Oct 2013 01:44:26 +0100
>>>>> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:
>>>>>
>>>>>> I changed in trunk to make / refer to real root and modified
>>>>>> grub-mkrelpath to follow the same convention, even if disk is moun=
ted
>>>>>> with subvolid.
>>>>>>
>>>>>
>>>>> Can it cause compatibility issues? It means if config file that wor=
ks
>>>>> for grub before this change will stop working after. So e.g. attemp=
t to
>>>>> "configfile /file/from/partition/with/old/grub-mkconfig" will fail.=

>>>>>
>>>> Normally I'd consider this a problem but the current behaviour is th=
e
>>>> intended one, just back when the code was written thre were no chang=
ing
>>>> default yes
>>>>> May be subvolume support should use different syntax. Something lik=
e
>>>>>
>>>>> (hd0,1){sv=3Dsubvolume}/xxx
>>>>> (hd0,1){svid=3DNNN}/yyy
>>>>>
>>>> This would complicate the code a lot and commit us to maintaining it=

>>>> long-term. Given that btrfs isn't clasified as stable, I consider th=
is
>>>> behaviour change acceptable and it's better to handle this now rathe=
r
>>>> than perpetuating the issue.
>>>
>>> Please consider the case if a snapshot was taken against real root fs=

>>> tree to a subvolume with SNAPSHOT_ID. With syntax above providing
>>> mount option support we can possibly boot that snapshot with this
>>> config.
>>>
>>>   set root=3D(hd0,1){svid=3D<SNAPSHOT_ID>}
>>>   set prefix=3D($root)/boot/grub2
>>>   normal
>>>
>>> Without the syntax support it's almost impossible to do that. At leas=
e
>>> I can't figure out any.
>>>
>> Every volume has a name, even if you don't know it. Use grub-mkrelpath=

>> to find out.
>=20
> That means we need to modify the grub,cfg in snapshot to make files
> used by config refer to new path output by grub-mkrelpath (relative to
> real root), right ? That could be difficult to manage especially if
> you have a lot of snapshots and the update takes time to finish.
>=20
> Compare to use path relative to snapshot's fs root, we can leave the
> grub.cfg in snapshot unmodified and by setting snapshot id or name in
> a master config to switch the snapshot we want to boot. That will make
> things a lot easier.
>=20
This is not a reason to force part of path name to become part of device
name. Also it leaves problem of passing right options to kernel to mount
right root open.
Because generated config in snapshot will reset $root, any attempt to
alter its behaviour by setting $root will fail anyway.
Sounds like this needs additional complications in generated grub.cfg
when on btrfs (E.g. overrideable $subvolume variable) and attempts to
change device naming schemes don't really solve any of problems but
create bunch of new ones.
The real solution for your problem has to involve sth like:
if [ x$bootdir =3D x ]; then
   bootdir=3D<precomputed bootdir>
fi
if [ x$rootdir =3D x ]; then
   rootdir=3D<precomputed rootdir>
fi

=2E..
search ....
linux $bootdir/vmlinuz-.... root=3D.. subvol=3D$rootdir
initrd $bootdir/initrd.img
> Probably a case is in os-prober, we can use that feature to have
> grub-mount test subvolumes without resorting to linux mount. But I
> admit that the gain is little.
>=20
Why isn't the use of subvolume name appropriate?
One of these days, just for the people who insist un numeric ids rather
than names I should write a patch to Linux which ones files only by
inode id and no file name.
> Regards,
> Michael
>=20
>>> Thanks,
>>> Michael
>>>
>>>>> And continue to interpret old syntax as relative to default.
>>>>>
>>>>>
>>>>>
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>
>>>>
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--MiA5Ex32BAEAgQNWtuOm6pkB7B2h8tPA3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlK0XgIACgkQmBXlbbo5nOvZdgD/cf3WWA/lk0b0gYYB0OsyBbHD
aOY9nM7UGZdCz5YF00MA/Rpi5X68adKJP4831kCdpWHu0KjJwamPOX5wOptUkCAi
=xL+U
-----END PGP SIGNATURE-----

--MiA5Ex32BAEAgQNWtuOm6pkB7B2h8tPA3--

