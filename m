Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vempx-0002GV-I8
	for mharc-grub-devel@gnu.org; Fri, 08 Nov 2013 09:15:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46954)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vempr-0002GD-KV
	for grub-devel@gnu.org; Fri, 08 Nov 2013 09:15:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vempm-0003O2-M2
	for grub-devel@gnu.org; Fri, 08 Nov 2013 09:14:55 -0500
Received: from mail-ea0-x230.google.com ([2a00:1450:4013:c01::230]:59608)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vempm-0003Nu-EJ
	for grub-devel@gnu.org; Fri, 08 Nov 2013 09:14:50 -0500
Received: by mail-ea0-f176.google.com with SMTP id m14so919618eaj.7
	for <grub-devel@gnu.org>; Fri, 08 Nov 2013 06:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=JqSyCC69w6qDEXrbtGpK5gKwGjcugw/76ogV2flFpfE=;
	b=WB8dzIto2YWGjKBW9HlWNcZErY7EwVrNBhrugutQT5UnaGget6RmMnkzPfiSSntxBB
	XQN+a8oUtgT2Nbjd214+yFhoU5abl+rU/t/Q2Ey4TfHlFjq/75TyoR9tcCHRDSA+qDOG
	Cnk8QmVR23b5yeheUteat8VL1tWRiJgSJerV100Sxp3is2kJaPo3mrYNrPtp6bZUaquS
	jUj9vpQPRaoBCgus8EhaoDjt/9qOcyOGIPyjXjoriZreW9QCyfe+Og7ibpCZZyrxofQp
	KxVzxUsYGRZqsXWMYuYzYUa46j3FVURyI1Fn9UWmvu41G8+OKVfep1PBE8QethbfcLE0
	NW8g==
X-Received: by 10.14.149.13 with SMTP id w13mr47263eej.134.1383920089598;
	Fri, 08 Nov 2013 06:14:49 -0800 (PST)
Received: from [10.2.38.252] (public-docking-pat-hg-mapped-0033.ethz.ch.
	[195.176.110.98])
	by mx.google.com with ESMTPSA id h8sm23271107eew.16.2013.11.08.06.14.48
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 08 Nov 2013 06:14:48 -0800 (PST)
Message-ID: <527CF158.1040709@gmail.com>
Date: Fri, 08 Nov 2013 15:12:40 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTskv1k5OUY3kAP4afLk6srz6p4EayPhbb_n_JrxaTUrv_Sg@mail.gmail.com>
	<CAPSTskvVoS9h+iD=riJfmOWsZdKw9Y0cx-4UO4ubKKy=X0a4mg@mail.gmail.com>
In-Reply-To: <CAPSTskvVoS9h+iD=riJfmOWsZdKw9Y0cx-4UO4ubKKy=X0a4mg@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2JNLNXJSSSUECPRTKKLCL"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::230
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
X-List-Received-Date: Fri, 08 Nov 2013 14:15:00 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2JNLNXJSSSUECPRTKKLCL
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.11.2013 08:35, Beeblebrox wrote:
> Another slight problem. Updated the GIT repo to latest,
> $ gmake clean &&  /autogen.sh --disable-werror && ./configure --disable=
-werror
> $ gmake  =3D>
> /usr/bin/ld: unrecognised emulation mode: elf_i386
> Supported emulations: elf_x86_64_fbsd elf_i386_fbsd
> gmake[3]: *** [disk.module] Error 1
> gmake[3]: Leaving directory `/asp/git/grub/grub-core'
>=20
Should be fixed now, please retest.
> The ./configure file should have detected xkfreebsd, but seems it did
> not. What is the command-line syntax I can run for "x$host_kernel" to
> make sure that correct platform is detected? $ ./configure only shows:
> "GRUB2 will be compiled with following components:
> Platform: i386-pc"
> Whereas, it might be useful if it also displayed result of O/S check.
> If the wrong OS is being detected by config, it might also explain why
> I ran into "float/double standalone headers" error previously.
>=20
> Regards.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2JNLNXJSSSUECPRTKKLCL
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ88VgACgkQmBXlbbo5nOvLzAD9G9QCoCx2qAACpZ9fnac2yo7W
8b9PH+PzjKFGG+LnONgBAJesNJ8HigjamhivJJlman86D2egmWZAIhffK7vwQ52K
=o2EU
-----END PGP SIGNATURE-----

------enig2JNLNXJSSSUECPRTKKLCL--

