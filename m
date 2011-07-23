Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qkcdv-00083k-GW
	for mharc-grub-devel@gnu.org; Sat, 23 Jul 2011 09:53:23 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52506)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qkcdt-00083c-9T
	for grub-devel@gnu.org; Sat, 23 Jul 2011 09:53:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qkcdr-00027i-Vr
	for grub-devel@gnu.org; Sat, 23 Jul 2011 09:53:21 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:56761)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qkcdr-00027Y-Jf
	for grub-devel@gnu.org; Sat, 23 Jul 2011 09:53:19 -0400
Received: by wyg36 with SMTP id 36so2456944wyg.0
	for <grub-devel@gnu.org>; Sat, 23 Jul 2011 06:53:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=2P9MUX8/XUkLj0CHI0urT95vHbDIMKDXNcOQNijrUs0=;
	b=WvP5VhdiJe8R/rNg5ljshplWm3+nsj/kuXX8dUq5NtMaUzSDD+b3rjNldqxxD9bVaT
	6YYk92f24NDALVufDWQZ62q/rL/4h4mLZ1pZELPXzaXjeCN2dcPsYSA+STl2dgJbNwWT
	SHX2Z5HgeQxwrvtkcuaywOAPTg6eOHFj3W080=
Received: by 10.216.82.146 with SMTP id o18mr2292076wee.7.1311429198725;
	Sat, 23 Jul 2011 06:53:18 -0700 (PDT)
Received: from debian.x201.phnet (140-145.62-81.cust.bluewin.ch
	[81.62.145.140])
	by mx.google.com with ESMTPS id r56sm2178825weq.15.2011.07.23.06.53.16
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 23 Jul 2011 06:53:17 -0700 (PDT)
Message-ID: <4E2AD24A.8020604@gmail.com>
Date: Sat, 23 Jul 2011 15:53:14 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Using grub on fuloong 6004
References: <87sjpxuu9j.fsf@snail.Pool> <4E2AB7C1.5070305@gmail.com>
	<87oc0luope.fsf@snail.Pool>
In-Reply-To: <87oc0luope.fsf@snail.Pool>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4A55A7C90C4FCB4A08C5B396"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Sat, 23 Jul 2011 13:53:22 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4A55A7C90C4FCB4A08C5B396
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.07.2011 15:11, David Kuehling wrote:
>>>>>> "Vladimir" =3D=3D Vladimir '=CF=86-coder/phcoder' Serbinenko <phco=
der@gmail.com> writes:
>>> sudo grub-mkimage --config=3D/boot/grub.elf.conf \
>>> --output=3D/boot/grub3.elf --format=3Dmipsel-fuloong-elf --verbose \ =
ata
>>> part_msdos ext2 reboot halt lspci ohci usbtest usbms linux \ fat xfs
>>> part_gpt multiboot2 minicmd configfile gcry_md5 hashsum
>>>
>> ata was renamed to pata.
> Just recreated my grub.elf with ata in the grub.elf.conf replaced by
> pata, plus 'pata' module added to the grub-mkimage command line.
>
> Now the grub blanks the screen and hangs when loaded from pmon.
There is a regression between r3284 and r3384. Bisecting it.
> Maybe I should add that I'm using a 750GB hard-disk with 4k sectors in
> my Fuloong.  Could that be a problem?  It's neigher a problem for pmon
> nor for linux, though.
I have no such disk. We have support for 4K-sector disks but I'm not
sure if it works with our ATA but if it doesn't it's trivial to fix.
Just regressions first.
> cheers,
>
> David
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig4A55A7C90C4FCB4A08C5B396
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4q0koACgkQNak7dOguQgkuYAD+LLm7Pn+yEt3hnb+NSFp247UD
acfqgb4vYDrIBtGXS0YBALcr5sLLMYB366DpzymAGhcncfhVTHlupMueNVgO6dXS
=FB6b
-----END PGP SIGNATURE-----

--------------enig4A55A7C90C4FCB4A08C5B396--

