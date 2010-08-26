Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OolfY-000697-4F
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 19:15:40 -0400
Received: from [140.186.70.92] (port=49171 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OolfQ-00067u-UU
	for grub-devel@gnu.org; Thu, 26 Aug 2010 19:15:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OolfM-0004kV-3j
	for grub-devel@gnu.org; Thu, 26 Aug 2010 19:15:32 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:40479)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OolfL-0004kI-Ua
	for grub-devel@gnu.org; Thu, 26 Aug 2010 19:15:28 -0400
Received: by bwz6 with SMTP id 6so1926330bwz.0
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 16:15:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=/OEcoTEfL3naK4d3KwMlv3y2pR0F38av61+YQC28a6w=;
	b=t48jWRuDgdUaAEcwUPGuhCKuCncFLNFHCx+eUymWW1DJgoeAYEojUWzi38DYMJ+AqU
	4YEP+/xXpfBptMkX76lpZSGxZXFmO49AeT5L7m0TsPZ365/1ELv9XENCvh+pkHEfJlqr
	vFmaY4DRHKLvDR0PvFk5fr8JrFaBd2fAXUFnA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=IGrCbRXX8EMokvlGHpwC/b309A2IyQQ858xX6sqI8CglVSRlYxkoezo5Oow/YaNamT
	rDbEF6k6R7WyFbqt1dlWIjWs7Of4Do3TMQ6tCT4dZ1rPPYyyGFwMDF0R6FzVgOT6ICV2
	sFAbQXq8Jd30CqmTp9QeYlEzvUvG41mmeIh6A=
Received: by 10.204.57.130 with SMTP id c2mr789187bkh.110.1282864526960;
	Thu, 26 Aug 2010 16:15:26 -0700 (PDT)
Received: from debian.bg45.phnet (gprs07.swisscom-mobile.ch [193.247.250.7])
	by mx.google.com with ESMTPS id x19sm2065754bkv.9.2010.08.26.16.15.23
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 26 Aug 2010 16:15:26 -0700 (PDT)
Message-ID: <4C76F58D.6020304@gmail.com>
Date: Fri, 27 Aug 2010 01:15:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4C7519E8.90907@gmail.com> <20100826230527.GA26246@pina.cat>
In-Reply-To: <20100826230527.GA26246@pina.cat>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8A3C837D3B25CDA9C7DDFC63"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Plans on 1.99 release
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Aug 2010 23:15:38 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8A3C837D3B25CDA9C7DDFC63
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08/27/2010 01:05 AM, Carles Pina i Estany wrote:
> > 3) Keyboard layouts and related USB improvements
>  =20
> Maybe I've missed something. When I did it some months ago was working
> fine, but we had some design issue (I think that Vladimir wanted to
> change something, I don't remember if I changed or I didn't).
>
> In any case: if nobody has done anything after that, I'll try to catchu=
p
> and make the required changes.
>
>  =20
It's sitting in
sftp://bzr.savannah.gnu.org/srv/bzr/grub/branches/kbdlayouts/. I already
did most of the necessary changes. There are still issues with
grub-kbcomp, some USB issues (hub code, I have solution but it needs
more testing) and some AT issues (have solution, needs testing)
> Probably more news soon.
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig8A3C837D3B25CDA9C7DDFC63
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkx29Y0ACgkQNak7dOguQgm7XQD+NHFkFujjbpd1O4q3cr7IShpb
gU9QSzckEwzTBTksD7wBALj0um4+Lagk6ye77+YGljwTdv9eyoIqW6LzOH+YppzS
=grmb
-----END PGP SIGNATURE-----

--------------enig8A3C837D3B25CDA9C7DDFC63--

