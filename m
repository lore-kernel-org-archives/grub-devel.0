Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O8CL5-0006Gv-VE
	for mharc-grub-devel@gnu.org; Sat, 01 May 2010 09:02:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O8CL2-0006Fz-Ty
	for grub-devel@gnu.org; Sat, 01 May 2010 09:02:32 -0400
Received: from [140.186.70.92] (port=57978 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O8CL1-0006Fd-M9
	for grub-devel@gnu.org; Sat, 01 May 2010 09:02:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O8CL0-0002Jo-FL
	for grub-devel@gnu.org; Sat, 01 May 2010 09:02:31 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:47495)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O8CL0-0002Jd-AB
	for grub-devel@gnu.org; Sat, 01 May 2010 09:02:30 -0400
Received: by bwz23 with SMTP id 23so610073bwz.26
	for <grub-devel@gnu.org>; Sat, 01 May 2010 06:02:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:x-enigmail-version
	:content-type; bh=E8yR2ara+8tOOavwX9Os+71mQkNFndxvUAlhLDMkTw4=;
	b=bWNkMIt7hbe55BGyuHAVy0YXtROsBxPTFJVqGdF8Z143LlcVDggYC+vfNIH5yiZpJN
	7ycE1Km4ZgIqg0mrjMdOghH9O8TXoahQxhYqzO7O4CEbmNGin7fovggW9VzrbUQRMoI+
	CsDxznRD2DdCTH/C5eEfK8ITxLc/vZU1S+B9I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:x-enigmail-version:content-type;
	b=SNBPdsallDiF+MDlFN8E/Z4s4YswMOfDLrt83snfCn8CB0QdfLhO3NuCiMM9mCOhUc
	jhkwz33Vdf6IKoibzhjnxmQf7Wj0oWukwyD4pFoWO2N8UoIR2HDAw/AGr9ucLvgDF5YS
	Jol2nTPHjbkfRV9cFV5oKmAFeXZInMIywH9SA=
Received: by 10.204.132.196 with SMTP id c4mr7978927bkt.5.1272718945853;
	Sat, 01 May 2010 06:02:25 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.128.60])
	by mx.google.com with ESMTPS id 16sm1002364bwz.13.2010.05.01.06.02.24
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 01 May 2010 06:02:25 -0700 (PDT)
Message-ID: <4BDC2653.6080304@gmail.com>
Date: Sat, 01 May 2010 15:02:11 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7A9A76057A4900D1B0AC033F"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: andi.mundt@web.de
Subject: Coreboot multiboot breakage. Splitting of multiboot port
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 01 May 2010 13:02:33 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7A9A76057A4900D1B0AC033F

Hello, I discovered that coreboot gives a chunk of 0xff instead of
correct mbi which breaks grub2. So I decided to split multiboot and
coreboot ports and now coreboot port uses LBIO. Please retest bzr trunk
if you were hitting coreboot issues

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7A9A76057A4900D1B0AC033F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvcJl8ACgkQNak7dOguQglyAgD+MtqwqNyfSFO15zsSbD5/Zc58
nzVqKZr3RpjtH/szSywA/jM4F4JBDOS65xFPGDKmt9ExAXau5KDE0n/J6O32y2cv
=FOAq
-----END PGP SIGNATURE-----

--------------enig7A9A76057A4900D1B0AC033F--


