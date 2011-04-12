Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9ZjP-0006pK-SY
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 05:17:55 -0400
Received: from eggs.gnu.org ([140.186.70.92]:55411)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9ZjO-0006p9-1y
	for grub-devel@gnu.org; Tue, 12 Apr 2011 05:17:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9ZjM-000057-Or
	for grub-devel@gnu.org; Tue, 12 Apr 2011 05:17:54 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:45513)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9ZjM-000050-Ke
	for grub-devel@gnu.org; Tue, 12 Apr 2011 05:17:52 -0400
Received: by wyf19 with SMTP id 19so6527841wyf.0
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 02:17:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=y18sRy3AdqmCFJ6GGu50hqTAMhm4Hh6EsPXXJKpDEkk=;
	b=gHAutrAHOo2fsBoBbFr92vTWxiQk3NNaVlFPgDmpQHsylUzJykhnFGiaifbcqoNyo9
	rAas3rO3aZOXW+Z0sMNnKxJTa+o0ujQX6gve7IENoBZ0Z51pwbc+BwBFxYhnskCPuNB0
	jcYWDFBroU97wEV+k5j3/V+6tWqO2KxiDgZuA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=Nt+p1qaIuBh9qFV9z0MakeI0Avn5zwWmOm4nOXE6HtGWVyOtne/2bIbniwoFuZVC9w
	kxqfYFGKvev38WTy8cgqXYmlBS7CAiLOZvh+kSoKqjBkzNkG4wuaDOGznPfXKFuhH5D5
	oH/mcx19tEY3rkom5Dij5npAEbnSyl+z3Hlgo=
Received: by 10.227.61.16 with SMTP id r16mr6226731wbh.24.1302599871583;
	Tue, 12 Apr 2011 02:17:51 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-4-192.ethz.ch
	[129.132.244.192])
	by mx.google.com with ESMTPS id ed10sm596291wbb.32.2011.04.12.02.17.48
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 12 Apr 2011 02:17:50 -0700 (PDT)
Message-ID: <4DA418B5.3060406@gmail.com>
Date: Tue, 12 Apr 2011 11:17:41 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: Naresh Bhat <nareshgbhat@gmail.com>
Subject: Re: GRUB error "Cannot allocate protected mode pages"
References: <BANLkTikbHARwjvxQr1PFntt1F6cFf6-ukg@mail.gmail.com>
In-Reply-To: <BANLkTikbHARwjvxQr1PFntt1F6cFf6-ukg@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig37EE0E75761682F3C487C3B9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Apr 2011 09:17:55 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig37EE0E75761682F3C487C3B9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12.04.2011 10:56, Naresh Bhat wrote:
> Hi Vladimir,
>
> I was going through the discussion for the below error and I found
> your comment http://www.mail-archive.com/grub-devel@gnu.org/msg15357.ht=
ml
>
> "error: Cannot allocate protected mode pages."
It's the relocator patch and it's already included upstream. Did you
already sent me the output of debug=3Drelocator I requested?
> Can you please give me the link to the patch which resolves the issue
> ? Is it available in the following git tree
> http://git.felk.cvut.cz/pub/git?p=3Dgrub2.git;a=3Dshortlog ? If so plea=
se
> let me know which is that patch
>
> -- Thanks and Regards
> "For things to change, we must change"
> -Naresh Bhat
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig37EE0E75761682F3C487C3B9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2kGLUACgkQNak7dOguQgnapgEAhNQUNQcesZ4z1KvbfQsrs7Tb
CbmybIgYJj50NDFysfwA/Aq94RkGuwuWivCbrefkafMK1PyhmmZhGVK6vjz6cpJm
=AKD+
-----END PGP SIGNATURE-----

--------------enig37EE0E75761682F3C487C3B9--

