Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Phczp-0001o2-J7
	for mharc-grub-devel@gnu.org; Tue, 25 Jan 2011 02:07:21 -0500
Received: from [140.186.70.92] (port=47696 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Phczl-0001ng-DF
	for grub-devel@gnu.org; Tue, 25 Jan 2011 02:07:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Phczk-0005TT-BF
	for grub-devel@gnu.org; Tue, 25 Jan 2011 02:07:17 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:47115)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Phczj-0005T7-UF
	for grub-devel@gnu.org; Tue, 25 Jan 2011 02:07:16 -0500
Received: by wyj26 with SMTP id 26so5515802wyj.0
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 23:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=569zI/Hf+hQfiTgd5Cvc4fR8IRlyQQTsvYBEJH6H0jE=;
	b=BiAc2iio6CtzR9aaY8m/z+IZJpU+BXalHfp9LCCs4mGRDXOuGicJAu3Waugo14sl79
	IWVf6vvz6o2Sbr9/mVaElmLyWxWiMJnlYlO4kwMwBxo4fzMWPlwpdgeXBOa/knh98NTC
	hnSK69JUJrbd8DkR30x0nrfTMZHrhVsmRBU90=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Ja/BhftHUeg1AOJ8gJyZhHDGWIGQsYBDBIxN61ZwUDZK7jLfdTu7cQvIhB5psWdqsN
	SBbfS6M05BUqunPbHB922iYPqxZu2WJQurxwk978XrtE1JLJt2edYAvTFdX4xBZtqLqx
	xkvYATqIXGYyyX3JjlRgpNBf2GhMcXvhPETVk=
Received: by 10.216.187.71 with SMTP id x49mr4904829wem.111.1295939235100;
	Mon, 24 Jan 2011 23:07:15 -0800 (PST)
Received: from debian.x201.phnet (gprs51.swisscom-mobile.ch [193.247.250.51])
	by mx.google.com with ESMTPS id
	t11sm7016747wes.41.2011.01.24.23.07.13
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 24 Jan 2011 23:07:14 -0800 (PST)
Message-ID: <4D3E766A.1030005@gmail.com>
Date: Tue, 25 Jan 2011 08:06:18 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTimeoyX1oe6QLouguK37CjNVq51BEjjVrojOrZWN@mail.gmail.com>
In-Reply-To: <AANLkTimeoyX1oe6QLouguK37CjNVq51BEjjVrojOrZWN@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig282F82C22D6EF4E0E1943169"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: USB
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
X-List-Received-Date: Tue, 25 Jan 2011 07:07:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig282F82C22D6EF4E0E1943169
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/25/2011 07:14 AM, Sasi Mudannayaka wrote:
> I like to add USB support for GRUB. Can you tell me where to start
> looking
> Because I'm kind of lost now
What kind of USB code? GRUB2 already has UHCI and OHCI code but no EHCI
or xHCI code. We already support usbms, usb_keyboard and some usbserial
devices.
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



--------------enig282F82C22D6EF4E0E1943169
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0+dmoACgkQNak7dOguQgmu3gD/Vyoqio9+8gyk0PjXwtiDUfsI
XRD/vNN6Hsj2pQ4lHkwA/3lyfRaJmHSB8G2BuO6ILTDM3WwC6zbcChs0IGPRMDXK
=Avuh
-----END PGP SIGNATURE-----

--------------enig282F82C22D6EF4E0E1943169--

