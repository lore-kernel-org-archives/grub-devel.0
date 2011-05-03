Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QHBla-0002Gx-83
	for mharc-grub-devel@gnu.org; Tue, 03 May 2011 05:19:38 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47175)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHBlY-0002Gq-9B
	for grub-devel@gnu.org; Tue, 03 May 2011 05:19:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHBlX-0003s7-1p
	for grub-devel@gnu.org; Tue, 03 May 2011 05:19:36 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:57148)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1QHBlW-0003re-Sd; Tue, 03 May 2011 05:19:35 -0400
Received: by wyf19 with SMTP id 19so5890762wyf.0
	for <multiple recipients>; Tue, 03 May 2011 02:19:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=i52Rg/EzaGOkV+Fl/qK4lgSM5gdlWiexJcyanD+elSc=;
	b=PH4smyy6O7GL5LWkDByE/sS+rgnyPc3E6TjR74q3jU4UekB0gKmp0ehTNjc4I0xjEJ
	Pwfu+y4ZvMouVpWQrMfESIr0I4jbkfCrJi7/sxzvZ5TT72B5f+36YHT1H0r6S4U8Zyzk
	sYzB2jskKoEVhnT9UUV1CZN0ElwOMpFk0o2oA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=XH474rm8oFKl+Sjw7U6i9Q8eU8Eb3ugQGMWcrEGBHALUiOOAYEPvaPbdIbdDzvyQKB
	jbi7rC7NIx8Ytzlf47MvHAQn9bfX0QlwUV0+8oeKYeKfndz1/8h4TI2ALRAZhj7K2zbu
	GWkXQVidVcS3zXuRdR6YteKVv+BgrcPfTaaC4=
Received: by 10.216.71.136 with SMTP id r8mr3484488wed.0.1304414373920;
	Tue, 03 May 2011 02:19:33 -0700 (PDT)
Received: from debian.x201.phnet (hg-public-dock-11-dhcp.ethz.ch
	[82.130.80.11])
	by mx.google.com with ESMTPS id p5sm3881882wbg.11.2011.05.03.02.19.32
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 03 May 2011 02:19:33 -0700 (PDT)
Message-ID: <4DBFC8A3.6070103@gmail.com>
Date: Tue, 03 May 2011 11:19:31 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: Treutwein Bernhard <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
Subject: Re: grub-mklayout - Unknown key KP_Comma
References: <239CEBDEE83EB949A48B6DB812AA19F60308413C@ex2.zuv.uni-muenchen.de>
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F60308413C@ex2.zuv.uni-muenchen.de>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig86BD26D645DB5FA7FBEC92D3"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>, bug-grub@gnu.org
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
X-List-Received-Date: Tue, 03 May 2011 09:19:37 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig86BD26D645DB5FA7FBEC92D3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 03.05.2011 11:04, Treutwein Bernhard wrote:
> ckbcomp /usr/share/X11/xkb/symbols/de | ./grub-mklayout -o de.gkb
> Unknown key KP_Comma
> Unknown key KP_Comma
> Unknown key KP_Comma
> Unknown key KP_Comma
>
> These error messages appear to come from grub-mklayout, since=20
> ckbcomp /usr/share/X11/xkb/symbols/de > /dev/null
> doesn't produce them.
>
> May I ignore these messages?
yes

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig86BD26D645DB5FA7FBEC92D3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2/yKMACgkQNak7dOguQgm6OQD+IuT1NRjyF6Pp5QbpIAWLJtG8
rxP6GX6NYjMd4B1P8BAA/AjXhD+25xtE1M0tKM8tSYr9yNwHkc+Ykdxu9hSvrkp2
=0Wt6
-----END PGP SIGNATURE-----

--------------enig86BD26D645DB5FA7FBEC92D3--

