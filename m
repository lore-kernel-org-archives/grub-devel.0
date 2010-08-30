Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oq9kb-0002ss-MR
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2010 15:10:37 -0400
Received: from [140.186.70.92] (port=58092 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oq9kY-0002pM-8O
	for grub-devel@gnu.org; Mon, 30 Aug 2010 15:10:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oq9kX-0001Pa-1k
	for grub-devel@gnu.org; Mon, 30 Aug 2010 15:10:34 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:41274)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oq9kW-0001PE-SD
	for grub-devel@gnu.org; Mon, 30 Aug 2010 15:10:33 -0400
Received: by bwz6 with SMTP id 6so5293190bwz.0
	for <grub-devel@gnu.org>; Mon, 30 Aug 2010 12:10:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=zoDLvJL0LAPCR7xJVPS2n3V6YspTNXxfzGUgIyrenCU=;
	b=Dk34nL4gjsIR24ZCpFmnTzR82cG3pIoGxp32HDk4mdhrdrvwZRSg2KxO6hFsAeaS7t
	VGJsZabXb6PyityY0bqWWSXeU4XKtv9yU9mJniwt89RY9eECaxELV9fne8WtFzAJBQjz
	x1v4vDEZO8YGBpX++lws0rxv+chrXHFhguKoE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=ORIij7mHChDH8bAaDkyNDkbTz0rMen1z6mkgDT3WNdqHE+dgBQozzw9uPODGPZ+KRn
	LmBtMhZ1cToXkbWHni5GGLTC2LpVfwjQMxdsjcbK8+6iJfXks/9heIkMovJWBMJIqlXu
	GBVKOgNncPyZ9BCLLmEUjEUFTSFK6Ij2h6Ck0=
Received: by 10.204.84.230 with SMTP id k38mr3685404bkl.160.1283195431931;
	Mon, 30 Aug 2010 12:10:31 -0700 (PDT)
Received: from debian.bg45.phnet (194-161.203-62.cust.bluewin.ch
	[62.203.161.194])
	by mx.google.com with ESMTPS id y19sm5522397bkw.6.2010.08.30.12.10.29
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 30 Aug 2010 12:10:30 -0700 (PDT)
Message-ID: <4C7C0223.4000306@gmail.com>
Date: Mon, 30 Aug 2010 21:10:27 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7E82A0D36F404661543958C1"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFT] install branch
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
X-List-Received-Date: Mon, 30 Aug 2010 19:10:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7E82A0D36F404661543958C1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello. I've just merged all 3 different grub-install's we have in our
tree to a single grub-install. This work is available as bzr checkout
under http://bzr.savannah.gnu.org/r/grub/branches/install/. I also
merged the EFI work by Colin Watson. Can anyone with ieee1275 and efi
systems test the install branch?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7E82A0D36F404661543958C1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkx8AiQACgkQNak7dOguQgkbgwD/XGKXPWJXfHlK3KALvfMDW6jM
Ht/Wfe1OMXRoCqA2+GsA/A04GhwRfg7jBtFUUfabsyO0vzdGL+HPE/DTzb33joYw
=jPLh
-----END PGP SIGNATURE-----

--------------enig7E82A0D36F404661543958C1--

