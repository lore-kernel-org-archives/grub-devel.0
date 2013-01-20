Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tx2nn-0000A3-1v
	for mharc-grub-devel@gnu.org; Sun, 20 Jan 2013 16:51:43 -0500
Received: from eggs.gnu.org ([208.118.235.92]:55948)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tx2nj-00008E-JA
	for grub-devel@gnu.org; Sun, 20 Jan 2013 16:51:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tx2ni-0001Sf-DY
	for grub-devel@gnu.org; Sun, 20 Jan 2013 16:51:39 -0500
Received: from mail-ea0-f181.google.com ([209.85.215.181]:47678)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tx2ni-0001SZ-71
	for grub-devel@gnu.org; Sun, 20 Jan 2013 16:51:38 -0500
Received: by mail-ea0-f181.google.com with SMTP id i13so1297840eaa.40
	for <grub-devel@gnu.org>; Sun, 20 Jan 2013 13:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=VaeK8v6bsExbRZmIw/PR7JOYd6RfDjFnzgMKHvI2Lqo=;
	b=fxbqR3gctelaltAORrYZq6hmLahxfQnX+XKzVVPUfeeProO708FUU8RNhkNETcTi3t
	JxBdVDMm8PHqlqw9ML8ZfR0O9jd8wB9LlxLu1IL0RBns+2DKjjgQUE3M62iSqhceG97U
	VbFFaZqEbAVyAjb/H4ADCPVpDEUuw0oGmzLaKcFz6hJDhD9IJg3WsHE3VTbMp3fqpL9s
	fF4KiI1YoOKA6RdVm0LImuxjyv3tzGtr14SSwG86x/EFV6f0KvX4wSGUuyZ4fonz4Gko
	XXTawvt4ylhwM+Drae2l/6aqDzpxkQqmnFwGIIYJRLBLzAv7AfNnLQBLmGj7lSVidXNm
	4wJQ==
X-Received: by 10.14.174.132 with SMTP id x4mr52436128eel.39.1358718697294;
	Sun, 20 Jan 2013 13:51:37 -0800 (PST)
Received: from debian.x201.phnet (90-165.78-83.cust.bluewin.ch. [83.78.165.90])
	by mx.google.com with ESMTPS id f49sm19388647eep.12.2013.01.20.13.51.36
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 20 Jan 2013 13:51:36 -0800 (PST)
Message-ID: <50FC66E6.1060807@gmail.com>
Date: Sun, 20 Jan 2013 22:51:34 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Possible EFI memory corruption?
References: <50916D10.9030000@ubuntu.com>
In-Reply-To: <50916D10.9030000@ubuntu.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig57CA1770BF530C3ACB373FA6"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.215.181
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
X-List-Received-Date: Sun, 20 Jan 2013 21:51:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig57CA1770BF530C3ACB373FA6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 31.10.2012 19:25, Phillip Susi wrote:

> I've been trying to help troubleshoot a problem a user has where grub
> appears to hang before booting the kernel when he does not have a USB
> device plugged in at boot time.  I had him enable debug messages and
> the last one is a malloc in script.c after an append once he executes
> the boot command, so it doesn't appear to be making it to the linux
> boot function and jumping to the kernel.
>=20

On EFI debug messages are cut short because of video reconfig/EFI fini.
What is the device in question? Does it when when it's in? Does he have
any USB modules loaded? Normally there shouldn't be any and GRUB
shouldn't be aware of USB at all.

> I'm not sure where to proceed from here, so perhaps someone else could
> be of help?  The original bug report is here:
>=20
> https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1069772
>=20

>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig57CA1770BF530C3ACB373FA6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlD8ZuYACgkQNak7dOguQgmBrQEAuk9/os0WqE+6M/PfsWtO6B0e
zBDF41QlxxB2r3HHoVABAIuMSV1jg5LmiwwkaRlELG81yJ6bHHVg962QEuOHjB6O
=S+9V
-----END PGP SIGNATURE-----

--------------enig57CA1770BF530C3ACB373FA6--

