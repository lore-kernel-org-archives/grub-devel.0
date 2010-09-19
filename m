Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OxIMO-0003qp-Cm
	for mharc-grub-devel@gnu.org; Sun, 19 Sep 2010 07:47:08 -0400
Received: from [140.186.70.92] (port=56679 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OxIMH-0003oh-MG
	for grub-devel@gnu.org; Sun, 19 Sep 2010 07:47:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OxIMC-000095-Ve
	for grub-devel@gnu.org; Sun, 19 Sep 2010 07:46:58 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:59514)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OxIMC-00008u-Qz
	for grub-devel@gnu.org; Sun, 19 Sep 2010 07:46:56 -0400
Received: by bwz10 with SMTP id 10so5173573bwz.0
	for <grub-devel@gnu.org>; Sun, 19 Sep 2010 04:46:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=P2iMS76TWeVSBJ7F8iw3HZgjFHzFiwBN2JGQwJeXxMQ=;
	b=LKrLGwrG8i/2XhNEibqfV22wX57WKe16KsONifBzQzQp6vVaSxFcOd57m/wU5U0U4w
	ZtDPbaevqHG1JA9VDiVBZGpvkAunT75CRRgspSp1tGDcR3lR/WuiAsoLIIiBS1KpcVpD
	xBHvoQtzzH2gRg+CrpiAtk1piL0pSXICR58ZA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=O7w8AkfhCXQWvQkwX56sdl+QlLgYorh8whE+qDj/LuiUyfv3pucw/CQ8aJNfZAlUHh
	GLswBJUaajdl6Ma0f36xgL8doqVtg4pcr48P4P047cTtS6vyjqtab/3it3BcYWIO0QZf
	/wxVK//tEAGP3K4C0gwpi5C4K0Rfeg4z8bdrg=
Received: by 10.204.47.38 with SMTP id l38mr5597311bkf.154.1284896815448;
	Sun, 19 Sep 2010 04:46:55 -0700 (PDT)
Received: from debian.bg45.phnet (cx-public-docking-1-074.ethz.ch
	[129.132.149.74])
	by mx.google.com with ESMTPS id 24sm5491091bkr.7.2010.09.19.04.46.53
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 19 Sep 2010 04:46:53 -0700 (PDT)
Message-ID: <4C95F825.9050603@gmail.com>
Date: Sun, 19 Sep 2010 13:46:45 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4C7519E8.90907@gmail.com>
	<20100826230527.GA26246@pina.cat>	<4C76F58D.6020304@gmail.com>
	<1282995082.14285.4.camel@pracovna>	<4C7AF2BB.2040606@gmail.com>
	<4C7AF7E1.7020204@gmail.com>	<1283551348.27688.89.camel@pracovna>	<1283621655.4824.25.camel@pracovna>	<1284312512.5714.83.camel@pracovna>	<1284378479.13334.53.camel@pracovna>	<1284401606.5929.3.camel@pracovna>
	<1284530296.6578.24.camel@pracovna>
In-Reply-To: <1284530296.6578.24.camel@pracovna>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF8921AA47E35F4B6E1CB2ECB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] USB serial - missing configuration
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
X-List-Received-Date: Sun, 19 Sep 2010 11:47:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF8921AA47E35F4B6E1CB2ECB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09/15/2010 07:58 AM, Ale=C5=A1 Nesrsta wrote:
> Hi,
>
> I did not find configuration of USB serial device, so I made this small=

> patch.
>
>  =20
Go ahead for trunk
> Regards
> Ales
>  =20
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



--------------enigF8921AA47E35F4B6E1CB2ECB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyV+CsACgkQNak7dOguQgl6RwD/ThYTgaRzY8TVvQEaM2GFBTt2
0UTWHQe2lgVAsiwyrsoA/1odocN8nzDk5X2aUX3KzqY1/lznPMPiP1OMp/SY6yDj
=u9fi
-----END PGP SIGNATURE-----

--------------enigF8921AA47E35F4B6E1CB2ECB--

