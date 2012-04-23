Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMDoJ-0005Ch-8M
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 03:35:47 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45947)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMDoB-0005AS-4X
	for grub-devel@gnu.org; Mon, 23 Apr 2012 03:35:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMDo9-0003wP-Ce
	for grub-devel@gnu.org; Mon, 23 Apr 2012 03:35:38 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:61698)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMDo9-0003vt-3D
	for grub-devel@gnu.org; Mon, 23 Apr 2012 03:35:37 -0400
Received: by wibhj13 with SMTP id hj13so2018506wib.12
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 00:35:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=KLzum4gD9Je/APmbXpS+uMUNr2CsphDkX+Dx/YPT15Y=;
	b=N55OzXrs6PJamifWFxzRLEXG9VWsWPm6pslq7Ysr95i49W6UG0f4TDDYXvrNZhaCth
	Zf6GXXdTLTjWa5g4zMAnTkTsKvF9wWWBE7tXn5eWqKm54JbiJ0RTdrRZwkku8jGXhQ1Y
	nnBGA9CUplBRd+MbLZXrk4XXcbXivK8pemDfMvDQCvf4uhFje3/PELF0cVFJoaWIsghX
	PBtQDSklaSo/+MTQDwH5VzIg8cJAvMwveo4QBw+IvCZjAZ17HumtlMFbgvU4RE/45iz1
	lYGMget95ZR6nDltBeT5VgaLraW+UXlPXzEkS3YYMn9btJBcKEtquJz5rYkRbh9eV0+P
	RKDw==
Received: by 10.216.139.29 with SMTP id b29mr9427316wej.55.1335166535160;
	Mon, 23 Apr 2012 00:35:35 -0700 (PDT)
Received: from fedora.x201.phnet (51-232.197-178.cust.bluewin.ch.
	[178.197.232.51])
	by mx.google.com with ESMTPS id fl2sm32457048wib.2.2012.04.23.00.35.32
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 23 Apr 2012 00:35:33 -0700 (PDT)
Message-ID: <4F95063D.9090707@gmail.com>
Date: Mon, 23 Apr 2012 09:35:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:11.0) Gecko/20120329 Thunderbird/11.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] fix grub-probe fail on by-(id|uuid|path) device names
References: <20120420114048.GA31890@linux-dsax.tai.apac.novell.com>
	<4F915EDE.4070508@gmail.com>
	<CAOx4COV-P+PfhDKVsEF9vjd4BoiKFo-QFNJvT6qMd+vwSC7ypg@mail.gmail.com>
In-Reply-To: <CAOx4COV-P+PfhDKVsEF9vjd4BoiKFo-QFNJvT6qMd+vwSC7ypg@mail.gmail.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig324BA4196A9EAE6CDA0B5CB3"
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
X-List-Received-Date: Mon, 23 Apr 2012 07:35:44 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig324BA4196A9EAE6CDA0B5CB3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.04.2012 09:29, Michael Chang wrote:
> I'm cherry picking your patch into our package and will let you know
> once I found any problem.
>
> Btw, When I'm working on this, I'm not sure the *is_part =3D 1 should
> also be set somewhere after devmapper_out: ? Please correct me if I'm
> wrong.
No it shouldn't. There is only one place where we handle partitions on
devmapper code branch. It's just after get_linear_info call.



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig324BA4196A9EAE6CDA0B5CB3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+VBj0ACgkQNak7dOguQgmWqgEAm7us7jfM7e3c35K2hH21fLUA
WF8AsT6yldYqfZs3WZcA/jZX6yaXwQfvp0U7rUgy94XYoerMneSs1nZ5LtFp1Z23
=MqQV
-----END PGP SIGNATURE-----

--------------enig324BA4196A9EAE6CDA0B5CB3--

