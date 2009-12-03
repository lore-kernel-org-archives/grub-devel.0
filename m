Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGIEd-0004n6-Hm
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 15:25:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGIEb-0004mZ-Vl
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:25:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGIEX-0004kZ-DB
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:25:05 -0500
Received: from [199.232.76.173] (port=33400 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGIEX-0004kU-4n
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:25:01 -0500
Received: from mail-ew0-f210.google.com ([209.85.219.210]:48128)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NGIEW-0007is-Oe
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:25:00 -0500
Received: by mail-ew0-f210.google.com with SMTP id 2so924904ewy.8
	for <grub-devel@gnu.org>; Thu, 03 Dec 2009 12:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=0hI3HrwMKwgIiEyj1vBiQgBnISvgslauwcRdPzfCa14=;
	b=eEbP709qyMtdac2Mogtbvjtof9U37+YT0LSDtCipRh0XYW+pkAGo8IPta6AYOJjQXG
	CLeRSHevUugSAojyBmB5z7ev5mdEbsrfkpL2XFs3NVInuDVzHf57RkWtLHiK8ClRQODT
	YxoTqJVe+B71CJGnvMI7vKGu5alZeEljUeOTc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=oe9MIY/Qqug710SJPcNI17mr3J2Vl52SXr8asEa8bj5Gptf2OxiKHtK52pGulnYcIa
	LTy2WL2j512gCPy+OylMJ15ixEmBafMG3cRYnnHOxihChvjzlxHu+SChGbigmTrbYThE
	LUBHAEvSqJJqBdhAzFU9u8xeoLcUleme4mnH0=
Received: by 10.213.96.205 with SMTP id i13mr9567553ebn.95.1259871900443;
	Thu, 03 Dec 2009 12:25:00 -0800 (PST)
Received: from debian.bg45.phnet (gprs01.swisscom-mobile.ch [193.247.250.1])
	by mx.google.com with ESMTPS id 14sm1518172ewy.7.2009.12.03.12.24.49
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 03 Dec 2009 12:24:49 -0800 (PST)
Message-ID: <4B181E03.4080600@gmail.com>
Date: Thu, 03 Dec 2009 21:22:27 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: David Miller <davem@davemloft.net>
References: <20091203.021729.127643119.davem@davemloft.net>	<4B17A04D.20505@gmail.com>
	<20091203.110218.244112962.davem@davemloft.net>
In-Reply-To: <20091203.110218.244112962.davem@davemloft.net>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4734FCC48FFE578D4F3E1430"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel@gnu.org
Subject: Re: [PATCH]: Fix sparc64 build...
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Dec 2009 20:25:06 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4734FCC48FFE578D4F3E1430
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

David Miller wrote:
>> Committed.
>>    =20
>
> Thanks.
>
>  =20
You can commit to bzr yourself actually. And unless Robert objects I
guess your permission to tangle with sparc parts as you see fit is still
valid
>> BTW in experimental we merged sparc64's and i386's grub-install. Do
>> you think it would make sense to merge some other tools as well?
>>    =20
>
> Maybe.  I made a lot of changes when I cribbed the i386 versions,
> and made some cleanups as well, but some portions should be sharable.
>
>  =20
For me the main reason for or against it is break probability. Merging
will avoid stupid breakages like ones you fixed but may introduce more
subtle ones

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig4734FCC48FFE578D4F3E1430
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksYHgMACgkQNak7dOguQgkHAgEAoSVCC2JfaN+V+H7DgvdaiZ8b
yHgQ6/IU9B3EPQj6gYkA/i7zHMF7/s8KxuIkMpyq9DlmKUAtlYyAwiGZgX314VfL
=nyiM
-----END PGP SIGNATURE-----

--------------enig4734FCC48FFE578D4F3E1430--



