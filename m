Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGvEu-0001m6-8S
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 13:17:36 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52595)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGvEo-0001kK-FM
	for grub-devel@gnu.org; Wed, 26 Sep 2012 13:17:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGvEk-0005y9-4b
	for grub-devel@gnu.org; Wed, 26 Sep 2012 13:17:30 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:48445)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGvEj-0005xq-UW
	for grub-devel@gnu.org; Wed, 26 Sep 2012 13:17:26 -0400
Received: by weyu3 with SMTP id u3so146014wey.0
	for <grub-devel@gnu.org>; Wed, 26 Sep 2012 10:17:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=vbrAjPsEe1PXG5oT8OT9icRgEB/QSi/1Td7Qu+Qkfsw=;
	b=J6zu3v4Cw+MsrKVKUQpTeQZpzxCk3cATgYCs+TUD5OGUzNtlMsvPOfhQowrARhhhk9
	CcnX69dela4UaulDlBraF4X6iZIPqptzjoQWsUF83tfUzaCQS/b+OraKK5dMQ9YFLYy8
	7jiRy+POggMyStefYgmP1BsSEkOcPgY4f0AzrIgspxvl9e8HC10UOgVwoQ+ZmS8lHzo6
	bu1sUxtkQpERAHV1sWBuXA2wxAPoEok8QZ6473UWJgT7JjUi7yZNnJ4aVJ+RazJnuyKA
	nIPO98yzgmBhj+S10JFsff+omvYfSKRAasS5AfQRoqeQ32JsXCw05z4aaVbBmWFzP98P
	1u2Q==
Received: by 10.216.71.135 with SMTP id r7mr40581wed.41.1348679845253;
	Wed, 26 Sep 2012 10:17:25 -0700 (PDT)
Received: from debian.x201.phnet (111-232.197-178.cust.bluewin.ch.
	[178.197.232.111])
	by mx.google.com with ESMTPS id k20sm26712075wiv.11.2012.09.26.10.17.23
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 26 Sep 2012 10:17:23 -0700 (PDT)
Message-ID: <506338A0.7090701@gmail.com>
Date: Wed, 26 Sep 2012 19:17:20 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.7) Gecko/20120922 Icedove/10.0.7
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [2.00] grub-install use on UEFI system?
References: <CAHCtW1j=H5WRXSvoCgst5mtYnAcXH_Pa-HWz==T5TCjoUXeTvQ@mail.gmail.com>
	<CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
	<CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
	<2454CB9A-1CA0-4A60-95E8-10CF0A1975EB@colorremedies.com>
	<CAHCtW1goPzO4ZNhazGAi9WfO-gKsXTuXdz6X5U4DnsZHDeWzqw@mail.gmail.com>
	<50629EE1.1080000@gmail.com>
	<CAHCtW1i8RsBuEa3KVmxbxrSYY_BaxW-fQDoh_tQuWH4m1bvFFQ@mail.gmail.com>
	<5062C6E7.5050603@gmail.com>
	<98A9D87A-00D2-4F55-8A1D-ED0B5023F87A@colorremedies.com>
In-Reply-To: <98A9D87A-00D2-4F55-8A1D-ED0B5023F87A@colorremedies.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3069E65DD7190A86565C6970"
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
X-List-Received-Date: Wed, 26 Sep 2012 17:17:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3069E65DD7190A86565C6970
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.09.2012 18:54, Chris Murphy wrote:

> This is clear. What I specify will have /grub2/ (this is Fedora) added-=
on.
>=20
>   --efi-directory=3DDIR     use DIR as the EFI System Partition root.
>=20
> This makes no sense. On the one hand it's indicating that grub.efi ends=
 up precisely in the location I supply. If I supply =3D/boot/efi then gru=
b.efi will end up there,

No. It just means that DIR has to be the ESP mountpoint. IT doesn't
imply anything about where the .efi effectively lands.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig3069E65DD7190A86565C6970
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBjOKEACgkQNak7dOguQgkQlAEAko3w5zak0k2zSTEG5wE2Q5Vg
JJGNWEny0lL0ttzXJ+AA/jy7tx1dcmDydWvz+tgPJ0Yx948SYmlsyCeH8rzi7NEc
=8go3
-----END PGP SIGNATURE-----

--------------enig3069E65DD7190A86565C6970--

