Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VdcKU-0005v3-B9
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2013 03:49:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38543)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VdcKM-0005tS-TP
	for grub-devel@gnu.org; Tue, 05 Nov 2013 03:49:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VdcKH-0001aP-VO
	for grub-devel@gnu.org; Tue, 05 Nov 2013 03:49:34 -0500
Received: from mail-ea0-x22c.google.com ([2a00:1450:4013:c01::22c]:35213)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VdcKH-0001Yy-O0
	for grub-devel@gnu.org; Tue, 05 Nov 2013 03:49:29 -0500
Received: by mail-ea0-f172.google.com with SMTP id r16so3998279ead.17
	for <grub-devel@gnu.org>; Tue, 05 Nov 2013 00:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=CpZywyP3IifPNsfhIi35UMKCy4tQieCAr0wHWG9xXR0=;
	b=0a1yrw6eDmAtFWRvgeorBoJR+6ZNcZsfW4JvDWe6tNCBHR+lh/DwuGTnObzWPI76Wz
	5Xido55fXu7QNH4ayOcgXBpf4mSHRTCBARdcVJU5W1Tjr0rA4LoCBdD0kwUOxSVUUEKg
	ZIEqgowzAX9AG7dbXeT3e6mj01mGgjdpA/S80kqBO6MTmC9PDIxUsX9b9br5pSVAPTnb
	EmvPM1wIFUtJG+Bupr2vp3oaCMCkLeumRxwlFvNHPAPOfss3wXGWT0NiVulXrQ6bql9R
	PsMUZ0QNEouLoiwWMtRQVtQmGYMp6Wt8V/eASLhzghY/N1g0njQMidvWsP12Ob+oPaC+
	QubA==
X-Received: by 10.15.107.193 with SMTP id cb41mr2131231eeb.82.1383641368557;
	Tue, 05 Nov 2013 00:49:28 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id h8sm9857945eew.16.2013.11.05.00.49.27
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 05 Nov 2013 00:49:27 -0800 (PST)
Message-ID: <5278B116.1080106@gmail.com>
Date: Tue, 05 Nov 2013 09:49:26 +0100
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
	boundary="----enig2BDWBVJHVLWAJGTSBHJRP"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22c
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
X-List-Received-Date: Tue, 05 Nov 2013 08:49:40 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2BDWBVJHVLWAJGTSBHJRP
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
> The ./configure file should have detected xkfreebsd, but seems it did
> not. What is the command-line syntax I can run for "x$host_kernel" to
> make sure that correct platform is detected? $ ./configure only shows:
> "GRUB2 will be compiled with following components:
> Platform: i386-pc"
> Whereas, it might be useful if it also displayed result of O/S check.
> If the wrong OS is being detected by config, it might also explain why
> I ran into "float/double standalone headers" error previously.
>=20
Unrelated. float and double poisoning is OS-independent.
> Regards.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2BDWBVJHVLWAJGTSBHJRP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ4sRYACgkQmBXlbbo5nOvIrgD+OxntnYiKYKs1KDmzZueyKjVD
iq5S03E6fAHR9GEO424A/0DRCGnI6/vo2heZxtLFTLUiCYOBV+I1dNrZH8fkLJzF
=b008
-----END PGP SIGNATURE-----

------enig2BDWBVJHVLWAJGTSBHJRP--

