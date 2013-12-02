Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnZk5-0001Lz-NT
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 15:05:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56081)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnZjq-00016B-0S
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:05:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnZje-0000tG-HF
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:05:01 -0500
Received: from mail-ea0-x236.google.com ([2a00:1450:4013:c01::236]:56484)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnZje-0000tA-9F
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:04:50 -0500
Received: by mail-ea0-f182.google.com with SMTP id o10so12690702eaj.41
	for <grub-devel@gnu.org>; Mon, 02 Dec 2013 12:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Wr7rxEcwWIpNnR/PUWX9PiMBX9Z/lbUu3Vh3v7EKEo4=;
	b=EMoAnVf5AR8JnTBt0QM2tOLa1Uq+fx06MZmqxGpQwadiVQnT5Jan/p5U+bBRBhZnK1
	BwuaxQjs8TOHzkpRj/1xhnlMJOihnvCGgr2Okq4RjGUuyW1O8WDi1OKa2i7hEjZ97Nwu
	Ffk7B7J43eap8ZZPAP/npvqwml62Nx3JDTNT47hphqtOADoavjllLR/d47OUQJLymDmm
	sHEbdnf84slhwk8Z3YO6b6lnkNr9k54Ly2yd3TxxAWN+ZK4IWXA0HFxJG3Yojp0UMmgh
	86CuNUGP3qbyHyQKdK81SVS7rVC13quQ9UBBqa8Taww/ZOp8q19S9mT/n8HVeZfkLR9k
	w2oQ==
X-Received: by 10.15.82.8 with SMTP id z8mr45086605eey.25.1386014689437;
	Mon, 02 Dec 2013 12:04:49 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id h48sm74297883eev.3.2013.12.02.12.04.48
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 02 Dec 2013 12:04:48 -0800 (PST)
Message-ID: <529CE7DF.6000906@gmail.com>
Date: Mon, 02 Dec 2013 21:04:47 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH, RFC, RFT] ARM relocation fixes
References: <529AD1E8.8010305@gmail.com>
	<20131202105330.GA24997@rocoto.smurfnet.nu>
	<529C6820.9090902@gmail.com>
	<20131202112846.GC24997@rocoto.smurfnet.nu>
	<529C7305.5070002@gmail.com>
	<20131202133051.GE24997@rocoto.smurfnet.nu>
	<529CC74C.2060903@gmail.com>
	<20131202194020.GN24997@rocoto.smurfnet.nu>
In-Reply-To: <20131202194020.GN24997@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2NNQOUMJEKTRJUHMHDPCJ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::236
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
X-List-Received-Date: Mon, 02 Dec 2013 20:05:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2NNQOUMJEKTRJUHMHDPCJ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 02.12.2013 20:40, Leif Lindholm wrote:
> On Mon, Dec 02, 2013 at 06:45:48PM +0100, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>>> My default ARMv7 UEFI build fails to grub-install with
>>> /work/local/grub/uefi/sbin/grub-install: error: bl/b.w targettting AR=
M.
>>
>> This is a problem because of asm functions which are always ARM and gc=
c
>> uses bl to jump to them from thumb that an't be satisified. I wonder i=
f
>> it's better to add veneers to mkimage or to add explicit thumb interwo=
rk
>> to all asm functions like I did in my other patch.
>=20
> Ah. When linking with a standalone linker, it rewrites BL to BLX where
> this is required for state change
Doesn't this require Thumb2 ?



------enig2NNQOUMJEKTRJUHMHDPCJ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKc598ACgkQmBXlbbo5nOtSmQEAi8qix0nbx5ZD75yFvGYZG7kD
yH9FVH0IRluMUz9Kch0A/0V7docLARLhh+TvUq/+6K5Bo6c3h30EwX0DDdq7qWZt
=2X5w
-----END PGP SIGNATURE-----

------enig2NNQOUMJEKTRJUHMHDPCJ--

