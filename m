Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PgbU1-0006az-Qd
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2011 06:18:17 -0500
Received: from [140.186.70.92] (port=36700 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PgbTy-0006Zp-7l
	for grub-devel@gnu.org; Sat, 22 Jan 2011 06:18:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PgbTw-0002h9-TS
	for grub-devel@gnu.org; Sat, 22 Jan 2011 06:18:14 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:60291)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PgbTw-0002gr-Ox
	for grub-devel@gnu.org; Sat, 22 Jan 2011 06:18:12 -0500
Received: by wwb17 with SMTP id 17so2860037wwb.30
	for <grub-devel@gnu.org>; Sat, 22 Jan 2011 03:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=Y9eDJss7B/C/vDBPyR/Jutg0TP+UfY3cbrLkHO+kTyY=;
	b=yEvcTPIPENY1wcgGI/APE9Mvx4sxmzlZ7jHXrNWMAaOxmPx/+H0/BZjgB1B6tMmutW
	jNERqUFSUTOR5ZUTrnR6XUzJSWCMzDbHAzCpnAwVrlqobazSBUAeBfjZ/romba2v6VGY
	ED/H5tIb+AZ3crUZmZQbrV/eg2p807FDkL6rg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=AeZCK8Dl2gUfYdWpBtgn+U5j1fGCcNgpdOsgpVeo+Js8efmzQWJlZOuA5ElktPVPeP
	+fMNQ1lINcHVN+CNwL6JWN7Bym4obZCN0CEgctlOXJMccJE1K0Wrzx2Rwdwx04Tq80R/
	XzjYBTEUghyiZQsKpxw+A+s6VhFSSBCFE8xMw=
Received: by 10.227.54.4 with SMTP id o4mr1962514wbg.210.1295695090845;
	Sat, 22 Jan 2011 03:18:10 -0800 (PST)
Received: from debian.x201.phnet (165-19.2-85.cust.bluewin.ch [85.2.19.165])
	by mx.google.com with ESMTPS id o19sm5421695wee.2.2011.01.22.03.18.08
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 22 Jan 2011 03:18:09 -0800 (PST)
Message-ID: <4D3ABCEF.6060206@gmail.com>
Date: Sat, 22 Jan 2011 12:18:07 +0100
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
	boundary="------------enig91568B6A8FE0C58AB4CE5F77"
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
X-List-Received-Date: Sat, 22 Jan 2011 11:18:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig91568B6A8FE0C58AB4CE5F77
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
>  =20
This image is completely unfunctional. It doesn't offer any menu  with
bootable images, file manager hangs and there is no shell.
So please
a) Do the debugging I asked you to.
b) If you send the images first test them yourself.
> (qemu ovmf build fails for now) with grub2 efi 1.99~rc1. I also have a
> similar bug which an Archlinux x86_64 user reported with Asus P8P67-m
> PRO motherboard running AMI Aptio x86_64 UEFI firmware (
> https://bbs.archlinux.org/viewtopic.php?pid=3D881606#p881606 ). Thanks
> in advance.
>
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



--------------enig91568B6A8FE0C58AB4CE5F77
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk06vO8ACgkQNak7dOguQgniuwEAmf7CRPTeUTybA/diK7mG2Qt/
YSBC5fO0GHpnonXheAYBAIHE3W1+ps7IFG7ZwE4JePd/43zU4nVBL2k/q7DBtZ9s
=/adG
-----END PGP SIGNATURE-----

--------------enig91568B6A8FE0C58AB4CE5F77--

