Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGyhA-0001m1-UU
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 16:59:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:59232)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGyh8-0001lQ-6f
	for grub-devel@gnu.org; Wed, 26 Sep 2012 16:58:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGyh1-0006Oz-WA
	for grub-devel@gnu.org; Wed, 26 Sep 2012 16:58:58 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:48036)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TGyh1-0006Oh-Pb
	for grub-devel@gnu.org; Wed, 26 Sep 2012 16:58:51 -0400
Received: by wibhn17 with SMTP id hn17so997636wib.12
	for <grub-devel@gnu.org>; Wed, 26 Sep 2012 13:58:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=JjkrxmbKdp1OVQ1j+kKECMBSvgFfNaWtDFDRozB8RLQ=;
	b=x/doiu163whuDVFwk7g6+lNsmq/O9z5K6odIMiwvQJn+Yl3g+X2OvJdpLZSqImn8s0
	EGvhfvqp4yWnDsu6AP6za3WBOd5qSF7v7BEOOuBQgixS+5LwNsOrodd3N3ZA6mmMQRbm
	e0Xr1VNUsna7zoQWTy0uO+D+MhtK0q+7gKcsHVoE99+7/Q4/3pXe1wUAQZTj8wDS4gUP
	nK4511NNgCYgtikYO/BImo6yNu5WDAF5UjUa31cd4tf4aTN3IBGQXi2Ht+TbkvY8XmIJ
	oVAUIAKJKo6Ok77sokJCXsSIiVhFf5FTVy7oWexbx4CXzvANFG/vyLDKWhlcCQPrw6Zv
	1m3Q==
Received: by 10.216.72.5 with SMTP id s5mr248426wed.154.1348693130855;
	Wed, 26 Sep 2012 13:58:50 -0700 (PDT)
Received: from debian.x201.phnet (111-232.197-178.cust.bluewin.ch.
	[178.197.232.111])
	by mx.google.com with ESMTPS id t7sm9089313wix.6.2012.09.26.13.58.48
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 26 Sep 2012 13:58:49 -0700 (PDT)
Message-ID: <50636C85.5060601@gmail.com>
Date: Wed, 26 Sep 2012 22:58:45 +0200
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
	<FF43575D-09B3-4757-BA9D-34D2ECBC647F@colorremedies.com>
In-Reply-To: <FF43575D-09B3-4757-BA9D-34D2ECBC647F@colorremedies.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCCC2EDF9B29AAFF99224EC1A"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Wed, 26 Sep 2012 20:58:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCCC2EDF9B29AAFF99224EC1A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.09.2012 22:45, Chris Murphy wrote:

>=20
> On Sep 26, 2012, at 1:49 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko=
 wrote:
>=20
>>
>> It's an empty discussion since I have no time to write this doc and
>> nobody else proposed himself to do it. Until this changes this
>> discussion has no point.
>=20
> You have no time to write a doc you're admitting needs writing, but you=
 have time to tell people to RTFM for a FM that doesn't exist. You are no=
t entitled to use RTFM in this context.
>=20
> Using RTFM is legit when there's sufficient documentation available and=
 a user/developer is just being lazy. In that case, RTFM is amusing, appr=
opriate, and deserved. In this case, I think it was F'N rude.
>=20

The information in --help is enough if you know the subject in general,
and in particular understand the jargon. Most of your problems come from
inventing another meaning to jargon (like EFI System Partition is a
precise term).
But I get your point: I should have just ignored your mails altogether.

> Chris
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigCCC2EDF9B29AAFF99224EC1A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBjbIUACgkQNak7dOguQgklMQEArNJONB3I/63opqG7OuavsxwB
/t4WWlo7o5SyamFgKcgA/A/3lFQbzJ0QSEdmhY4ObVDK8FUOGxQCSkDLQ3hw5i5h
=45M4
-----END PGP SIGNATURE-----

--------------enigCCC2EDF9B29AAFF99224EC1A--

