Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGIH0-0005fd-DU
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 15:27:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGIGy-0005eV-5a
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:27:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGIGt-0005aS-9J
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:27:31 -0500
Received: from [199.232.76.173] (port=33456 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGIGt-0005aF-3q
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:27:27 -0500
Received: from ey-out-1920.google.com ([74.125.78.144]:7367)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NGIGs-00080k-Nj
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:27:26 -0500
Received: by ey-out-1920.google.com with SMTP id 3so435307eyh.34
	for <grub-devel@gnu.org>; Thu, 03 Dec 2009 12:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=qpi5LMU4j39L05p/AW6K/CSOwhBqz9+dgAA1bMJ6Njc=;
	b=qo8TZFcuNmTYsb4gy3VC7UwayhPXx4CIkp6Y9Ko55eHm9wK30lWTjQGK//frEc8fTF
	9YeSwLJsLc1QuZfh3wxPmnhQmLpY6mUj6p9YL257u2FO090HMWFeDbbYgSz5rFRZ3uTs
	uPNHmo5cFF6Hl7/XDIokASsE6OirAds+8ddJs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=IUcckQA2iTi1Bv4Or02Yywfmiq29wCW34MkpXJQDZs2iDunKYk0wSqn3a6mvtSmv+Y
	Z56NeU/b/x3ddbPbeLTWsWSmOE4yEfyMDsSQF0pM4+zE91QY8BiIRXVCZtf0POMBB5d+
	Dy+MwaJ2HDfh+7M6PKhno+lFJVsK23YWPSwFM=
Received: by 10.213.37.76 with SMTP id w12mr7306675ebd.84.1259872045934;
	Thu, 03 Dec 2009 12:27:25 -0800 (PST)
Received: from debian.bg45.phnet (gprs01.swisscom-mobile.ch [193.247.250.1])
	by mx.google.com with ESMTPS id 15sm1514472ewy.12.2009.12.03.12.27.24
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 03 Dec 2009 12:27:25 -0800 (PST)
Message-ID: <4B181F2A.6020205@gmail.com>
Date: Thu, 03 Dec 2009 21:27:22 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091202202646.GD23641@turki.gavron.org>	<4B17D641.4070000@gmail.com>	<20091203180151.GH23641@turki.gavron.org>
	<4B181953.4050604@duboucher.eu>
In-Reply-To: <4B181953.4050604@duboucher.eu>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig69F30CC3C6F6FEBA31923903"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: USB device not seen by grub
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
X-List-Received-Date: Thu, 03 Dec 2009 20:27:32 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig69F30CC3C6F6FEBA31923903
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


>
>     You could do this easily using a serial null-modem cable, but I don=
't
> think you have one. :(
>     Also, the uhci module was making Grub2 hang on an HP nc8430, though=
 I
> don' remember having reported this here.
>
There is an issue that somewhere grub misses a delay between uhci
commands. When enabling debug=3Dall this hang goes away. My laptop has
this issue too. I hope to have time soon to fix it


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig69F30CC3C6F6FEBA31923903
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksYHyoACgkQNak7dOguQglOcwEAihiv6o296tfReQxZM43U7g5W
7dbz7linH7lAOuHo0rkA/A6CCznRd64na4Lr17LNebWa6VrVm05spDzCtCBk6O4P
=I4GP
-----END PGP SIGNATURE-----

--------------enig69F30CC3C6F6FEBA31923903--


