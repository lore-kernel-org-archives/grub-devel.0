Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OsIQN-0004ls-16
	for mharc-grub-devel@gnu.org; Sun, 05 Sep 2010 12:50:35 -0400
Received: from [140.186.70.92] (port=56138 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OsIQL-0004lg-3u
	for grub-devel@gnu.org; Sun, 05 Sep 2010 12:50:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OsIQJ-0007Cz-OJ
	for grub-devel@gnu.org; Sun, 05 Sep 2010 12:50:32 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:62796)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OsIQJ-0007Cr-Gj
	for grub-devel@gnu.org; Sun, 05 Sep 2010 12:50:31 -0400
Received: by ewy28 with SMTP id 28so2137759ewy.0
	for <grub-devel@gnu.org>; Sun, 05 Sep 2010 09:50:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=W3/7+7e44ENMWCh0yszuoOtZy7A2VHDhhC7rIZGIMB4=;
	b=KYKnWsyzmzcgBqjy3IDjqU9egyxOsgStP40xInWwFXS5L98ssjde9lx5k9c/DKm1ds
	iWwSLaf7CGzgu2KlJEt+l4AFnsWxY6ESmdKrK4MzIVNVeWKTNeFk5s+DWZX/qJowVhmP
	eYdYcI5r7IkMrZBdg5fL4HXAfIONkaucF8M+4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=EGaCgoCJYKFJ7G500Q6BiK7OVUprRGQ5kPUa3reJh2RmY6AJ/yjGV9vowj1p1ahQ2L
	Vw6ODig6WqOFtLSJ6ck7duJBhu1i1RyP4fTvmcXxJglz1ZCER0Kh8d5MS424wCDrLY/8
	ZmA5AHP13yPMDt9jzkKRqwmythxNIF86YzVp4=
Received: by 10.213.3.14 with SMTP id 14mr1178571ebl.51.1283705430574;
	Sun, 05 Sep 2010 09:50:30 -0700 (PDT)
Received: from debian.bg45.phnet (124.117.63.81.cust.bluewin.ch
	[81.63.117.124])
	by mx.google.com with ESMTPS id a48sm6562964eei.12.2010.09.05.09.50.28
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 05 Sep 2010 09:50:28 -0700 (PDT)
Message-ID: <4C83CA4D.8030103@gmail.com>
Date: Sun, 05 Sep 2010 18:50:21 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <201004082355.28650.szymon@janc.net.pl>
In-Reply-To: <201004082355.28650.szymon@janc.net.pl>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8CBEE8BAEBC0E56083A5C2B3"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] support for xz compression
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
X-List-Received-Date: Sun, 05 Sep 2010 16:50:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8CBEE8BAEBC0E56083A5C2B3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04/08/2010 11:55 PM, Szymon Janc wrote:
> Hello,
>
> New version with various fixes, most noticable : seek support, respect =
not=20
> easly seekable flag, BCJ support.
>
> This patch depends on 04_transparentio.diff from previous post.
>
> Commenst and testing are welcome.
>
>  =20
Merged together with few followup patches and my bugfixing. Thanks
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig8CBEE8BAEBC0E56083A5C2B3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyDyk0ACgkQNak7dOguQgmuZQD/WA94jgFuEGcSzs9Qy2XCuAfc
mYFbKxG0fZEm6mQvYToA/R4UM7vbiloN+amvFjImkR40Y9FT4TafR6fTrSzJ22Tz
=hQMF
-----END PGP SIGNATURE-----

--------------enig8CBEE8BAEBC0E56083A5C2B3--

