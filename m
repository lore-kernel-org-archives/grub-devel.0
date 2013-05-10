Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UaolV-0006aF-G5
	for mharc-grub-devel@gnu.org; Fri, 10 May 2013 10:57:45 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33164)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UaolS-0006Zr-VG
	for grub-devel@gnu.org; Fri, 10 May 2013 10:57:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UaolR-0006SX-V6
	for grub-devel@gnu.org; Fri, 10 May 2013 10:57:42 -0400
Received: from mail-ee0-f49.google.com ([74.125.83.49]:62909)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UaolR-0006SS-P0
	for grub-devel@gnu.org; Fri, 10 May 2013 10:57:41 -0400
Received: by mail-ee0-f49.google.com with SMTP id d17so2263181eek.36
	for <grub-devel@gnu.org>; Fri, 10 May 2013 07:57:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=u7tE1/Qi3I3ZMFrQQrNOID1YtSgsNbLjFeLhyJLYLyk=;
	b=wSnrmI1uxVOckjQNTgmJye47hWrxSg0cVaq1khNkeR9rF2z/2jTNcduOLCN+aOoA19
	HZYxRaGvcNnwRFRBke8FZ4CD0SIMbJpBu3W2PU/WHbEzJEE4wAIhXZW1zVrv9epQPoYm
	M5ZK2wejtO5kryLWRett87am4teH9ipa1OcRIdLltYKcJvr7Wx+LvLCiu/rKu6gyzno+
	YmvqlhoWZkWRB2dVGAUke/htybEuJw5pZkD+lqyDPHhD9+1gf+OAA/kGsPm10AmpgtAI
	hIbRfHVD+YqMTfoCM6NTxc69cNcSKTpk27YJv0fVyL6qmwoDEzGoWYKIwZjTHct6Pf2R
	53qg==
X-Received: by 10.14.0.129 with SMTP id 1mr41907922eeb.43.1368197860436;
	Fri, 10 May 2013 07:57:40 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id w52sm3998094eev.12.2013.05.10.07.57.39
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 10 May 2013 07:57:39 -0700 (PDT)
Message-ID: <518D0AE2.4010606@gmail.com>
Date: Fri, 10 May 2013 16:57:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] fix grub-install efibootmgr presence test with --removable
References: <20130509104434.GG28516@rocoto.smurfnet.nu>
In-Reply-To: <20130509104434.GG28516@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD3FF600666DE7AD67C6C5FA8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.49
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
X-List-Received-Date: Fri, 10 May 2013 14:57:44 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD3FF600666DE7AD67C6C5FA8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.05.2013 12:44, Leif Lindholm wrote:

> When executed for an EFI target, grub-install checks for the path of
> efibootmgr - however, this utility is not required (or used) when
> installing to a removable media (with --removable).
>=20

This patch would simply ignore the problem. I comitted another fix which
is cleaner.

> However, since grub-install does "set -e", the absence of efibootmgr
> on the system causes the install script to exit with an error code,
> without any message, after a successful installation.
>=20
> (Found because I'm doing EFI builds on my chromebook.)
>=20
> Trivial patch attached.
>=20
> /
>     Leif
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enigD3FF600666DE7AD67C6C5FA8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGNCuIACgkQNak7dOguQgnJXgD5AQPF9n9ibOxVl/m8Y4WtdtjR
iwbpT6VERPSMp2WrFycA/jXjEQiQLxg+TEg0Kkbj26zCdM3NHz1XIw3aiquVaxVC
=Uaw3
-----END PGP SIGNATURE-----

--------------enigD3FF600666DE7AD67C6C5FA8--

