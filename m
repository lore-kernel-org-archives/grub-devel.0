Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOWfj-0005c8-N1
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 12:08:27 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60035)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOWfg-0005c0-OZ
	for grub-devel@gnu.org; Sun, 29 Apr 2012 12:08:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOWfe-00026A-V0
	for grub-devel@gnu.org; Sun, 29 Apr 2012 12:08:24 -0400
Received: from mail-wi0-f171.google.com ([209.85.212.171]:51088)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SOWfe-000265-MG
	for grub-devel@gnu.org; Sun, 29 Apr 2012 12:08:22 -0400
Received: by wibhj13 with SMTP id hj13so1579266wib.12
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 09:08:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=G9PevHHaYphJCz5B54+/FauYpdTc2HzIyJy98pePkgI=;
	b=PwNDRehXCu3k/D2IH1blB94a3WcA0OfV18SipH9eOr48J9JNjbuu5mJDLKA7zsWR/7
	hiXTO9w754AZI6GoNCO8rrq04WEZP/qfOhtJITL8kDymxa/rSTMPNetmNqAPDLzxIT8Q
	6rnpq3n09vPUXXrJnSD1auAGRpIUwpWLtDwz53zv7x9c1VXS1p4Ws62wD5g6Vc+tQcpH
	caqPEze+wmcniRATvc/Sxn88U2jqOYU7mpch1vl0CGZmAB/YwQ6FMi2c+3T8dQtIG7+D
	u/Y5jtlE90DpkgD/hWflsSWiOnuFkK5mkvpg1hqHj4vmch17fc3dvBp1p2M/Lo+QJ/zs
	hM/Q==
Received: by 10.216.132.6 with SMTP id n6mr9372269wei.26.1335715700715;
	Sun, 29 Apr 2012 09:08:20 -0700 (PDT)
Received: from debian.x201.phnet (226-72.76-83.cust.bluewin.ch. [83.76.72.226])
	by mx.google.com with ESMTPS id fl2sm34498458wib.2.2012.04.29.09.08.18
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 29 Apr 2012 09:08:19 -0700 (PDT)
Message-ID: <4F9D6770.20105@gmail.com>
Date: Sun, 29 Apr 2012 18:08:16 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub2
References: <1335651781.1819.3.camel@x60> <1335688206.1819.19.camel@x60>
	<4F9D05A5.6000607@gmail.com> <1335692180.1819.55.camel@x60>
	<1335715243.1819.92.camel@x60>
In-Reply-To: <1335715243.1819.92.camel@x60>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0F9C8FFFC02ECC0DC12D0A0B"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.171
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
X-List-Received-Date: Sun, 29 Apr 2012 16:08:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0F9C8FFFC02ECC0DC12D0A0B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29.04.2012 18:00, Svante Signell wrote:
> On Sun, 2012-04-29 at 11:36 +0200, Svante Signell wrote:
>> On Sun, 2012-04-29 at 11:11 +0200, Vladimir '=CF=86-coder/phcoder' Ser=
binenko
>> wrote:
>>> On 29.04.2012 10:30, Svante Signell wrote:
>>>> Adding grub-devel as Cc: maybe you can help me?
>>> Use newer GRUB
>> Well the grub version at debian-ports is grub*_1.99-21
>> +hurd.1_hurd-i386.deb and the latest Debian one is  1.99-21. So the
>> versions are the same. I have seen the discussion on this list for a
>> Hurd patch, and as I see it, the patch applied by Samuel for Debian is=

>> for the latest Debian version. Maybe there are later upstream versions=
,
>> but I am not sure if newer version will enter Debian/Wheezy, the freez=
e
>> is in less than two months.
> If I understand you silence right, there is no hope of any help from th=
e
> core grub developers. What a pity.
In upstream it's all fixed. We don't do any packaging. Contact Debian.
>  I will have to reinstall a working
> grub some other way then. Still wondering why ls /path lists all files,=

> including file.mod but ls /path/file.mod errors out??
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig0F9C8FFFC02ECC0DC12D0A0B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+dZ3AACgkQNak7dOguQgnUsgD+KX8IdIiRdudxdBdbYJWI7oMi
B89iGqx6SwIXKDXpRQoA/3sO6Y6EvSQ8CJ/k6opsoKswoezUjrotSpXOoGgYw7d1
=Zzyt
-----END PGP SIGNATURE-----

--------------enig0F9C8FFFC02ECC0DC12D0A0B--

