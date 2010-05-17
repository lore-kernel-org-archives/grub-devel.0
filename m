Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OE7wn-0005D1-Mx
	for mharc-grub-devel@gnu.org; Mon, 17 May 2010 17:34:01 -0400
Received: from [140.186.70.92] (port=45015 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OE7wg-0005AY-Ch
	for grub-devel@gnu.org; Mon, 17 May 2010 17:33:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OE7wb-0004KA-Kl
	for grub-devel@gnu.org; Mon, 17 May 2010 17:33:54 -0400
Received: from ey-out-1920.google.com ([74.125.78.148]:42554)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OE7wb-0004K0-6z
	for grub-devel@gnu.org; Mon, 17 May 2010 17:33:49 -0400
Received: by ey-out-1920.google.com with SMTP id 13so626644eye.34
	for <grub-devel@gnu.org>; Mon, 17 May 2010 14:33:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=ecTElqfys77ShVf5BwugS9wKMa1Ue9+bMwlVh+enV2U=;
	b=VpwSLF5GJMh5jTyap+eBeFUzy28KUhOQvuo/V2EeF5c5hwrwfgjvV/zHUuCrv+9SmR
	+WV3TNm7xaW/o2dNirWKSNOfW3rRp0ZjoUAnWgi8JAsJrL4Z2DZsAm3kvnIXoo0S4hGr
	88H63GL5rMRbW2ye2la1NkDd+fLiJ966/3qA4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=HlWL5hcTv1p7SUL4ItkfYtX9fudu3Kb5luYwO+t4XQXz+kL9gpZBQ6OErt+xtXdRal
	CMmNrWNVCLv91tDAtOoY4cBNTtmumAO7JCrkZjIYeRle1pUmFcdpyikQz21GX26STYB0
	9qzsqaSalbbWsrExl152s/ZbGDlFkUCQJeuh0=
Received: by 10.213.49.146 with SMTP id v18mr2506883ebf.25.1274132028133;
	Mon, 17 May 2010 14:33:48 -0700 (PDT)
Received: from debian.bg45.phnet (gprs33.swisscom-mobile.ch [193.247.250.33])
	by mx.google.com with ESMTPS id 15sm3017549ewy.12.2010.05.17.14.33.46
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 17 May 2010 14:33:47 -0700 (PDT)
Message-ID: <4BF1B631.1030207@gmail.com>
Date: Mon, 17 May 2010 23:33:37 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE30E61EDAE5347E59F69D86B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Migrations to xorriso
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 17 May 2010 21:33:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE30E61EDAE5347E59F69D86B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I would like to announce that as discussed before
grub-mkisofs was removed and we switched to xorriso.
In the same time grub-mkrescue is able to handle efi, coreboot and qemu.
In the later 2 cases you need to use a coreboot.elf/qemu.img as coreboot
payload/qemu rom. It can be found either on iso filesystem or in a
directory supplied by --rom-directory option

@Thomas: grub-mkisofs was partially translated. Could you look into
reusing translation strings for xorriso?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE30E61EDAE5347E59F69D86B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvxtjgACgkQNak7dOguQgm4WwD+IkD3vpkNF9UyW96q5aAQLhJ+
5iMaNGSzkERX+HZy0uMA/16170zgl6PO+VDaGwos7yD/wthEBeLUpi8FKRxoLuE0
=L+xf
-----END PGP SIGNATURE-----

--------------enigE30E61EDAE5347E59F69D86B--

