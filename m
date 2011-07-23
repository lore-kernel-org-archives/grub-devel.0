Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QkasU-00006d-4o
	for mharc-grub-devel@gnu.org; Sat, 23 Jul 2011 08:00:18 -0400
Received: from eggs.gnu.org ([140.186.70.92]:40412)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QkasQ-0008WC-IV
	for grub-devel@gnu.org; Sat, 23 Jul 2011 08:00:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QkasN-0001Xg-G6
	for grub-devel@gnu.org; Sat, 23 Jul 2011 08:00:14 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:57920)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QkasN-0001We-6y
	for grub-devel@gnu.org; Sat, 23 Jul 2011 08:00:11 -0400
Received: by wwf22 with SMTP id 22so2326172wwf.30
	for <grub-devel@gnu.org>; Sat, 23 Jul 2011 05:00:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=MK726AH9SJxTE55CI5GOxw1aIeG4GM1wxP7q354kOh8=;
	b=Dbib5Ds2mJ86d2KndRkRCZ8rEy7z6u1j/XvTJUU6yfzXG60vJx0IEQqfWnDZ43Emyd
	h7DbQNJaj/gmpjDe94E7KgtuyDz8En3/qUALJUbbnm/kH96+fLpBoQyFW+LhdBVeHee5
	2vU4PS/MUFMcmDQEVlW/GeKtUw0rG4sSvUkuA=
Received: by 10.227.11.141 with SMTP id t13mr2148137wbt.98.1311422409546;
	Sat, 23 Jul 2011 05:00:09 -0700 (PDT)
Received: from debian.x201.phnet (84-7.203-62.cust.bluewin.ch [62.203.7.84])
	by mx.google.com with ESMTPS id n18sm2664651wbh.57.2011.07.23.05.00.05
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 23 Jul 2011 05:00:06 -0700 (PDT)
Message-ID: <4E2AB7C1.5070305@gmail.com>
Date: Sat, 23 Jul 2011 14:00:01 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Using grub on fuloong 6004
References: <87sjpxuu9j.fsf@snail.Pool>
In-Reply-To: <87sjpxuu9j.fsf@snail.Pool>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4A05FBB1A2E6737F3F5AC097"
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
X-List-Received-Date: Sat, 23 Jul 2011 12:00:16 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4A05FBB1A2E6737F3F5AC097
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.07.2011 13:11, David Kuehling wrote:
> Hi,
>
> I've been unsuccessful so far with making grub work on my Fuloong 6004
> box.  What I tried first wast the 'grub-yeeloong' package of debian
> squeeze, building a grub.elf as described in the debian-yeeloong wiki
> [1] (i.e. grub-mkimage --format=3Dmipsel-yeeloong-elf ...)
>
> The resulting grub.elf only shows a black screen when loaded from pmon,=

> and doesn't show any reactions.
>
> Then I found some mailinglist threads that refer to
> --format=3Dmipsel-fuloong-elf (i.e. not "yeeloong").  Only the bzr trun=
k
> seems to have support for that.  Tried this thursday's trunk version,
> and built my image using
>
>   sudo grub-mkimage  --config=3D/boot/grub.elf.conf \
>      --output=3D/boot/grub3.elf --format=3Dmipsel-fuloong-elf --verbose=
 \
>       ata part_msdos ext2 reboot halt lspci ohci usbtest usbms linux \
>       fat xfs part_gpt multiboot2 minicmd configfile gcry_md5 hashsum
>
ata was renamed to pata.
> My /boot/grub.elf.conf reads
>
>   set root=3Data0,msdos1
>   set prefix=3D($root)/grub
>
> My /boot partition is /dev/sda (ext3).
>
> however, this image now blanks the screen and shortly after reboots the=

> fuloong when loaded from the pmon menu.
>
> Am I doing anything wrong?  Is Fuloong support known to be not (fully)
> functional?
Fuloong 2F support was fully functional when it was merged. It's
possible though that there was a recent regression. I'll retest today.
> cheers,
>
> David
>
> [1] http://wiki.debian.org/DebianYeeloong/HowTo/Install
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig4A05FBB1A2E6737F3F5AC097
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4qt8IACgkQNak7dOguQgmrywEAtFQpswjvnblWoXJVnvxwJ2IJ
NDy+15ddapad0rQCPoMA/iYhbiNEyoCNS3p3LZaksenCRzAkXpFghIgxn2T8za2/
=xdLE
-----END PGP SIGNATURE-----

--------------enig4A05FBB1A2E6737F3F5AC097--

