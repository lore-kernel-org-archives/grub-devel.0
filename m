Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RNZw9-0003q5-Mt
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2011 19:53:13 -0500
Received: from eggs.gnu.org ([140.186.70.92]:54994)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNZw7-0003pz-BO
	for grub-devel@gnu.org; Mon, 07 Nov 2011 19:53:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNZw6-0007oN-20
	for grub-devel@gnu.org; Mon, 07 Nov 2011 19:53:11 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:53153)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNZw5-0007o8-SZ
	for grub-devel@gnu.org; Mon, 07 Nov 2011 19:53:10 -0500
Received: by faaf16 with SMTP id f16so7299736faa.0
	for <grub-devel@gnu.org>; Mon, 07 Nov 2011 16:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=n6X27g52Tph6roA2OnjNKaYYniVfuiiwRZiqao5DWP0=;
	b=U+Pl9bmQNlxu1gg5qBkk7bU5qbK3aThTCPcBIDJleZTTm1tnBgQ5LU6NTu4BWGXzA2
	1F3Vw8ZbnFUOCyFkmMFyno5mDKPAuuZyg0KnnM1jlXDxlp3N9mK7Xqfrz6flrkmepSc7
	RFJrY1UnEKRqT7BlIsFSOLu7UMWmI5bghdvL4=
Received: by 10.223.7.14 with SMTP id b14mr51899741fab.10.1320713588365;
	Mon, 07 Nov 2011 16:53:08 -0800 (PST)
Received: from debian.x201.phnet (gprs37.swisscom-mobile.ch. [193.247.250.37])
	by mx.google.com with ESMTPS id r7sm33552235faa.3.2011.11.07.16.53.06
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 07 Nov 2011 16:53:07 -0800 (PST)
Message-ID: <4EB87D70.2050404@gmail.com>
Date: Tue, 08 Nov 2011 01:53:04 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Installing grub-efi
References: <4EB875C4.2020206@cfl.rr.com>
In-Reply-To: <4EB875C4.2020206@cfl.rr.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFD8A9196290A86410E8C6427"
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
X-List-Received-Date: Tue, 08 Nov 2011 00:53:12 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFD8A9196290A86410E8C6427
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08.11.2011 01:20, Phillip Susi wrote:
> Is there a different method to installing grub on efi?  I've been
> trying to convert my system to EFI so I set up a 100mb fat32 partition
> and flagged it as boot in parted, mounted it, made /EFI/BOOT, and then
/boot/efi
> installed the grub-efi package and ran grub-install /dev/sda, and it
> reported installation complete, but it did not bother putting the
> core.efi file in the EFI system partition.

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigFD8A9196290A86410E8C6427
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk64fXAACgkQNak7dOguQglJMAEAjo0pNfyImxNAKgPnk/LJtWjy
lOW++H4UzUMMlVSi3SUA/2vTV62KYYgKkmI9wu64vwD/jeBtotxOPzsJhqccpBVB
=XO/Y
-----END PGP SIGNATURE-----

--------------enigFD8A9196290A86410E8C6427--

