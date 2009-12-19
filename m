Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NM3ej-0006GF-Mc
	for mharc-grub-devel@gnu.org; Sat, 19 Dec 2009 13:03:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NM3eh-0006FP-8M
	for grub-devel@gnu.org; Sat, 19 Dec 2009 13:03:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NM3ec-0006Ev-EQ
	for grub-devel@gnu.org; Sat, 19 Dec 2009 13:03:50 -0500
Received: from [199.232.76.173] (port=60479 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NM3ec-0006Es-9L
	for grub-devel@gnu.org; Sat, 19 Dec 2009 13:03:46 -0500
Received: from fg-out-1718.google.com ([72.14.220.154]:7929)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NM3eb-00011X-PO
	for grub-devel@gnu.org; Sat, 19 Dec 2009 13:03:45 -0500
Received: by fg-out-1718.google.com with SMTP id 19so2818025fgg.12
	for <grub-devel@gnu.org>; Sat, 19 Dec 2009 10:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=FIc1ZnJ8eCKgyfkkU66kYW7fB+R4buozS41jJZSdP54=;
	b=opEiB3dF1FMEhuV2zfbfgO+5BptSF0ffFP5bi2k3daqYWw5RTdMl99VZeQKxFhW0Ev
	u4G40CbKEa7W2AI8Sroz1IuipNfAdYMbxX9r6/u8Oo5LAGNuxufqcJRg8mbzXqEcG32y
	sxO6lMozvOqtIvvzTryVzAiDm9t0vTzhLZGew=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=BhgetYPKS/finU7vWUW3vF3/XYb8tiAIckblB/Yuho6x4GAouedicwOmaCN4tM8Q6T
	VmmQwLRRzpjJpQxDmI+Pfu0Z6RiHLOhtAy5WyHMHFsgmaNz7PYFP76+LCLVfk01y6nJ+
	EiuOcgwTVdvuHs12dj38z8or+TZ7lITrDnMb0=
Received: by 10.86.249.22 with SMTP id w22mr6998149fgh.1.1261245824274;
	Sat, 19 Dec 2009 10:03:44 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.88.144])
	by mx.google.com with ESMTPS id e3sm18289828fga.16.2009.12.19.10.03.40
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 19 Dec 2009 10:03:40 -0800 (PST)
Message-ID: <4B2D1573.2000806@gmail.com>
Date: Sat, 19 Dec 2009 19:03:31 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980907102258p3658bf92wc7bb4959f9f23c50@mail.gmail.com>
In-Reply-To: <ca0f59980907102258p3658bf92wc7bb4959f9f23c50@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5083EC78074096942F7D1B42"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] osdetect.lua improvement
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
X-List-Received-Date: Sat, 19 Dec 2009 18:03:51 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5083EC78074096942F7D1B42
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bean wrote:
> Hi,
>
> This patch would check for drive number and use drivemap to map disks,
> this is required to boot DOS/Windows from secondary drive.=20
Committed with exception for Vista (it neither needs nor supports
drivemap). Thanks
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig5083EC78074096942F7D1B42
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkstFXoACgkQNak7dOguQgnTYgD+JtlrwNq05yt1lwMv2ZX/3dZ6
eBVb+D8XmNhFn3MbwpkA/iTEuXOoZ1R0Z80xloCbPjl//zV6XSK0+YMVp5bO1NQy
=PESd
-----END PGP SIGNATURE-----

--------------enig5083EC78074096942F7D1B42--


