Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YEOM2-0005yk-Sg
	for mharc-grub-devel@gnu.org; Thu, 22 Jan 2015 15:27:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52488)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YEOM0-0005y9-5j
	for grub-devel@gnu.org; Thu, 22 Jan 2015 15:27:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YEOLz-0002qu-2I
	for grub-devel@gnu.org; Thu, 22 Jan 2015 15:27:48 -0500
Received: from mail-wg0-x22d.google.com ([2a00:1450:400c:c00::22d]:45258)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YEOLy-0002qm-QR
	for grub-devel@gnu.org; Thu, 22 Jan 2015 15:27:46 -0500
Received: by mail-wg0-f45.google.com with SMTP id x12so3897164wgg.4
	for <grub-devel@gnu.org>; Thu, 22 Jan 2015 12:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=OpaieafSnIWhZssc5SbmKJrskFG0O75WEKILKdOAEaI=;
	b=bp0lj3+Ge+MI8tnh/M1gp9G0SlQOOp4bH81aGP+zL6dHZBa9PMpSk2v5YAGRWOylfs
	OBT4l3Wlai3dyLs7mF9RGG1A4nkvtt2Cx+4mCRwe7T2nIsI5LebCDDSztqJ9aNSQ+2f0
	ckg6uRqv339yD0udnK/KMVy1bZ0IRy+lMLAZgsDJaLRz0+IEuylSCO2M8NaPuHveQJ4J
	DovcAvn50l6fTD5P7X3zn/3xYInEvJeTcbhXQmm39iJekmHsU5nw3Sk7fQkeykkFZdGu
	USWDeFxdQeU/bnDz99JUTRB2E+sqM49pbNbitNNfaqsogJAjJcIdCR6NIg1mMnQ7yKYU
	A9bQ==
X-Received: by 10.180.91.109 with SMTP id cd13mr8679770wib.46.1421958466218;
	Thu, 22 Jan 2015 12:27:46 -0800 (PST)
Received: from ?IPv6:2a02:1205:501d:9210:c6e9:2fff:fe57:96ed?
	([2a02:1205:501d:9210:c6e9:2fff:fe57:96ed])
	by mx.google.com with ESMTPSA id ev7sm5339569wjb.47.2015.01.22.12.27.45
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 22 Jan 2015 12:27:45 -0800 (PST)
Message-ID: <54C15D40.8000407@gmail.com>
Date: Thu, 22 Jan 2015 21:27:44 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: about an grub 2.00 installation error
References: <83BE7A8C0111FD48951B68B36BEFDFD40AA05780@SHSMSX104.ccr.corp.intel.com>	<7D4EC477-9262-447F-A25D-CE4DE355F0F3@colorremedies.com>
	<83BE7A8C0111FD48951B68B36BEFDFD40AA06F66@SHSMSX104.ccr.corp.intel.com>
In-Reply-To: <83BE7A8C0111FD48951B68B36BEFDFD40AA06F66@SHSMSX104.ccr.corp.intel.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="XaoKdSbfx6C8EawSpX1UE8WGEGjx8Vg7R"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22d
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
X-List-Received-Date: Thu, 22 Jan 2015 20:27:49 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--XaoKdSbfx6C8EawSpX1UE8WGEGjx8Vg7R
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 29.10.2014 01:11, Sun, Ning wrote:
> Same message printed on the screen when just run grub-install, suspect
> it is grub 2.0 bug or defect=E2=80=A6.
>=20
No, you just didn't install the right flavour of GRUB. You forgot to
install grub-efi-amd64
> =20
>=20
> Regards=EF=BC=8C
>=20
> Sun Ning
>=20
> =20
>=20
> *From:*grub-devel-bounces+ning.sun=3Dintel.com@gnu.org
> [mailto:grub-devel-bounces+ning.sun=3Dintel.com@gnu.org] *On Behalf Of
> *Chris Murphy
> *Sent:* Tuesday, October 28, 2014 11:20 AM
> *To:* The development of GNU GRUB
> *Subject:* Re: about an grub 2.00 installation error
> *Importance:* High
>=20
> =20
>=20
> =20
>=20
> On Oct 27, 2014, at 6:34 PM, "Sun, Ning" <ning.sun@intel.com
> <mailto:ning.sun@intel.com>> wrote:
>=20
>=20
>=20
>     Hi,
>=20
>     I encountered an error when installing grub 2.00 on my Linux
>     system(boot from EFI BIOS), the error showed =E2=80=9Csource_dir do=
esn't
>     exist. Please specify --target or =E2=80=93directory=E2=80=9D
>=20
>     The error occurred after I run this command:
>=20
>     *#grub-install =E2=80=93boot-directory=3D/boot /dev/sda*
>=20
> =20
>=20
> On EFI just run grub-install with no options, it finds /boot/efi/EFI an=
d
> if necessary creates /boot/efi/EFI/grub and puts grubx64.efi there, and=

> also writes an entry in NVRAM so it should get used by default instead
> of gummiboot.
>=20
> =20
>=20
> Chris Murphy
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--XaoKdSbfx6C8EawSpX1UE8WGEGjx8Vg7R
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlTBXUAACgkQmBXlbbo5nOuHzgEAkWG9o5DtSSuTl0IQ3mlKwtJg
XfauNqqKP6vIL2FhBMQBAIgEWNs+bzpLM8D2VTBHmu/7abJ82EMyXgR++93sXVtR
=MJFp
-----END PGP SIGNATURE-----

--XaoKdSbfx6C8EawSpX1UE8WGEGjx8Vg7R--

