Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RNa62-0005C7-Tk
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2011 20:03:26 -0500
Received: from eggs.gnu.org ([140.186.70.92]:48056)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNa5z-000575-1n
	for grub-devel@gnu.org; Mon, 07 Nov 2011 20:03:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNa5x-0000nH-OI
	for grub-devel@gnu.org; Mon, 07 Nov 2011 20:03:23 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:61258)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNa5x-0000nD-Ff
	for grub-devel@gnu.org; Mon, 07 Nov 2011 20:03:21 -0500
Received: by faaf16 with SMTP id f16so5399faa.0
	for <grub-devel@gnu.org>; Mon, 07 Nov 2011 17:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=lFI4JsS7OTrnYEIjVMlqeWO69amSic2KdgJjnk7UJaU=;
	b=PSWVa7qJWU2x4Dmf4n3F7tE1z/YrPfkoUmu2qhz4zZPLbre5q2a3w3jaY8S3DWjf7M
	cm2GI1o/Dx7HKoB+/z9Mp+7d1/9kJ0AAc9efjRDwO4CBlgQKUsvoPfFG6ctHIL9Z6f9+
	ySLe+x01oqJs+T9R3A5KftgamsuIinJsKaGus=
Received: by 10.223.6.129 with SMTP id 1mr40054524faz.17.1320714200196;
	Mon, 07 Nov 2011 17:03:20 -0800 (PST)
Received: from debian.x201.phnet (gprs37.swisscom-mobile.ch. [193.247.250.37])
	by mx.google.com with ESMTPS id
	y10sm30396329fal.10.2011.11.07.17.03.17
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 07 Nov 2011 17:03:18 -0800 (PST)
Message-ID: <4EB87FD4.6010300@gmail.com>
Date: Tue, 08 Nov 2011 02:03:16 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Installing grub-efi
References: <4EB875C4.2020206@cfl.rr.com> <4EB87D70.2050404@gmail.com>
In-Reply-To: <4EB87D70.2050404@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF0CEEA2F5FAFC2244529BC1C"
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
X-List-Received-Date: Tue, 08 Nov 2011 01:03:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF0CEEA2F5FAFC2244529BC1C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08.11.2011 01:53, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 08.11.2011 01:20, Phillip Susi wrote:
>> Is there a different method to installing grub on efi?  I've been
>> trying to convert my system to EFI so I set up a 100mb fat32 partition=

>> and flagged it as boot in parted, mounted it, made /EFI/BOOT, and then=

> /boot/efi
You need to mount it at /boot/efi
>> installed the grub-efi package and ran grub-install /dev/sda, and it
>> reported installation complete, but it did not bother putting the
>> core.efi file in the EFI system partition.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF0CEEA2F5FAFC2244529BC1C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk64f9QACgkQNak7dOguQgmekQD/UPlLOWuC4C5EGE2zNI9L/78G
/uwF6L9eXP/uJZI8RTkBALYbBvpGFGyFB55uBIYSfTAUsv3gFgzj93wtQ3kY82Qd
=9lmv
-----END PGP SIGNATURE-----

--------------enigF0CEEA2F5FAFC2244529BC1C--

