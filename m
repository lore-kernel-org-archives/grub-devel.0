Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QLtrD-0003C1-Cg
	for mharc-grub-devel@gnu.org; Mon, 16 May 2011 05:12:55 -0400
Received: from eggs.gnu.org ([140.186.70.92]:42674)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QLtrB-00038Y-5A
	for grub-devel@gnu.org; Mon, 16 May 2011 05:12:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QLtrA-0002Ae-3z
	for grub-devel@gnu.org; Mon, 16 May 2011 05:12:53 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:39554)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1QLtr6-00029V-3k; Mon, 16 May 2011 05:12:48 -0400
Received: by wwb39 with SMTP id 39so3970042wwb.30
	for <multiple recipients>; Mon, 16 May 2011 02:12:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:x-enigmail-version:content-type;
	bh=teoLafrUm0m7mkR2Zqhfi4bfrqOvZXrr/d9u0TMWRFU=;
	b=K8P9G9Xtfd8bb6ddhnfgjtwd4RC3NJEaEdLRymF7Z6vEM+8/zr//8xsew6HSQyj05L
	mPeCQD3y5QxjGmcbAV+tsL8fTWDt2wu7o48r26tYhgCg5xyHtS11a4JtsovWaS3mFUDk
	LNKKeUHiT8Mszd4pS115hI0urZexeTZti9ovs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=Ppcvcitr/KA84ZZrc/VDUv16fAVJZg835mhtfiC5xyQ6UzNKewpNSnbsZNPNYR9dl5
	W4BtDQnw+ZZmpCakSWuZYmyVV2ac7PBWPt2+oWR7dGitw88Ic870vGH1uQyG0sDpzjeo
	eOGTu5OnqW+5fMHSe3Oz3xFT10/0yOSnh5j/w=
Received: by 10.227.162.193 with SMTP id w1mr666875wbx.66.1305537166556;
	Mon, 16 May 2011 02:12:46 -0700 (PDT)
Received: from debian.x201.phnet (234-150.62-81.cust.bluewin.ch
	[81.62.150.234])
	by mx.google.com with ESMTPS id bd8sm3008681wbb.31.2011.05.16.02.12.44
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 16 May 2011 02:12:45 -0700 (PDT)
Message-ID: <4DD0EA8A.4080301@gmail.com>
Date: Mon, 16 May 2011 11:12:42 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: gnewsense-dev <gnewsense-dev@nongnu.org>, 
	rms / fsf sysadmin / fsf volunteers / lemote <lemote@gnu.org>,
	loongson-dev@googlegroups.com, 
	The development of GRUB 2 <grub-devel@gnu.org>,
	Danny Clark <djbclark@freedomincluded.com>
Subject: Fuloong liberated
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig94BABE0531D1C1C5D1AF29A6"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Mon, 16 May 2011 09:12:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig94BABE0531D1C1C5D1AF29A6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello all. As you all probably know the Floong as shipped by lemote uses
a 64K binary blob to initialize the video which makes it non-free.
Fortunately now there is an alternative: GRUB2. To generate firmware
image do:
bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/grub
cd grub
=2E/configure --target=3Dmipsel --with-platform=3Dloongson
make
=2E/grub-mkimage -C xz -O mipsel-fuloong-flash -o grub.img -d grub-core/
normal linux ata usb_keyboard ohci part_msdos ext2 xfs part_gpt ls halt
reboot usbms gzio

The resulting grub.img can be flashed using flashrom
http://flashrom.org/Flashrom. Be sure to have backup chip before
flashing. Fortunately the chip is socketed so you can easily replace it.
Although the image such created worked fine for me, it wasn't tested
enough yet so have a backup chip and please, report if you encounter any
problems.

Have fun

@Danny, @Lemote: is anybody interested in distributing Fuloongs with GRUB=

@FSF, rms: if anybody distributes Fuloong this way can it be endorsed by
FSF?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig94BABE0531D1C1C5D1AF29A6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3Q6osACgkQNak7dOguQgln2gEAr1+gaLEZvmks9nT747sbBil3
fuudYRinT24fQ8tAxvYBAMH69+Aj+t1DiHTcZkNrhsoBHvYEK53/3QRf7VDzuqBx
=s/dY
-----END PGP SIGNATURE-----

--------------enig94BABE0531D1C1C5D1AF29A6--

