Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PLCme-0001eK-3Q
	for mharc-grub-devel@gnu.org; Wed, 24 Nov 2010 05:41:04 -0500
Received: from [140.186.70.92] (port=59669 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PLCmS-0008Rs-8D
	for grub-devel@gnu.org; Wed, 24 Nov 2010 05:41:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PLCev-0000S4-1f
	for grub-devel@gnu.org; Wed, 24 Nov 2010 05:33:40 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:46474)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PLCeu-0000R4-Oe
	for grub-devel@gnu.org; Wed, 24 Nov 2010 05:33:04 -0500
Received: by fxm20 with SMTP id 20so8819071fxm.0
	for <grub-devel@gnu.org>; Wed, 24 Nov 2010 02:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=PH2IhFgU4LNyUk6iLEMPvnEmhktO1ZjT4l2djIGXBuQ=;
	b=E5g/5sgWjeC7A/N8+kIKgGD9/16qMwq6lQmJxRSXh4wPvBamFSz+Fyk51aG4R9wYyW
	hTHQbGdkDuABe4jyMgBe35yjV50FMUhqbyZOCeuxgAbNO7DGYhWIOmcRi2PDH5Cuwj8O
	VC3r8iSCes46MKIaYg6jvXqH+X9jkiPs+CPg4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=r9LpxwEKy1E5dLyajtp9DpY5VwnzbaCXF8tCgQ3lhIrJyBuGbaIhyWwYCvgkn1gb2H
	etjm9fp6USypuWuuYHwS64Mqf4SKocfStXsbtEg/sNbd06urAU3sQ2yiys5StuUp04Nm
	JcHEqTmYkMm4TLjxmQQsfh+8ttUcWbgeCWKow=
Received: by 10.223.87.3 with SMTP id u3mr6984508fal.131.1290594782196;
	Wed, 24 Nov 2010 02:33:02 -0800 (PST)
Received: from debian.bg45.phnet (gprs07.swisscom-mobile.ch [193.247.250.7])
	by mx.google.com with ESMTPS id l3sm127643fan.2.2010.11.24.02.32.58
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 24 Nov 2010 02:32:59 -0800 (PST)
Message-ID: <4CECE98C.2010404@gmail.com>
Date: Wed, 24 Nov 2010 11:31:40 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.15) Gecko/20101030 Icedove/3.0.10
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4CEBE3A8.8030104@dskd.dk>
In-Reply-To: <4CEBE3A8.8030104@dskd.dk>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig10DBC0CBFA23AC3F796F13E5"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 EFI and multiboot.mod for use with Xen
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
X-List-Received-Date: Wed, 24 Nov 2010 10:41:00 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig10DBC0CBFA23AC3F796F13E5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11/23/2010 04:54 PM, S=C3=B8ren Gr=C3=B8nning Iversen wrote:
>  Hi everyone,
>
> Has anybody had any success multibooting a bootia32.efi setup with Xen
> on a Mac Pro / Xserve?
>
> I have a MacPro1,1 (dual processor dual core Xeon 2.0 GHz) booting
> nicely with bootia32.efi, but would really like to be able to
> experiment with having Xen on the same server, since I need to have at
> least 2-3 Linux installations running on that particular type of
> hardware and would much prefer using virtualization for this ...
>
> I understand that there has been some issues concerning the multiboot
> module not being built when specifying ./configure --with-platform=3Def=
i
> .... -Is this history now?
>
> It seems that Debian includes the multiboot.mod with the
> grub-efi-i386.deb, but exactly what modules does it depend on? -I have
> tried creating a GRUB2 image file with the multiboot.mod module
> included, but it never booted ...
>
Dependencies are tracked automatically. I recommend using grub-install
now rather than following obsolete manual instructions
Also EFI doesn't have an easily accessible VGA text, which is used by
default by xen. So you need to use serial console or boot blindly. You
may want to contact Xen about using graphical console. Also if xen makes
any BIOS calls it will crash. If xen uses ACPI or DMI you need to issue
"fakebios" command as workaround and contact XEN about using ACPI and
SMBIOS pointers from MBI.

> Best regards,
>
> S=C3=B8ren Gr=C3=B8nning Iversen
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig10DBC0CBFA23AC3F796F13E5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkzs6ZQACgkQNak7dOguQgkJjQEAjNiu38F5l1XXEP6vk1myjIw3
xNMDC9+VbhmrVO7LfIwBAJM0bEZfAULKda0CFsagbEwIOLgfmlepW94sDoHPPZ1e
=PPnK
-----END PGP SIGNATURE-----

--------------enig10DBC0CBFA23AC3F796F13E5--

