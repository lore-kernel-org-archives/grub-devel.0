Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfUDN-0002Tc-79
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 07:34:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45969)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfUDG-0002Qb-7D
	for grub-devel@gnu.org; Sun, 10 Nov 2013 07:34:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfUDA-00089I-RE
	for grub-devel@gnu.org; Sun, 10 Nov 2013 07:33:58 -0500
Received: from mail-ee0-x229.google.com ([2a00:1450:4013:c00::229]:61681)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfUDA-00089E-J9
	for grub-devel@gnu.org; Sun, 10 Nov 2013 07:33:52 -0500
Received: by mail-ee0-f41.google.com with SMTP id e53so1903195eek.14
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 04:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=2oCM7zVdpKdAV9VmFN+16LDT9Oo08HMbJYjJaU8DzL0=;
	b=qLCN5qt6TFlJJFtm+aF1EbP0hW4LRAW36bVNpeQ9U6G6I8l6/YteqQUZwuFE/UWX+0
	b17AVqQlWHw5Fmfm0oB/y/bX48du7l17B+bXsQlgQ8jJL05eGtI5x+xfEV9r8sVB5fZG
	rq13KxcM0oreY8Fh/CMs79XoF+CzD6QlWJTklkJ/hc/jlgG+68UNLtHVWGvyOSiXXlM7
	p/qvjKDRhuJXrjbv67QJ1z5povt4YLth3jW18gbUmCq0Cvln15BjDdE4nSZ9gAYpwu66
	74nXXYA+apvRA3oiND4a/xHLP9kaBotez4QeyNLDpf3yhfmmc/craG4bgyQxBqZi+JWH
	0ZaQ==
X-Received: by 10.14.103.69 with SMTP id e45mr2039062eeg.51.1384086831723;
	Sun, 10 Nov 2013 04:33:51 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id x4sm48773446eef.1.2013.11.10.04.33.50
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 10 Nov 2013 04:33:50 -0800 (PST)
Message-ID: <527F7D2C.4000002@gmail.com>
Date: Sun, 10 Nov 2013 13:33:48 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub_machine_fini definition inconsistencies
References: <20131110005608.000a28da@crass-Ideapad-Z570>
In-Reply-To: <20131110005608.000a28da@crass-Ideapad-Z570>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2VAMWPFWPBJVJEHUPEUKJ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::229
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
X-List-Received-Date: Sun, 10 Nov 2013 12:34:03 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2VAMWPFWPBJVJEHUPEUKJ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.11.2013 07:56, Glenn Washburn wrote:
> I'm now getting compilation errors for platform efi.
>=20
> /home/crass/development/bootloader/grub2-src/grub.git/grub-core/lib/efi=
/halt.c:
> In function
> =E2=80=98grub_halt=E2=80=99: /home/crass/development/bootloader/grub2-s=
rc/grub.git/grub-core/lib/efi/halt.c:30:3:
> error: too few arguments to function =E2=80=98grub_machine_fini=E2=80=99=
 In file
> included
> from /home/crass/development/bootloader/grub2-src/grub.git/grub-core/li=
b/efi/halt.c:24:0: /home/crass/development/bootloader/grub2-src/grub.git/=
include/grub/kernel.h:117:6:
> note: declared here
>=20
> grub_machine_fini is defined to take one int argument in
> include/grub/kernel.h, however grub-core/lib/efi/halt.c is calling
> grub_machine_fini with no arguments.  Grep has shown several such
> invocations.
>=20
Fixed, thanks
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2VAMWPFWPBJVJEHUPEUKJ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ/fS0ACgkQmBXlbbo5nOsjfwD9HSqS8Jr7qh3EVImPR0C1ZODW
ol4RhqS+TPEi+7N20VAA/3wnyQrK4zCVPpfrxdIKHPCJBPcELbXTazIdi6WXVKvh
=VCFu
-----END PGP SIGNATURE-----

------enig2VAMWPFWPBJVJEHUPEUKJ--

