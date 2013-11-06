Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ve2jI-0005mT-KJ
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2013 08:01:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33349)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ve2j8-0005cq-Om
	for grub-devel@gnu.org; Wed, 06 Nov 2013 08:01:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ve2j0-0002jt-3C
	for grub-devel@gnu.org; Wed, 06 Nov 2013 08:00:54 -0500
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:43177)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ve2iz-0002j4-S0
	for grub-devel@gnu.org; Wed, 06 Nov 2013 08:00:46 -0500
Received: by mail-ea0-f178.google.com with SMTP id a10so1843275eae.9
	for <grub-devel@gnu.org>; Wed, 06 Nov 2013 05:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=BYIZ/772HWma5IHYkKiJP2I95pOhNLYjleHNFEGGbQw=;
	b=Imv5c//XO82+nWI+2P4BzktPHR9E0WMUXFXXd/P/+v9bbS7Wgbx0fp3OT61e+4dMn/
	r9wBIAMFofUY9eU8qN0+S+Xo9piRmkRjQ9zNMlMamDRexHtzGLRssos5405sGLaB7VGa
	Ekxv7I/GK9yYPRFml1EpD0ViT9kq4xv6C6m0Yx5cB1t8LM4xTxLSMkYzd//oiZcxvUjS
	ulmXX2bxX2+ZLy993Ic8pYW5BWAEI/2b9HL0f3nOugO6vUwlVac8rLlrUV5dnnJlZVt3
	Bcu1G4TM6CKob79zFipBoe9fvp+fcJbNy5PSbSCLprAMBYRdMiZcE2QTsM6YJjvkv0x3
	DKog==
X-Received: by 10.15.111.202 with SMTP id cj50mr3429716eeb.71.1383742843759;
	Wed, 06 Nov 2013 05:00:43 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id i1sm73469526eeg.0.2013.11.06.05.00.42
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 06 Nov 2013 05:00:42 -0800 (PST)
Message-ID: <527A3D68.30908@gmail.com>
Date: Wed, 06 Nov 2013 14:00:24 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: "xen-devel@lists.xen.org" <xen-devel@lists.xen.org>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: pvgrub2 for ARM
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2MBMJFEKCXMETBCGRAQNO"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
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
X-List-Received-Date: Wed, 06 Nov 2013 13:01:03 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2MBMJFEKCXMETBCGRAQNO
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I've ported grub2 to x86_64-xen and i386-xen (PAE only). How
big is the difference between ARM and i386 when seen as pv guest? I have
an ARM here but it's a raspberry pi, so no support for xen. Are there
machines for under $100 on which xen runs? What's with 64-bit ARM?
Alternatively, I'll probably go for Google HP chromebook 11.
Or may I have access to some server where I'd be able to run VMs with my
kernel (GRUB) and HDD?


------enig2MBMJFEKCXMETBCGRAQNO
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ6PXkACgkQmBXlbbo5nOvtrAD/V540CIhqCnWFvGnnb82eqvP5
xDS3PZCiiE2UsQX6c98A/io1KjSzAg/IyxQDpZBu16gVuQnaj2AbESxYeHiKghBx
=XU66
-----END PGP SIGNATURE-----

------enig2MBMJFEKCXMETBCGRAQNO--

