Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOrqR-00036q-QF
	for mharc-grub-devel@gnu.org; Sun, 07 Apr 2013 11:49:27 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47538)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOrqJ-0002yx-Hf
	for grub-devel@gnu.org; Sun, 07 Apr 2013 11:49:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOrqC-0002Vs-4T
	for grub-devel@gnu.org; Sun, 07 Apr 2013 11:49:19 -0400
Received: from mail-ee0-f45.google.com ([74.125.83.45]:47354)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOrqB-0002V3-Uf
	for grub-devel@gnu.org; Sun, 07 Apr 2013 11:49:12 -0400
Received: by mail-ee0-f45.google.com with SMTP id c50so1237944eek.32
	for <grub-devel@gnu.org>; Sun, 07 Apr 2013 08:49:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=BvbPZVhq8MkajbYfmzZ3o9jLI1rmsql5JmWyKSts7t8=;
	b=aUoXWv8OI60AfVeSukPNodUYQJIXuOdiY6n38kf8RzzyuqKKYQPhsCGBJlgwZuq9sW
	syGmnd0aHVQ11sX/nLMmRWUeVh3dS3K3G+wMlfBjjO+q2gsg322Rd6gwfNuY6ia+CziX
	/0faSP2f+beqAz29hitYTTFb/Ygv4fQz7BX/mW2Y6NxVz02Qtf0zp+WDVYuJN5N9wp02
	VKUDMx+VGdssnB6nRh3gAZxS4Rpf3ogWXbnGqoQAuXOa7NWwVoBVzUnJzOaYS4FjK1pD
	yjlMgMDjtlCS4t/wLUz2jSnCdc1SCwEaLQWi4rF6AoLqWfzFs2hGDmOrDKQkw2miPK8q
	VNaQ==
X-Received: by 10.14.179.5 with SMTP id g5mr39812696eem.41.1365349751130;
	Sun, 07 Apr 2013 08:49:11 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id u44sm26935047eel.7.2013.04.07.08.49.10
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 07 Apr 2013 08:49:10 -0700 (PDT)
Message-ID: <51619575.50309@gmail.com>
Date: Sun, 07 Apr 2013 17:49:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] fix entry editor screen screen layout corruption in trunk
References: <20130217191559.1de3c574@opensuse.site>
	<515C2D17.2040800@gmail.com>
	<20130407162652.72df7a1f@opensuse.site>
In-Reply-To: <20130407162652.72df7a1f@opensuse.site>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig13E901C039637ECCD5145459"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.45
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
X-List-Received-Date: Sun, 07 Apr 2013 15:49:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig13E901C039637ECCD5145459
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.04.2013 14:26, Andrey Borzenkov wrote:

> =D0=92 Wed, 03 Apr 2013 15:22:31 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> On 17.02.2013 16:15, Andrey Borzenkov wrote:
>>
>>> See screenshot for what I get using current trunk.
>>>
>>> I do not pretend to fully understand all this code so review is
>>> appreciated. So far it does fix both gfxterm and console cases for me=
=2E
>>
>> I've fixed the same problem by much smaller logic change
>>
>=20
> Unfortunately now gfxterm case it completely broken. IIRC with my patch=

> it worked right in both cases ...
>=20

Thank you for reporting this. Fixed.



--------------enig13E901C039637ECCD5145459
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFhlXUACgkQNak7dOguQgmrawD/bHJv5PGzjk23aQovUngVD205
HzhoqSThD92POn8PeHkA/R9xmeNZDrmC9h52wigHbtjnhHRjR1xXoWQZADX2Xgh/
=ro6x
-----END PGP SIGNATURE-----

--------------enig13E901C039637ECCD5145459--

