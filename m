Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjXZu-000321-1D
	for mharc-grub-devel@gnu.org; Wed, 20 Jul 2011 10:16:46 -0400
Received: from eggs.gnu.org ([140.186.70.92]:39599)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjXZh-0002yW-8D
	for grub-devel@gnu.org; Wed, 20 Jul 2011 10:16:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjXZf-0000Vy-CB
	for grub-devel@gnu.org; Wed, 20 Jul 2011 10:16:32 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:59415)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjXZe-0000Vk-WC
	for grub-devel@gnu.org; Wed, 20 Jul 2011 10:16:31 -0400
Received: by wwf22 with SMTP id 22so221333wwf.30
	for <grub-devel@gnu.org>; Wed, 20 Jul 2011 07:16:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=OoB+wbLmweoCM4BELwKwdzo49KJ4pugHRMzoZG02PxA=;
	b=xOcTZ3TIsWmo9Qck7hFCmvIwk7/qClTQAI/YntYrKaoFU8uZHP/KIV5eiMOPWJWUwb
	kakqcVhH+phWscS2Tm3LbR5IC5PvQnUgUdUOO7Es+c9Teg7QAkBvF5NB0zhE4OB9vchc
	igxi4g+bmAGUvey8rBpxpn9iU+JHm7atUo+Hs=
Received: by 10.227.58.65 with SMTP id f1mr7926590wbh.3.1311171389772;
	Wed, 20 Jul 2011 07:16:29 -0700 (PDT)
Received: from debian.x201.phnet (gprs19.swisscom-mobile.ch [193.247.250.19])
	by mx.google.com with ESMTPS id
	em16sm226084wbb.67.2011.07.20.07.16.25
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 20 Jul 2011 07:16:26 -0700 (PDT)
Message-ID: <4E26E336.6080600@gmail.com>
Date: Wed, 20 Jul 2011 16:16:22 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Alternative booting method for grub2
References: <4E263FDD.8010303@163.com> <4E26A33C.8080501@gmail.com>
In-Reply-To: <4E26A33C.8080501@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6D975A25EDFEBA0CB7374AC0"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Wed, 20 Jul 2011 14:16:42 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6D975A25EDFEBA0CB7374AC0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.07.2011 11:43, =EA=B9=80=EB=AF=BC=EC=A4=80 wrote:
> Thank you very much, Cui Lei.
> I find moddep.lst is in /boot/grub and /usr/lib/grub/i386-pc/.
> If I command as root in that folder, the result
>
> grub-mkimage: error: cannot stat ./pc.mod.
>
> please help me.
>
There should be no reason to use grub-mkimage directly on i386-pc
platform. Please use grub-install, grub-mknetdir or grub-mkrescue
depending on your goal. If your case isn't covered by any of them please
explain what you're trying to do.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6D975A25EDFEBA0CB7374AC0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4m4zYACgkQNak7dOguQglIuAD/SRVY8uFiycjHSLfiv/StBB4x
rcXeDSk9u6aVd/imIk8A/jycXKH610IIgXOuEBjVAh/ERqn4QQ6szOQWYjRJUlUJ
=cuIk
-----END PGP SIGNATURE-----

--------------enig6D975A25EDFEBA0CB7374AC0--

