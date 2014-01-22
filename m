Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5zU0-0006Ua-3O
	for mharc-grub-devel@gnu.org; Wed, 22 Jan 2014 10:12:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57366)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5zTq-0006Ke-VP
	for grub-devel@gnu.org; Wed, 22 Jan 2014 10:12:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5zTh-0007GS-Ha
	for grub-devel@gnu.org; Wed, 22 Jan 2014 10:12:38 -0500
Received: from mail-ee0-x22a.google.com ([2a00:1450:4013:c00::22a]:35472)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5zTh-0007G8-AS
	for grub-devel@gnu.org; Wed, 22 Jan 2014 10:12:29 -0500
Received: by mail-ee0-f42.google.com with SMTP id e49so4998158eek.1
	for <grub-devel@gnu.org>; Wed, 22 Jan 2014 07:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=HdvMLCTYVZvWZl6W3Mho/1VWFih+C7rNA1o3TsjZH3I=;
	b=eD2bZWvdV8CK/+k+aD+IMdGrp+ZoG+trSG9CkR7Lcs9Sq+l+KRFLOjxOReXBgePlib
	FBycuxmYlj/2Z6+UQ45q33waUKbkebm36ErQwpAFdeU6AMlbEGRKtAK+rA8qUV+Sk8MN
	meERwy4yFLVFVnXq35PoN1+i6b+ISJKd6ytgt/HTrUezCaenGoXl9CyMpAGnf48N/mNs
	JM8rBQ4yROhUZShX4ZCOle4Wb1Owpz3Gk9WsciEpRH7o2NVgWwjt5Dwzvegx8e2J5nsa
	DuYOjObWfagtlhyS2KeKAHrCcQSKwRSf1cutejaCVEnDPNl+fm7keHdejs4YLpc6Q+wm
	s+dw==
X-Received: by 10.14.241.142 with SMTP id g14mr2064787eer.40.1390403548605;
	Wed, 22 Jan 2014 07:12:28 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id m47sm28144965eey.7.2014.01.22.07.12.27
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 22 Jan 2014 07:12:27 -0800 (PST)
Message-ID: <52DFDFDA.7030703@gmail.com>
Date: Wed, 22 Jan 2014 16:12:26 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-shell: Pass -no-pad to xorriso when building floppy images
References: <20140116124937.GP5883@riva.ucam.org>	<701645057540198427@scdbackup.webframe.org>
	<20140116145347.GA28616@riva.ucam.org>
In-Reply-To: <20140116145347.GA28616@riva.ucam.org>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="94Rm1uB3DvSrlrlucd4CFVNEq2BaDtEPc"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22a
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
X-List-Received-Date: Wed, 22 Jan 2014 15:12:47 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--94Rm1uB3DvSrlrlucd4CFVNEq2BaDtEPc
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 16.01.2014 15:53, Colin Watson wrote:
> On Thu, Jan 16, 2014 at 03:05:44PM +0100, Thomas Schmitt wrote:
>> Hi,
>>
>>> +    mkrescue_args=3D"${mkrescue_args} -- -no-pad"
>>
>> This "--" is most probably not what you want.
> [...]
>>   mkrescue_args=3D"${mkrescue_args} -no-pad"
>=20
> This doesn't work for me:
>=20
>   + pkgdatadir=3D. ./grub-mkrescue --output=3D/tmp/tmp.NiHozwqHYv --ove=
rride-directory=3D./grub-core --rom-directory=3D/tmp/tmp.Z4Kx63yul8 --the=
mes-directory=3D../../themes --compress=3Dxz --fonts=3D --locales=3D --th=
emes=3D -no-pad /boot/grub/grub.cfg=3D/tmp/tmp.pEYe6QbufK /boot/grub/test=
case.cfg=3D/tmp/tmp.8OxC8koxHb
>   ./grub-mkrescue: invalid option -- 'n'
>   Try 'grub-mkrescue --help' or 'grub-mkrescue --usage' for more inform=
ation.
>=20
Hm, that's annoying that xorrisofs has single-dash long parameters.
Perhaps we shouldn't use argp for parsing arguments in mkrescue but own,
simpler code.
> Thanks,
>=20



--94Rm1uB3DvSrlrlucd4CFVNEq2BaDtEPc
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLf39oACgkQmBXlbbo5nOv+TgD8D6CQR4cPCv7ceeGzXw4tTGFf
+z1HLZbJ/lbT7HC8OY4BAJwVi5Wutsp7WecTjLh0c2/iVsGm5+UB3F6d80uzPvf8
=UQkG
-----END PGP SIGNATURE-----

--94Rm1uB3DvSrlrlucd4CFVNEq2BaDtEPc--

