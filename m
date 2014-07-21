Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X9Lz5-0002Kp-8Y
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2014 18:23:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40614)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9Lz2-0002KO-Jo
	for grub-devel@gnu.org; Mon, 21 Jul 2014 18:23:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9Lyz-0001VJ-9l
	for grub-devel@gnu.org; Mon, 21 Jul 2014 18:23:00 -0400
Received: from mail-wg0-x22a.google.com ([2a00:1450:400c:c00::22a]:33883)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X9Lyz-0001VD-2L
	for grub-devel@gnu.org; Mon, 21 Jul 2014 18:22:57 -0400
Received: by mail-wg0-f42.google.com with SMTP id l18so6972513wgh.13
	for <grub-devel@gnu.org>; Mon, 21 Jul 2014 15:22:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=EG/jUhKiaXHryeZ0iEd6lcg14/NgVnoRAnvupLwwAoM=;
	b=WsNMIHMzP/1oArTsdg9Q6PDcGZlLICNm6FDdCK54NH4MaKuF6HCE4iCVwZvlIWhfjP
	Advg0kVEdA+zKkm15jNVGfYjMpz+XoDqiHDexZhhlcHjZvzWVq2KEurk2LdFZ2+FTv9V
	NZf2oKKGvLIvv9l1Tr+gnfDMkrdhhJioJctNPQTQCbXFE0jVNfpqYGX23kw2Diuu4fBx
	/r9Gwiz3Co8KCjXFfgsFHRMkTnkY+n5+cosjbUtV1oOqbu8Cy9V0AC9gN2Jz8TwwLjMd
	qvoR+AG4325JcaRB7okm27PALFOdoKfc6XtH0xnpm4KRjopvhFsselGahFfSxrmkCFdK
	4BQw==
X-Received: by 10.180.182.67 with SMTP id ec3mr8624607wic.21.1405981375975;
	Mon, 21 Jul 2014 15:22:55 -0700 (PDT)
Received: from ?IPv6:2a02:1205:34e1:3c90:21d:9fff:fe65:281c?
	([2a02:1205:34e1:3c90:21d:9fff:fe65:281c])
	by mx.google.com with ESMTPSA id
	ft17sm40745247wjc.14.2014.07.21.15.22.54 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 21 Jul 2014 15:22:55 -0700 (PDT)
Message-ID: <53CD92BD.1040309@gmail.com>
Date: Tue, 22 Jul 2014 00:22:53 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Chainloadig from grub2 to isolinux
References: <20140702124650.683dd1a1@rsbsd.rsb>	<20140702163755.50be186b@rsbsd.rsb>	<20140702175254.5bc1b2ab@rsbsd.rsb>
	<53CD678D.6090704@gmail.com>	<CAKcyEGq9fJDEU5B=JBRJghQ5yF_YH-j9GPdhjLyjT0DETi9L5w@mail.gmail.com>
	<20140722005525.0872c093@rsbsd.rsb>
In-Reply-To: <20140722005525.0872c093@rsbsd.rsb>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="9Us8nevVMenAi6oiSP9BUnNxrPBab0oBI"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22a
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
X-List-Received-Date: Mon, 21 Jul 2014 22:23:01 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--9Us8nevVMenAi6oiSP9BUnNxrPBab0oBI
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 21.07.2014 23:55, Raif S. Berent wrote:
>> Debian has no provisions for booting iso images from a server.=20
> The regular live iso also fails to boot from HDD with loopback. As
> posted somewhere along the thread, it seems that debian's loopback
> kernel module must be extracted and placed on the HDD. Then one must
> interrupt the install, drop to a shell, load debian's loopback module,
> mount the debian iso with loopback and exit the shell. Only then will
> the iso-loopback install work.
>=20
> I'm not claiming to be correct - it's just what I read and the iso
> file's behavior seems to support the theory.
>=20
Most of the thread arises from misunderstanding of bootloader and initrd
role. It created loads of wrong statements.
There is no sane way to use isolinux cfg from iso simply because it's
not designed to handle iso scenario, only real CD one. If you use
loopback.cfg as intended it will all work.
>> The netboot images work just fine. (including live images)
> Yes, but this is a "minimal image" as I understand and additional
> binaries (for example if you want an lxde desktop) will be downloaded.
> That's fine for a single install, but requires re-download of same
> packages should one aim to install on several systems.
>=20
> If there is one, I have not come across a desktop (gnome/kde/lxde) live=

> image+netboot iso file in the repository.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--9Us8nevVMenAi6oiSP9BUnNxrPBab0oBI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlPNkr0ACgkQmBXlbbo5nOucRQD/fSjo5SgKpGzl2fpsgH32n0aZ
/dYVKISDw+biu2zT+/kA/jssrCVz7Kg5lIwub1q8HH8IInou7UZUP5AFHijqtoYq
=Hgs+
-----END PGP SIGNATURE-----

--9Us8nevVMenAi6oiSP9BUnNxrPBab0oBI--

