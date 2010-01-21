Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXx5k-0004NV-Tu
	for mharc-grub-devel@gnu.org; Thu, 21 Jan 2010 08:28:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXx5i-0004KL-3T
	for grub-devel@gnu.org; Thu, 21 Jan 2010 08:28:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXx5h-0004J6-3Y
	for grub-devel@gnu.org; Thu, 21 Jan 2010 08:28:53 -0500
Received: from [199.232.76.173] (port=33483 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXx5g-0004Ig-I5
	for grub-devel@gnu.org; Thu, 21 Jan 2010 08:28:52 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:48722)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NXx5g-0002Px-4t
	for grub-devel@gnu.org; Thu, 21 Jan 2010 08:28:52 -0500
Received: by fg-out-1718.google.com with SMTP id 19so24833fgg.12
	for <grub-devel@gnu.org>; Thu, 21 Jan 2010 05:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=0aaCK3UDVeFsN5V5jyGjzGaqt5ULhVKwfEYgvX1aSew=;
	b=AXqBTeeOLYarCz270PoWvaClg1Ep9rNh83apIIoRNVBfwSpZXmIq/yLfqdUsIDUWZK
	XGMfP7Oiuhdqu0ij5sqGBzeEZT58bfFv5oZ4I8uXo/TMyyiq3xRLGW4R3TXFXBppmmBt
	hG8meXBM6VJ+9ENn1xR+le+1wixpDXrQ/wZeU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=MaZjGKImSplBjAzHnkZlZCBmQtv6JJFQTmq64ybHNdBwgft3xMDdxR3OQTpvV9TdJl
	vbDkHxIo2ivg+ijnczBqpEee/3cTsNRec6ILwvlst+ls+30NmXLt/467N59Png0zTWaR
	ShLgpz249ghjfnmH9lVJ7gZVjNQsFJ1QKjMvo=
Received: by 10.87.65.9 with SMTP id s9mr2375362fgk.48.1264080531044;
	Thu, 21 Jan 2010 05:28:51 -0800 (PST)
Received: from debian.bg45.phnet (60-8.77-83.cust.bluewin.ch [83.77.8.60])
	by mx.google.com with ESMTPS id e20sm2035281fga.17.2010.01.21.05.28.49
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 21 Jan 2010 05:28:50 -0800 (PST)
Message-ID: <4B585690.8090602@gmail.com>
Date: Thu, 21 Jan 2010 14:28:48 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <dd80fa511001210519t1a866220v7eb909868ae0cda7@mail.gmail.com>
In-Reply-To: <dd80fa511001210519t1a866220v7eb909868ae0cda7@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig68EF8A5C67D674B2E7A8ED36"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-mkfont and DejaVu font problems
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Jan 2010 13:28:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig68EF8A5C67D674B2E7A8ED36
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Evgeny K wrote:
> Hello!
>
> I'm currently developing a path to font functionality of grub2. Anti-al=
iased
> fonts (currently 8 bit AA, but probably sub-pixel AA for LCD too).
>
> There is one problem with DejaVuSansMono*.ttf fonts. When I'm trying
> to render glyphs with grub-mkfont's way, all of the glyphs are rendered=

> with baseline in the middle so glyph sticks to the top of the bitmap.
>
> While "grub-mkfont -v -v" still able to show complete glyph (i.e. glyph=

> image is not truncated) in the grub menu glyphs overlaps.
>
> FreeSans*.ttf (as example) does not have such problem.
>
> Does anybody know what the problem with DejaVu family might be?
>
>  =20
Bug in grub-mkfont is fixed in latest trunk
> Best regards, Evgeny.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig68EF8A5C67D674B2E7A8ED36
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAktYVpAACgkQNak7dOguQgmUpAD6A68KziUmOU4RrtJU/soyr4Hw
9Q8oIM89v+3jC/XEU9cA+wXyJcZTyHoipLjQEDzR+DoQI+1aFxuXp5vBvP1mBT9/
=ppXG
-----END PGP SIGNATURE-----

--------------enig68EF8A5C67D674B2E7A8ED36--


