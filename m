Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OsKlb-000281-6S
	for mharc-grub-devel@gnu.org; Sun, 05 Sep 2010 15:20:39 -0400
Received: from [140.186.70.92] (port=48737 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OsKlY-00025a-7g
	for grub-devel@gnu.org; Sun, 05 Sep 2010 15:20:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OsKlX-00005c-5Z
	for grub-devel@gnu.org; Sun, 05 Sep 2010 15:20:36 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:57545)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OsKlX-00005Y-0X
	for grub-devel@gnu.org; Sun, 05 Sep 2010 15:20:35 -0400
Received: by ewy28 with SMTP id 28so2160001ewy.0
	for <grub-devel@gnu.org>; Sun, 05 Sep 2010 12:20:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:x-enigmail-version
	:content-type; bh=S7WSpmW49Dm+59KxKDHYM3PkK1OsaDaBfQXB80v6uTE=;
	b=evaHWPSwSTKb4Alnw+CfeNwMtVli9qmChTFZTwVpMyuxU99DmUHdiGOBnwSpZOX6Sf
	UOqZhKxamH/fxiWOxH1M7E0wN5tZqVb/F1ai0NF33ajE5uXRifP3pbuqU3E4J99ZqtQU
	s+1klJA7qJhgFKDFnXJfuexAeNByIWFXtlMXM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:x-enigmail-version:content-type;
	b=xd5n7r7DRf6Fvol5buMZVP5eccwJTmsX18cLq5tumYItP0BKf5yACBx0SducWpC2df
	GO/ureiUHTywjTJFqjfTtgcKE+cCc3S2US/FMzdAKML4VBuS9SeWPuxIUDgKEEvvFlVE
	fOUsOxU9Hfg5/N9DsnMAKBO12yclzlWcoxKGw=
Received: by 10.213.26.80 with SMTP id d16mr949415ebc.65.1283714433943;
	Sun, 05 Sep 2010 12:20:33 -0700 (PDT)
Received: from debian.bg45.phnet (124.117.63.81.cust.bluewin.ch
	[81.63.117.124])
	by mx.google.com with ESMTPS id v59sm6757754eeh.4.2010.09.05.12.20.32
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 05 Sep 2010 12:20:33 -0700 (PDT)
Message-ID: <4C83ED7A.5080906@gmail.com>
Date: Sun, 05 Sep 2010 21:20:26 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCE61D021D399556CF0EED8FF"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Colin D Bennett <colin@gibibit.com>
Subject: Example theme and documentation figures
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
X-List-Received-Date: Sun, 05 Sep 2010 19:20:37 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCE61D021D399556CF0EED8FF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I've done something I should have a long time ago: I've
merged gfxmenu documentation in official manual. It's available under
http://www.gnu.org/software/grub/manual/html_node/Theme-file-format.html#=
Theme-file-format.
Unfortunately it uses the following images:
Box_slice_example_terminal.png, Theme_boot_menu.png,
Theme_circular_progress.png, Theme_progress_bar_filled.png,
Theme_progress_bar.png
It also refers to an example theme.
Legal status of these images and theme ranges from unclear to unusable
(we can't use Ubuntu logo). So these items were incorporated in GRUB.
@Colin: can you tell which of the items are actualy ok? Beware that even
using non-free font like Helvetica found in some of your themes or
non-free background makes it unsuitable for trunk

Is anybody interested in supplying a free replacement?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigCE61D021D399556CF0EED8FF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyD7XoACgkQNak7dOguQgm8uQD/ZJQ1UsANe2Wi+UTSC2/EHDAD
7BN8w9d9Gb9Zy1EiNqAA/1VQ9RR2v10192fJlXG4nhHzTLF+B1+ZhxJ1QlbAxasm
=TGqC
-----END PGP SIGNATURE-----

--------------enigCE61D021D399556CF0EED8FF--

