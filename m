Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJUSs-00065i-Pu
	for mharc-grub-devel@gnu.org; Thu, 17 Jul 2008 10:28:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJUSr-00064c-51
	for grub-devel@gnu.org; Thu, 17 Jul 2008 10:28:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJUSg-00062X-UJ
	for grub-devel@gnu.org; Thu, 17 Jul 2008 10:28:11 -0400
Received: from [199.232.76.173] (port=42828 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJUSg-00062U-Pm
	for grub-devel@gnu.org; Thu, 17 Jul 2008 10:28:02 -0400
Received: from qw-out-1920.google.com ([74.125.92.145]:53766)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KJUSf-0001ve-SF
	for grub-devel@gnu.org; Thu, 17 Jul 2008 10:28:02 -0400
Received: by qw-out-1920.google.com with SMTP id 5so482329qwf.24
	for <grub-devel@gnu.org>; Thu, 17 Jul 2008 07:27:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=YHPdR3s/M5mdpCaClkEXnIgB+4PtvTz8KFfCXtqLutI=;
	b=hVbX8RLkkd73ThpENKJp2eceRqFpGJFTVZrm5h3RLg077LqkSgHWXqAGpebXwY4R6V
	gfvb8QoO69YsrdE732Yixo8PDOhxeQ+OfeUOMn4k359hPe4Nrx/wFNyD1iK8FjUlhJUT
	2Iwzc1k2zdbRva4n7ggLeUjvRHOuxwOJWECxg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=stVy+z0bsr5UEunTY372iLJ5o1RCNilC6NlhTjrHO5McCtb9ihfvPOzey4r/B4L0iT
	YFdswcsxcXdWTSmiY8HxffPJuWjkKa9Znl3nvcg3DnhoYCU3tERYe05Ot/uhzD7CPUAm
	UJBSM2RTQwV7cG2abu8WvQIyY5M5yxjgAnuYY=
Received: by 10.150.205.13 with SMTP id c13mr510552ybg.183.1216304868706;
	Thu, 17 Jul 2008 07:27:48 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id e27sm7627elf.3.2008.07.17.07.27.46
	(version=SSLv3 cipher=RC4-MD5); Thu, 17 Jul 2008 07:27:47 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ce905ae0807170510le6ad14dq19e0617afff6d133@mail.gmail.com>
References: <ce905ae0807170510le6ad14dq19e0617afff6d133@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-DOTowjDwNL6aTWTkf0Gl"
Date: Thu, 17 Jul 2008 16:28:05 +0200
Message-Id: <1216304885.21767.11.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Solaris boot
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 17 Jul 2008 14:28:13 -0000


--=-DOTowjDwNL6aTWTkf0Gl
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El jue, 17-07-2008 a las 16:10 +0400, Alexander Eremin escribi=C3=B3:
> Hi all,
> Any way to boot Solaris from grub2? I mean: don't use something like
> rootnoverify and makeactive
> but write at  the end of linux menu.lst something like=20
>=20
> root (hd1,1)
> kernel /boot/platform/x86/kernel/unix
> module /platform/x86/kernel/boot_archive
That's grub1 syntax. In grub2 you have to specify the kernel type when
loading, i.e.: "linux /boot/vmlinuz" or "multiboot /boot/mach.gz".
>=20
> Can grub2 load solaris 32 kernel?
=EF=BB=BFIs Solaris Multiboot-compatible? If not, you can try to use its ow=
n
bootloader through the `chainloader' command. However, if grub1 could
load it with "kernel", either there was a specific loader for it or the
Solaris kernel was compatible with one of the grub1 loaders: try with
all the grub2 loaders (multiboot, bsd, linux) and only then resort to
chainloader.

=EF=BB=BFYou (or someone else) can also try to either port the grub1 Solari=
s
loader (if it exists) or write a new grub2 loader for it but I don't
know if the latter would be possible without specs. Besides, in order
for such a new loader to be incorporable to the "official" grub2, the
development process must follow some guidelines in order to avoid future
legal problems, like "no reverse engineering" (maybe clean room
techniques are OK, but I don't know the FSF policy) and so on.



--=-DOTowjDwNL6aTWTkf0Gl
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASH9W9KSl+Fbdeo72AQLv3A/+Kvt0sMDo5b4sBYyOkzXAbvyojksEr8i7
WFU/1bHm04ZB2Ubsl/o+yawuqapIM4nS0/cYa7DIpLQs+iLpJ6nCvGsgwcuvl8uk
IG7ZAeuVG8Y7VZR9vWRwInTCMBDtgmEj82HSKYGb9BZdqJKGkXQwpV4ADqHioWbB
tJabeqeyFjdm1Zx8F7/qmPHHLfRi2VS/vV0BWKBsCxyYmKw/rZFy9M4cBA53W60U
rY2NpnilhhETdw3cEFt8daW5gD9Oc34EApqmCuGbz9CtHBQUkzoiW613tDW98M5W
4HZDgwY8gbvKWqaY/hoed1MI7YwZG5C0UpikXTYOq1Gar1HOHsZeeOVZedmE9daR
4lsteabU7evrjUrzEBZw39A9FuYaS9TroskH2thLJTGVzqvPcF1s2FkvvoXuSHe4
+tSTA2VrMunpJ7mFHn+f92kJ2SpO1o7K9O3yYlsPPAkcbaRVlA7FWkWn7GAcOOy9
Y8Q4mC8hxIpHZ+dt8M7NTL85v7CfetobI1vwhWi0nzmdr0CGjM20QGnWt97ng2Y7
N+Xdu8xbPZPkn5y38ojMtAxQupevfZ41GY9pjByD4fzzaTYLEdSGyvtQvJKKhgXl
0YNLoRaFMGu24NNbGV3YmXkWMNY2FcSEcl7LiGYjvXzUBs0E/poqJo9vIsksd35+
ytpUMvr6kP8=
=FTO/
-----END PGP SIGNATURE-----

--=-DOTowjDwNL6aTWTkf0Gl--



