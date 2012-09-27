Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THK1F-00019v-Fh
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2012 15:45:09 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53548)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1THK18-00015d-LI
	for grub-devel@gnu.org; Thu, 27 Sep 2012 15:45:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1THK12-00028s-D7
	for grub-devel@gnu.org; Thu, 27 Sep 2012 15:45:02 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:35106)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1THK12-00028Y-6n
	for grub-devel@gnu.org; Thu, 27 Sep 2012 15:44:56 -0400
Received: by weyu3 with SMTP id u3so931465wey.0
	for <grub-devel@gnu.org>; Thu, 27 Sep 2012 12:44:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=PiYKhBEntCocN5SXavLC5jV9eYXPZ9m6txtmUMYWxKQ=;
	b=rZBhTLBCBRHjde7UFAKIX26wbAK0XysyTdnNYgVSC7X2t5X9z6s5s88fmxs5SiRx3H
	kt/j8zLWkRjFkDEFSDiVnk4b9JvY+YpL6a84NYyJeTLkZJoawnJDqZT+2SX+aP0ECYp1
	3vLdSOJX/G6cMN1MJBoBbbs+PmaGGrQXP2paSHEoWkhDQ173Qtyu/NffPG2QIWibZ0Nc
	55x5wsWrKoFbiY5Q9JyxKVSV1MSts4l82wk++yCWOxFhU/OZt+rHfPhA5dCS+BGSQ+wo
	GAisOskEu6F3q2ZxT1ZZs3MnqSkJ34UmE6X1x7vk5nSJhfikTBWRQnkYHeGElV7QGWqd
	/woQ==
Received: by 10.180.108.45 with SMTP id hh13mr38623009wib.15.1348775094519;
	Thu, 27 Sep 2012 12:44:54 -0700 (PDT)
Received: from debian.x201.phnet (11-232.197-178.cust.bluewin.ch.
	[178.197.232.11])
	by mx.google.com with ESMTPS id w7sm32772246wiz.0.2012.09.27.12.44.48
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 27 Sep 2012 12:44:50 -0700 (PDT)
Message-ID: <5064AC8D.1080706@gmail.com>
Date: Thu, 27 Sep 2012 21:44:13 +0200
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
	<50635C40.5000803@gmail.com>
	<1348758333.1735.7.camel@opensuse.site>
In-Reply-To: <1348758333.1735.7.camel@opensuse.site>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigED1D0BE30641FCB913FC0D82"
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
X-List-Received-Date: Thu, 27 Sep 2012 19:45:08 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigED1D0BE30641FCB913FC0D82
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.09.2012 17:05, Andrey Borzenkov wrote:

> =D0=92 =D0=A1=D1=80., 26/09/2012 =D0=B2 21:49 +0200, Vladimir '=CF=86-c=
oder/phcoder' Serbinenko
> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> I have no time to write this doc and
>> nobody else proposed himself to do it.
>=20
> What does it involve beyond submitting a patch for documentation? I ask=

> because a while back I sent small doc patch and as still there is no
> response I am not sure - was content wrong, was submission wrong or
> documentation changes must go via different route.
>=20

Can you give me a link? I must have missed it.

> Thank you
>=20
> -andrey
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigED1D0BE30641FCB913FC0D82
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBkrJ4ACgkQNak7dOguQgn5ngEAgqgwIjAZ+kDx4NGNZ6WbXJQX
uhbg+v+xHrObB5urJ98A/2rxNMvCjvbEX0PdgrB+7n7cHAzslf3ghOnMg2alolm4
=95YN
-----END PGP SIGNATURE-----

--------------enigED1D0BE30641FCB913FC0D82--

