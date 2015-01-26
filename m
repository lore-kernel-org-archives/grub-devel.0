Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YFlDU-0000fT-Lx
	for mharc-grub-devel@gnu.org; Mon, 26 Jan 2015 10:04:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33366)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YFlDQ-0000XH-7L
	for grub-devel@gnu.org; Mon, 26 Jan 2015 10:04:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YFlDI-000084-AK
	for grub-devel@gnu.org; Mon, 26 Jan 2015 10:04:36 -0500
Received: from mail-wi0-x236.google.com ([2a00:1450:400c:c05::236]:37693)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YFlDI-00007f-3K
	for grub-devel@gnu.org; Mon, 26 Jan 2015 10:04:28 -0500
Received: by mail-wi0-f182.google.com with SMTP id n3so10341358wiv.3
	for <grub-devel@gnu.org>; Mon, 26 Jan 2015 07:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=gq6Cjh9LxtPxiDhCmrvvmw9qdAMNRqxOlOERGDcLGlc=;
	b=F7PStOU747woTFn2GHu7uxay1wln/+UgT6uSvJJSU/5VDoAMXnrIWQFEtpr9IiCBpq
	Fh0wLBSjqa3l5X5gReRMkeD9dgKFY18mg5FdqcyU3Gw2mQ+UryoPocNwWZaaxH6a9pMH
	GjEiov8ey5zxED8G3syALa+2gWhq2nlcoWJN/LSFL+dJddNxFpmIWfxgIO6zlqRfySr2
	DEH1pdOkGQ+OSD0WtJVoGCbvWZD64acUe07iwiTaNhSMzCMzf70K6054Hv9UEklZq4FF
	6AhMbgwzMeobtmOuVuUEXlA9yDKdx7YzqueMhnt9K4iNRznAmZETlXDps/QekOB1s2yJ
	Q/3w==
X-Received: by 10.181.13.206 with SMTP id fa14mr33801505wid.57.1422284666676; 
	Mon, 26 Jan 2015 07:04:26 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:c6e9:2fff:fe57:96ed?
	([2620:0:105f:fd00:c6e9:2fff:fe57:96ed])
	by mx.google.com with ESMTPSA id n6sm14689318wjy.8.2015.01.26.07.04.25
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 26 Jan 2015 07:04:25 -0800 (PST)
Message-ID: <54C65779.3070500@gmail.com>
Date: Mon, 26 Jan 2015 16:04:25 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: configure.ac: Always add -D_FILE_OFFSET_BITS=64.
References: <CAA91j0WwdvBfzPGvh3ioycGC9SqVShtinkd26xMN7mZ_WAdnFQ@mail.gmail.com>
In-Reply-To: <CAA91j0WwdvBfzPGvh3ioycGC9SqVShtinkd26xMN7mZ_WAdnFQ@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="n44MDe4wVAf5XkluVMCfRdQadbUjH8WRE"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::236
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
X-List-Received-Date: Mon, 26 Jan 2015 15:04:37 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--n44MDe4wVAf5XkluVMCfRdQadbUjH8WRE
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 26.01.2015 12:29, Andrei Borzenkov wrote:
>> +CPPFLAGS=3D"$CPPFLAGS -D_FILE_OFFSET_BITS=3D64"
>> +HOST_CPPFLAGS=3D"$HOST_CPPFLAGS -D_FILE_OFFSET_BITS=3D64"
>=20
>=20
> We already have them unconditionally in config.h. This is confusing;
> may be remove them from this file. OTOH we have AC_LARGEFILES that is
> expected to figure out proper options (although I believe for now
> there is just one system that needs it).
>=20
Do you mean AC_SYS_LARGEFILE ? Does it actually work? How exactly does
it make its way to HOST_CPPFLAGS?
>=20
> This all looks rather messy.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--n44MDe4wVAf5XkluVMCfRdQadbUjH8WRE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlTGV3kACgkQmBXlbbo5nOtdsQEApx1oJC3b3q3bpuU77HIBcmdc
DYBG2NU/tnrkIh21xPkA/0nc7d4XnKKXC3VxJ1zHThpB9UOBM3rmEQb64W7S3f7c
=Qtu5
-----END PGP SIGNATURE-----

--n44MDe4wVAf5XkluVMCfRdQadbUjH8WRE--

