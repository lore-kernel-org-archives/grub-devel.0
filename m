Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vk1j8-0001n3-Ih
	for mharc-grub-devel@gnu.org; Fri, 22 Nov 2013 20:09:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51504)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vk1j1-0001hM-Hg
	for grub-devel@gnu.org; Fri, 22 Nov 2013 20:09:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vk1iv-0005Jm-SX
	for grub-devel@gnu.org; Fri, 22 Nov 2013 20:09:31 -0500
Received: from mail-ea0-x22e.google.com ([2a00:1450:4013:c01::22e]:34518)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vk1iv-0005Ji-Lo
	for grub-devel@gnu.org; Fri, 22 Nov 2013 20:09:25 -0500
Received: by mail-ea0-f174.google.com with SMTP id b10so793359eae.19
	for <grub-devel@gnu.org>; Fri, 22 Nov 2013 17:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=NparAjvt+Gl42Z+6L5DQ+rA8F/7hHkxj4jjtHy7hZH0=;
	b=HFbTcj0k39gzjKdUTF9c/uWlnQ+L9o2Ss8RQgS/hHP70FcQ1QJ3W9ZKWqBtUXW5M6g
	pF7XaFhU6Zz7uqZSu9kAGt8/lm6gve5msDR5/ZElC61EYMfsMZ4lhaM2ymuNgIkLTkx/
	Jrr73Nx3/K38OruUjwJ3Yawv35hSONpZdOQN0XjeZxfAvvbVPn9/WdaGmB33487NvrLK
	6i0omw3Kf+fpKtq8DenuYa54E46ZvFc9gS8u4SIykrzEvT1AB2H8judNX8rR5VGNo4z8
	SuIN4C7PWt+TtD4vanVQrP6VGrIVf1j9lFv5I8+7/k1P3OXsgQKzQcXVCt8AS6IQA5JT
	IqTA==
X-Received: by 10.14.212.72 with SMTP id x48mr19967780eeo.0.1385168964891;
	Fri, 22 Nov 2013 17:09:24 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 1sm81164009eeg.4.2013.11.22.17.09.23
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 22 Nov 2013 17:09:24 -0800 (PST)
Message-ID: <52900043.8050306@gmail.com>
Date: Sat, 23 Nov 2013 02:09:23 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTsksnEsjLfhjzT1+mXhFmwc4DpiAEQq4eg6Aiyxevfdua_A@mail.gmail.com>
	<CAPSTskuZ2nHt6iKHfgFfWeBxpRyuqPmyXHd3AYCr1muaua+H7w@mail.gmail.com>
	<CAPSTskthox0_u0FUsMFZiazwf9MhBBFkgXmK031uOgf+hD6HVA@mail.gmail.com>
	<CAPSTsksdrJGFik68s-GrHPdPyCqo5xPPkn9HMOQPVa67S+-dMw@mail.gmail.com>
In-Reply-To: <CAPSTsksdrJGFik68s-GrHPdPyCqo5xPPkn9HMOQPVa67S+-dMw@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2VBDVVGIWPBKPLETXTDTV"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22e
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
X-List-Received-Date: Sat, 23 Nov 2013 01:09:36 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2VBDVVGIWPBKPLETXTDTV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> 40   pid =3D grub_util_exec_pipe ((const char * []){ "ofpathname", dev,=

> NULL }, &fd);
> 41   if (!pid)
> 42
Why did you remove the whole chunk of code here?
Please use ptach command to apply patches, not some manual way.
> 43   FILE *fp =3D fdopen (fd, "r");
> 44   get_ofpathname (const char *dev)
> 45   if (!fp)
> 46     goto fail;
> 47
> 48   while (!feof (fp))
> 49     {
> 50       size_t r;
> 51    if (alloced =3D=3D offset)
> 52       {
> 53         alloced *=3D 2;
> 54         ret =3D xrealloc (ret, alloced);
> 55       }
> 56      r =3D fread (ret + offset, 1, alloced - offset, fp);
> 57      offset +=3D r;
> 58    }
> 59
> 60   fclose (fp);
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2VBDVVGIWPBKPLETXTDTV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKQAEMACgkQmBXlbbo5nOs9bAD/dzvQHJvuVuizFk8HEycXDxz7
pZgpLltWaNnzW2ut+FEA/2rAPoJ6IldNnXBiOZ6Eox2IuiQRZHdYvtIth1p2VTdE
=qxod
-----END PGP SIGNATURE-----

------enig2VBDVVGIWPBKPLETXTDTV--

