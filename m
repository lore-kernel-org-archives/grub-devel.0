Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pgazz-0006U7-PN
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2011 05:47:15 -0500
Received: from [140.186.70.92] (port=36411 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pgazw-0006Rh-2O
	for grub-devel@gnu.org; Sat, 22 Jan 2011 05:47:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pgazu-00067P-Lc
	for grub-devel@gnu.org; Sat, 22 Jan 2011 05:47:11 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:62666)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pgazu-00067D-Bj
	for grub-devel@gnu.org; Sat, 22 Jan 2011 05:47:10 -0500
Received: by wwb17 with SMTP id 17so2842729wwb.30
	for <grub-devel@gnu.org>; Sat, 22 Jan 2011 02:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=0BoA0RLaFEN7/hQrGejlYwmOKIIDOTOHrR4YCDUk1es=;
	b=et8q4GyAEwzpSUHfnhGfll/ZDK1s9235Emk48UtTgwfY2/m4/CcoZnx0n8q/a3Lmnf
	LGSdZ4BcfpdmxrpaOOyuCNtHLWLRfhEnu0sT9DxoeIVEwi5N6IqpcHi1/vA2xQP5gpQ8
	fODhuz1tQUUVzOXJwB+iYMidRXhy94cFoywZw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=p4xv8ggxkqVBEgnTzz8n3LUNd96h6NTVZ0J0xfv/4XFwD3Wc5OBdjhYDzPlgN5OueP
	D75yMzrAzNjbzmOSY8Rn5Yi3VHiFGFnAJKQb37GV9ZjDAbGOZaoaOveDEZIYOZpAEZyq
	CXnua005VE2Fcb9bjD0eymYRDQNNUH0bSML2A=
Received: by 10.216.51.208 with SMTP id b58mr387450wec.8.1295693229393;
	Sat, 22 Jan 2011 02:47:09 -0800 (PST)
Received: from debian.x201.phnet (165-19.2-85.cust.bluewin.ch [85.2.19.165])
	by mx.google.com with ESMTPS id a50sm3853923wer.18.2011.01.22.02.47.07
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 22 Jan 2011 02:47:07 -0800 (PST)
Message-ID: <4D3AB5A7.7070901@gmail.com>
Date: Sat, 22 Jan 2011 11:47:03 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTi=cpQzXZ80ii4fjBCXRzd1mBOiE=5=bKyD9b7jw@mail.gmail.com>
In-Reply-To: <AANLkTi=cpQzXZ80ii4fjBCXRzd1mBOiE=5=bKyD9b7jw@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig39D030E2E91105AB88200F7C"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 x64 uefi 2.x boot failure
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
X-List-Received-Date: Sat, 22 Jan 2011 10:47:13 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig39D030E2E91105AB88200F7C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/22/2011 08:07 AM, KESHAV P.R. wrote:
> Hi phcoder,
>                   This mail is regarding the grub2 efi tarball I sent
> you about missing reloc and other info while comparing elilo and
> grub2. Can you please test the tianocore duet UEFI 2.3 x86_64 build
> floppy image from
> https://github.com/skodabenz/Tianocore_DUET_memdisk_compiled/zipball/ma=
ster
> (qemu ovmf build fails for now) with grub2 efi 1.99~rc1. I also have a
> similar bug which an Archlinux x86_64 user reported with Asus P8P67-m
> PRO motherboard running AMI Aptio x86_64 UEFI firmware (
> https://bbs.archlinux.org/viewtopic.php?pid=3D881606#p881606 ). Thanks
> in advance.
>  =20
Did you do the debugging I asked you to?
> Regards.
>
> Keshav
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig39D030E2E91105AB88200F7C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk06ta4ACgkQNak7dOguQglfugEAom+fST36g5XL1pOBZX1RwGXL
fSdOuf9CzekCWx3M1sMBAIkxgBXC2rGoPIplEzI0xd9R2dWXuTOYSuleVsnG+VO4
=QZBx
-----END PGP SIGNATURE-----

--------------enig39D030E2E91105AB88200F7C--

