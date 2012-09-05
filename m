Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T9GHo-0004D9-Aj
	for mharc-grub-devel@gnu.org; Wed, 05 Sep 2012 10:08:56 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41929)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1T9GHl-0004D3-63
	for grub-devel@gnu.org; Wed, 05 Sep 2012 10:08:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1T9GHb-00016q-Ih
	for grub-devel@gnu.org; Wed, 05 Sep 2012 10:08:53 -0400
Received: from mail-bk0-f41.google.com ([209.85.214.41]:39184)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1T9GHb-00016k-BQ
	for grub-devel@gnu.org; Wed, 05 Sep 2012 10:08:43 -0400
Received: by bkcjc3 with SMTP id jc3so284191bkc.0
	for <grub-devel@gnu.org>; Wed, 05 Sep 2012 07:08:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=sONOIH7wJyrD+WDKwjGOr6Cfx7vyDWYO9OYFHIHm8yI=;
	b=c+BdALFyO423MAwyQFctl9voOTvoz76nZfoDy72qt9P3Q8RRw7EmS7KVUV6gAf2PaT
	1dre7Nq4o6DhcBL93W2+22b4ZpLfQWEFvkcxZ2/DJBQqAVRZXV6P7M4OS6SbtO9tbtF4
	xAuuZl+/fQAS0+Oksb7zPn1xXrHcuJcaLEd02a3K50r2+P8qKcaUtJHQN0R/0VKauD9g
	pNJq4QOxm5yTrMHKvxwP61N/c5+744oyxRyYLsd6n+kKvV3aaJtgK4/uLKoMPqkyWJ0o
	0UHJgUG6oKqc5Ia0Mu8FFyN47zteR5o76eXIvtC9oMTD3YJRNBbTlG7dwR5zPrqaHw15
	88Lg==
Received: by 10.204.157.7 with SMTP id z7mr9637559bkw.14.1346854122430;
	Wed, 05 Sep 2012 07:08:42 -0700 (PDT)
Received: from debian.x201.phnet (75-233.197-178.cust.bluewin.ch.
	[178.197.233.75])
	by mx.google.com with ESMTPS id n5sm1261939bkv.14.2012.09.05.07.08.35
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 05 Sep 2012 07:08:40 -0700 (PDT)
Message-ID: <50475CE1.9070109@gmail.com>
Date: Wed, 05 Sep 2012 16:08:33 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.6esrpre) Gecko/20120817 Icedove/10.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org, Jiri Slaby <jslaby@suse.cz>
Subject: Re: [PATCH 1/5] search for fonts in /usr/share/fonts/uni
References: <1341864150-9588-1-git-send-email-jslaby@suse.cz>
In-Reply-To: <1341864150-9588-1-git-send-email-jslaby@suse.cz>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig405A089DB4583625F9FE2553"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Wed, 05 Sep 2012 14:08:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig405A089DB4583625F9FE2553
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Committed, thanks. Next time please attach ChangeLog entry. It will
speed up the handling of your patch.
On 09.07.2012 22:02, Jiri Slaby wrote:

> diff --git a/configure.ac b/configure.ac
> index 3a95b04..5ea7ffe 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -242,7 +242,7 @@ fi
>  FONT_SOURCE=3D
> =20
>  for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
> -  for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/uni=
font; do
> +  for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/uni=
font /usr/share/fonts/uni; do
>      if test -f "$dir/unifont.$ext"; then
>        FONT_SOURCE=3D"$dir/unifont.$ext"
>        break 2



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig405A089DB4583625F9FE2553
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBHXOEACgkQNak7dOguQglZDQD+PD+39ET+UrKjMvyS3oADjkZ5
K8TD/OIcm9fahzUj/fwA/iaz/mQy1mNHT319pkwJ+CLnozMA/DGalEDJSgjrANGp
=69qx
-----END PGP SIGNATURE-----

--------------enig405A089DB4583625F9FE2553--

