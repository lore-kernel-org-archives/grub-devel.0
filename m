Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUkao-0002FC-3L
	for mharc-grub-devel@gnu.org; Fri, 02 Jul 2010 14:04:02 -0400
Received: from [140.186.70.92] (port=52841 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OUk6k-0003yc-V1
	for grub-devel@gnu.org; Fri, 02 Jul 2010 13:33:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OUjuZ-0008V2-V9
	for grub-devel@gnu.org; Fri, 02 Jul 2010 13:20:25 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:63239)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OUjuZ-0008Ur-ON
	for grub-devel@gnu.org; Fri, 02 Jul 2010 13:20:23 -0400
Received: by bwz9 with SMTP id 9so2153857bwz.0
	for <grub-devel@gnu.org>; Fri, 02 Jul 2010 10:20:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=yeHk0wWEzEHlYDn3sZ0OSHk6V1Z+n3x4tFwZXKelzEM=;
	b=dV2Urq6qHivtZAdv1JBAsXGFRpHua1sT/rO7X2BC8YtpRauVB6PUr0lScohb0gDUfm
	GvmCQB+uTh99PyfoMwOG3NfxuvbXfVzUyLKildpTzlMJ8hd2sPfEd4vdB78B64lcksig
	LkA0FZdD9tHuWBNopBspombLIPQ4UUT0zS+4Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=p49z90xToEhqoGQ7iangBpArz6TyI9ZShJEC7GnB8KUVZmrrcO7d9znBPwdwEYYAms
	1nBwKLUtmFPh5A9KTmtBeEde9Zg+r7Bl7LN51zvrqbRt2kihD/S1r9RXOhqQHEB3XcJ1
	cWGKGsZo5Z9CdL9S2YpjW6zlz8/q8M37inoFc=
Received: by 10.204.174.196 with SMTP id u4mr899108bkz.44.1278091222602;
	Fri, 02 Jul 2010 10:20:22 -0700 (PDT)
Received: from debian.bg45.phnet (37-37.203-62.cust.bluewin.ch [62.203.37.37])
	by mx.google.com with ESMTPS id s17sm730511bkx.6.2010.07.02.10.20.21
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 02 Jul 2010 10:20:21 -0700 (PDT)
Message-ID: <4C2E1FCA.2000300@gmail.com>
Date: Fri, 02 Jul 2010 19:20:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTinNa5Z14lEDVGlQzrQErNNrfD1saC_KBELung2q@mail.gmail.com>
In-Reply-To: <AANLkTinNa5Z14lEDVGlQzrQErNNrfD1saC_KBELung2q@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigDCE2520555BD372FEA39E0A1"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: USB Driver uhci.c legacy mode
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
X-List-Received-Date: Fri, 02 Jul 2010 18:03:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDCE2520555BD372FEA39E0A1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07/02/2010 12:30 PM, jonatan perry wrote:
> Hi all,
> I am using grub2 uhci.c usb driver for testing new hardware, on some
> occuisions the UHCI signature test fails (can be found on the PCI
> iteration routine), the driver thest if the controller founded by PCI
> has a signature as uhci should have (0x0c0300), on some of my new
> hardwares the signature is as EHCI (usb 2.0) means 0x0c0302, if i
> change the signature that the driver searches the rest of the driver
> fails, probably because i need to activate a legacy bit in the
> configuration register in the EHCI Controller.
EHCI is never alone. It must always have a companion controller (UHCI or
OHCI). Also be sure to use either bzr trunk or usb branch.
> i have searched EHCI Specs for legacy mode and could not understand
> how to configure legacy mode... and i hope some of you guy could help m=
e.
>
> thanks!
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



--------------enigDCE2520555BD372FEA39E0A1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwuH8oACgkQNak7dOguQgnmCgD/cgOXqMyjMFxAy2rm276zNvaM
hh8sVIDRJgTvEVbvNQgBAKYc/sVL4kW1ZZr5TL7FcFiM6KrAMYHq804dYaAROA/V
=Q9Xz
-----END PGP SIGNATURE-----

--------------enigDCE2520555BD372FEA39E0A1--

