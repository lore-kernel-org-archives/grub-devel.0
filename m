Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R2pnM-0003Kf-BY
	for mharc-grub-devel@gnu.org; Sun, 11 Sep 2011 15:34:24 -0400
Received: from eggs.gnu.org ([140.186.70.92]:39566)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R2pnK-0003Jv-9K
	for grub-devel@gnu.org; Sun, 11 Sep 2011 15:34:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R2pnJ-00013q-78
	for grub-devel@gnu.org; Sun, 11 Sep 2011 15:34:22 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:36196)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1R2pnJ-00013E-2T
	for grub-devel@gnu.org; Sun, 11 Sep 2011 15:34:21 -0400
Received: by fxh17 with SMTP id 17so1063295fxh.0
	for <grub-devel@gnu.org>; Sun, 11 Sep 2011 12:34:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=bXNseVcs7zh67kEcJXpW90BdZ7sAauSFqAYT0zsSlSQ=;
	b=nZyo+dZjfGGjXMY8xiT0h0yTQdatVACSUBaJg/uwAKxAxwOcLMJ3J1wmXwSKStxLfs
	2WOg8ChKDnLkOkYUbauNtz1tIvpyAUwxKSBQ2iZslJPK12r24SQGhXVgGv0vNCsSHelw
	5U0e/HO2JGj3rjAMkjSA91Usg4PSFebn21Xc8=
Received: by 10.223.76.24 with SMTP id a24mr3636640fak.109.1315769659716;
	Sun, 11 Sep 2011 12:34:19 -0700 (PDT)
Received: from debian.x201.phnet (117-12.203-62.cust.bluewin.ch
	[62.203.12.117])
	by mx.google.com with ESMTPS id n3sm7232124fae.25.2011.09.11.12.34.10
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 11 Sep 2011 12:34:18 -0700 (PDT)
Message-ID: <4E6D0D26.9000106@gmail.com>
Date: Sun, 11 Sep 2011 21:33:58 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.21) Gecko/20110831 Iceowl/1.0b2 Icedove/3.1.13
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Gfxmenu does not work for me
References: <CAKw11hpSt1M+9j=3jjCmN=4SiE6w2eoDqPR24yL7=PgputP-pg@mail.gmail.com>
In-Reply-To: <CAKw11hpSt1M+9j=3jjCmN=4SiE6w2eoDqPR24yL7=PgputP-pg@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigDE4C3D5A16748223AAC83920"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Sun, 11 Sep 2011 19:34:23 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDE4C3D5A16748223AAC83920
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11.09.2011 21:22, Bernard Kolobara wrote:
> Hello,
>
> I downloaded the latest GRUB source from the Bazaar today and compiled
> it for the i686-pc platform.
> I installed grub on a NTFS formatted USB flash drive with:
>
> grub-install --no-floppy --boot-directory=3D/media/USB /dev/sdb
> (this takes 100x more time than installing to a fat32 USB)
>
> After that I got grub to boot without grub.cfg
>
> I tried Colin Bennett's grub.cfg file from here:
>
> http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz
>
Format for old version. New ones are under
http://download.savannah.nongnu.org/releases/grub-extras/
> with all the themes/fonts.
>
> But after booting grub complains about not having the pc.mod file and
> boots into the standard UI.
>
> Here is the grub.cfg:
>
> insmod pc
> insmod biosdisk
both of above useless
> insmod font
> insmod vbe
> insmod gfxterm
> insmod videotest
> insmod tga
> insmod png
> insmod gfxmenu
>
> menuviewer=3D"gfxmenu"
useless
> gfxmode=3D"640x480"
>
> theme=3D"/grub/themes/ubuntu1/theme.txt"
>
> gfxterm_font=3D"Fixed Regular 12"
>
missing "terminal_output gfxterm"
> timeout=3D8
> default=3D"3"
> fallback=3D"2 1"
>
> menuentry "OpenSUSE" --cl
> .....
> .....
>
> loadfont /grub/fonts/10x20.pf2
> loadfont /grub/fonts/4x6.pf2
> .....
>
> What am I doing wrong?

> Regards, Bernard.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigDE4C3D5A16748223AAC83920
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk5tDSwACgkQNak7dOguQgnJhgD/XThOPMj5cT2fZjPF0LeIKTzI
t3ew4q8zqAFqqYbu/MkBAKnM3UUDko3iYC18JJKTQ32rrnPLnHo3nk4sfjv/ep4x
=YDtB
-----END PGP SIGNATURE-----

--------------enigDE4C3D5A16748223AAC83920--

