Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCMdf-0007oO-UZ
	for mharc-grub-devel@gnu.org; Sun, 22 Nov 2009 19:18:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCMdd-0007l7-Ac
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:18:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCMdY-0007kP-RP
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:18:41 -0500
Received: from [199.232.76.173] (port=39578 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCMdY-0007kM-M4
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:18:36 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:52790)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NCMdY-0007em-8S
	for grub-devel@gnu.org; Sun, 22 Nov 2009 19:18:36 -0500
Received: by bwz7 with SMTP id 7so5045091bwz.26
	for <grub-devel@gnu.org>; Sun, 22 Nov 2009 16:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=ouGVxVu80wrwyMQfIq0TP15gA9YxUDnK1NIRcFz3R98=;
	b=YXHVJNopA4gySOSv2qgaS4O4yXZskt7WQiWYtPRldbj/HYTVM8L4QPyS/Roek/4BQw
	h/hkltMJ3vBGqcvhIdUPR2um+liEHzYD2sBI1CxQflRRsAbdzKBZGj6LMhl8FLAt587S
	2biwCjFA8mOR/rFFKPl3XwS4tcwVhB3Y6gExc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Y+OKLWnIwjJNi2H8ZHKKhfG5YTe++uiJ9TdBBcCz4sRWT6UTvwTteH3fcMFW7rAMKu
	KxjZaeD/vf3bLUdEIwfgZ3SojuQcbQJp3gucqiy6c928YzVfh3u9pWkUCn20sqZfaTV9
	yNStubYYGCtUT5en9HSIlSfFou/ESzUOetjQ8=
Received: by 10.204.25.5 with SMTP id x5mr4018154bkb.166.1258935514589;
	Sun, 22 Nov 2009 16:18:34 -0800 (PST)
Received: from debian.bg45.phnet (gprs37.swisscom-mobile.ch [193.247.250.37])
	by mx.google.com with ESMTPS id 16sm957781bwz.15.2009.11.22.16.18.32
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 22 Nov 2009 16:18:33 -0800 (PST)
Message-ID: <4B09D4CA.9050903@gmail.com>
Date: Mon, 23 Nov 2009 01:18:18 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091123001518.GA13208@pina.cat>
In-Reply-To: <20091123001518.GA13208@pina.cat>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD766B1367D285D19AE4BE019"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: gettext order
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
X-List-Received-Date: Mon, 23 Nov 2009 00:18:42 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD766B1367D285D19AE4BE019
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Carles Pina i Estany wrote:
> Hello,
>
> Tomorrow Monday I will probably gettextize the help of the all
> grub_register_command.
>
> Is it all right?
>
> In general, I would translate mainly all grub_printf that has user
> messages. I will do it in a different patch set than the
> grub_register_command.
>
>  =20
If you see a good spot where all messages should be translated avoid
adding _ to it. Function calls are expensive. Rather than that add
gettext call in callee and register a new gettext keyword for .pot
generation.
> >From the utilities, something that would be good to priorize?
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD766B1367D285D19AE4BE019
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksJ1NUACgkQNak7dOguQgkOzAEApH43+qiSzRGfyvOfHGD+jD6D
ES/+pr1sFkyWYZKn0C0BAJx18Bv2Gsh2jJNaKQ+sNYU4RbiSvJqCscFoEadsrLGR
=cQ7X
-----END PGP SIGNATURE-----

--------------enigD766B1367D285D19AE4BE019--


