Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PavD6-0003Wx-Vo
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 14:09:21 -0500
Received: from [140.186.70.92] (port=47451 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PavD3-0003V7-Mp
	for grub-devel@gnu.org; Thu, 06 Jan 2011 14:09:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PavD2-0005CH-8N
	for grub-devel@gnu.org; Thu, 06 Jan 2011 14:09:17 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:42674)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PavD1-0005C0-UA
	for grub-devel@gnu.org; Thu, 06 Jan 2011 14:09:16 -0500
Received: by bwz16 with SMTP id 16so19282172bwz.0
	for <grub-devel@gnu.org>; Thu, 06 Jan 2011 11:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=dpO+TR17HvTooXUhvrodcqaDm9RK+TlXQwI5wkoEY/8=;
	b=c/QjOZeldlUSZb08kV9Gd5MyJPffYbiEcCmg+X6C5omE89+WlByqAuxXG8gz0hqcBS
	DvYC7/m+yJF45bIPF5Jpw1TH5HGP1xCnxAaoU+EwnOc9/uJMGBWF4gVff+2IPICmSgos
	AQrE8aEMxoG1t7vfn6NZ/3YF+mVnGW0/Fqogc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=aIhKGYNeQavrYMlpEQYCqikB8vGLvQZxsnoZ0166sjhevyxpAwkpXdtAP8mMKgtPec
	PLYfxTDMYnt+hRvA/Sei/V5f+evmhvMMpTWUKzRx8fOQNd3NQvwtvftgEMznUiRMY1VT
	f30MO9UgS/6AcN2NqPsP2grcg93qeIyfOPODc=
Received: by 10.204.114.148 with SMTP id e20mr218571bkq.168.1294340955024;
	Thu, 06 Jan 2011 11:09:15 -0800 (PST)
Received: from debian.bg45.phnet (gprs07.swisscom-mobile.ch [193.247.250.7])
	by mx.google.com with ESMTPS id x38sm12379618bkj.13.2011.01.06.11.09.11
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 06 Jan 2011 11:09:14 -0800 (PST)
Message-ID: <4D261342.1000204@gmail.com>
Date: Thu, 06 Jan 2011 20:08:50 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4D25FEC8.7020500@gmail.com> <4D260132.4050607@gmail.com>
	<4D26077C.1060106@gmail.com>
In-Reply-To: <4D26077C.1060106@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF186ED812469BC428D710E4B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Build failure on NetBSD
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
X-List-Received-Date: Thu, 06 Jan 2011 19:09:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF186ED812469BC428D710E4B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/06/2011 07:18 PM, Gr=C3=A9goire Sutre wrote:
> On 01/06/2011 18:51, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> This means that HAVE_DEVICE_MAPPER is defined. It shouldn't be. Can yo=
u
>> post config.log?
>
> (Too big for the list.)
>
> http://pastebin.com/YnFzxHKP
>
Looks like you actualy do have libdevmapper (I'm surprised it exists for
NetBSD) but not the headers. We should check for headers too.

> Gr=C3=A9goire
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF186ED812469BC428D710E4B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0mE0IACgkQNak7dOguQgl7hAEAvMYlFBMl9w1EuQJv7bWzvpow
8kypxR7DxmZ5aGItzd8A/0RXBamaK8a1BFya8fEyKusQj8fpz/TBvSDv2HIhEvXA
=FZBa
-----END PGP SIGNATURE-----

--------------enigF186ED812469BC428D710E4B--

