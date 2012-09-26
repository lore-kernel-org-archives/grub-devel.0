Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGy4H-0003IR-Lm
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 16:18:49 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41285)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGy4F-0003Hd-An
	for grub-devel@gnu.org; Wed, 26 Sep 2012 16:18:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGy4E-0005E6-6a
	for grub-devel@gnu.org; Wed, 26 Sep 2012 16:18:47 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:42595)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGy4E-0005Dz-0D
	for grub-devel@gnu.org; Wed, 26 Sep 2012 16:18:46 -0400
Received: by wgbdt14 with SMTP id dt14so600616wgb.30
	for <grub-devel@gnu.org>; Wed, 26 Sep 2012 13:18:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=42JqHojZe63Euu963wf9YWOgezZot0qRPXW1kVEX8rc=;
	b=GiCk7CwVOv/nIhBVL6RWqDpUJ8LxRJDH68wxOM4VRvnK3CmumgJ7/nKg1zJ4p13iGU
	9j9lhYFyrRhZiPN0WA26b82SLF22hxcD2/AHMNMyupmD89NB7otNqWqNoRxs5/+E0+I7
	o6djAkbtg51yjWI2zgntPLINGnXEYi59OgL5T0QhxI18eNDwrPA9Yzv6nuU4KF6pzlRh
	38Cw4++55KQHJaonsEwE25ZQhrduC1zsgmejeBKcr7cTcueGg3odkH/zghQflo9vXalB
	6B0wA3zltK9Y+uaVRw5lwHv59kpJrLuACIuuWGMH1rx/M6cOi56aJxoQe6fgYWhCPB5h
	caeA==
Received: by 10.180.83.101 with SMTP id p5mr3543058wiy.2.1348688965526;
	Wed, 26 Sep 2012 12:49:25 -0700 (PDT)
Received: from debian.x201.phnet (111-232.197-178.cust.bluewin.ch.
	[178.197.232.111])
	by mx.google.com with ESMTPS id l5sm8763325wix.5.2012.09.26.12.49.23
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 26 Sep 2012 12:49:24 -0700 (PDT)
Message-ID: <50635C40.5000803@gmail.com>
Date: Wed, 26 Sep 2012 21:49:20 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.7) Gecko/20120922 Icedove/10.0.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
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
	<506338A0.7090701@gmail.com>
	<10BDB000-AA1A-4445-9FD7-A5E1BECA4A48@colorremedies.com>
	<1348683759.1735.4.camel@opensuse.site>
	<02C28A6B-C84C-46A3-BE5E-CA894A43363C@colorremedies.com>
In-Reply-To: <02C28A6B-C84C-46A3-BE5E-CA894A43363C@colorremedies.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1F2CA596CB0DD1149B827446"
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
X-List-Received-Date: Wed, 26 Sep 2012 20:18:48 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1F2CA596CB0DD1149B827446
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.09.2012 20:39, Chris Murphy wrote:

>=20
> On Sep 26, 2012, at 12:22 PM, Andrey Borzenkov wrote:
>=20
>> One problem is, where it lands depends on whether it is removable
>> install or not and whether distributor is set or not. How you describe=

>> it in single help line? It rather belongs to grub documentation.
>=20
> It would be useful in the --help version to note if it's required or no=
t on UEFI systems. Right now it's ambiguous if it's a necessary option or=
 not. If the landing place of grub.efi is variable, merely say "grub.efi =
installation location depends on destination device and distribution".
>=20
> And yes, it rather belongs to grub documentation which is why I find it=
 hilarious a GRUB developer is writing RTFM when well prior to that it sh=
ould be WTFM. The GRUB manual is a C.F. of mayhem and obscurity as it is,=
 but it's a waste land of nothingness when it comes to UEFI. So RTFM? Tha=
t's pure GRUB comedy. Maybe it's an inside joke to tell people to go read=
 non-existent documentation.
>=20

It's an empty discussion since I have no time to write this doc and
nobody else proposed himself to do it. Until this changes this
discussion has no point.

> Chris Murphy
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


--------------enig1F2CA596CB0DD1149B827446
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBjXEAACgkQNak7dOguQgnZ/QD8Dh/8OiZ7kGdnakLPnU0fbWVq
bII2eM8gRAgNgAIgaycA/jeVYMO3pexixjNDGwo2SBt61Y4SRPkGllbOcAd8NL7a
=1VTg
-----END PGP SIGNATURE-----

--------------enig1F2CA596CB0DD1149B827446--

