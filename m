Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QZmB1-00052H-0x
	for mharc-grub-devel@gnu.org; Thu, 23 Jun 2011 11:50:43 -0400
Received: from eggs.gnu.org ([140.186.70.92]:60725)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZmAw-00050X-Kk
	for grub-devel@gnu.org; Thu, 23 Jun 2011 11:50:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZmAu-0002aU-KQ
	for grub-devel@gnu.org; Thu, 23 Jun 2011 11:50:38 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:50405)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZmAu-0002aG-4S
	for grub-devel@gnu.org; Thu, 23 Jun 2011 11:50:36 -0400
Received: by wwf22 with SMTP id 22so1655352wwf.30
	for <grub-devel@gnu.org>; Thu, 23 Jun 2011 08:50:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=FmvNNxKzL3DxQHIo6mYsvjsgIxMN4qErMaaIFRQYQp4=;
	b=gUY+ahKglymZ16LWbBY5ct2FtYRjS/nTfq73+dIBevlTt0F4hrJkE8wWDqHFYJtZyM
	AfAPGxVGn5bZt/xxAkVWitcSQrB54U00A87oJZhbjcuE5sTfFf2Hl3Q8YNbGhf4WG4/e
	faB5HTLTjED//6mvjSKErnbqcP8JEI6Rh1S+8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=XrNEIbsnH6XMUflFqoJE4EKWSm8m/XrQ6hdu9LtcP75aySKiEgH26ArrQOvi3kVx0u
	yCNkIsZR9ZJL0I374dAXfwDfg0S41Y6/Ekso45xg56aI5XaYPZm/z5AdG0z2I2cGmIPs
	FYTyEuXXozZspn/xY/JaSAXCC3G3apdMrFvkc=
Received: by 10.227.203.145 with SMTP id fi17mr2057155wbb.106.1308844234584;
	Thu, 23 Jun 2011 08:50:34 -0700 (PDT)
Received: from debian.x201.phnet (183-81.62-81.cust.bluewin.ch [81.62.81.183])
	by mx.google.com with ESMTPS id
	en1sm1330412wbb.18.2011.06.23.08.50.31
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 23 Jun 2011 08:50:31 -0700 (PDT)
Message-ID: <4E0360C5.5040908@gmail.com>
Date: Thu, 23 Jun 2011 17:50:29 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: vi-like keys on grub menu
References: <20110530142307.GA3501@pavo.local>
In-Reply-To: <20110530142307.GA3501@pavo.local>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2898A4A1C803D766413648B0"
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
X-List-Received-Date: Thu, 23 Jun 2011 15:50:40 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2898A4A1C803D766413648B0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 30.05.2011 16:23, Chris Jones wrote:
> I'm so used to using =E2=80=98hjkl=E2=80=99 rather than the =E2=80=98ar=
row=E2=80=99 keys that I would
> like to be able to use them to move around the grub menu entries.
>
it's not as easy as that since these keys can already be used for
hotkeys and it would also require complete rewrite of menu editing code.
Unless someone proposes a way to nicely integrate the both possibilities
(both code-wise and interface-wise), it's rejected. And even then it
feels like featuritus. In any case I won't spend any of my time coding th=
is.
> Is this configurable?
>
> If not, has this already been requested, and possibly rejected as
> frivolous?
>
> Aren't there keyboards out there any more that do not have arrow keys?
>
We use Ctrl+ combinations on those
> Thanks,
>
> CJ
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig2898A4A1C803D766413648B0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF0EAREKAAYFAk4DYMUACgkQNak7dOguQgl6VQD8C9DRSM5SGze0SNtPbL1N6NXl
rgj9N3JhFjd1VwFco7wA+KkHt/FVXQ1wVIQXd7GT7jVIdF+X5812qnftgSgy6t4=
=uHOi
-----END PGP SIGNATURE-----

--------------enig2898A4A1C803D766413648B0--

