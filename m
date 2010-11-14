Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PHeVG-0001VB-2t
	for mharc-grub-devel@gnu.org; Sun, 14 Nov 2010 10:28:26 -0500
Received: from [140.186.70.92] (port=40883 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PHeVD-0001V1-49
	for grub-devel@gnu.org; Sun, 14 Nov 2010 10:28:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PHeV9-0007W7-6z
	for grub-devel@gnu.org; Sun, 14 Nov 2010 10:28:23 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:59336)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PHeV8-0007Vs-Vk
	for grub-devel@gnu.org; Sun, 14 Nov 2010 10:28:19 -0500
Received: by fxm20 with SMTP id 20so3449632fxm.0
	for <grub-devel@gnu.org>; Sun, 14 Nov 2010 07:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=mG6vUyTU79fTM7JbcbTH0N/J5HCAOPKwi3gCTqe4iMI=;
	b=QOFUJGff6KV+eRIGLMXXa1BhVkvrnL/lvprva1B7u7MUzDxDZK9M1jUujZVUnOlCaP
	ZiiC6rWezvpd0c+fu0SUMHASjQdi5qhNGPCygWtP0gUnCIgWsLOF9eCthqigLw9sVE0+
	mmph4T3gVQnB1qRv7r5Xsbmmk4ahV7hEQIZEU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=tLZ60yKq8Qp7vpsL6Z014bMtXJ+s9jOv3l/6JEw9UeGvfRTZYHEDgJdSSrxAMcN+Ga
	TmKnctW6sxUgTqifCwJn62RhQW4qMCva0S+nZN1NL2urHjnG+fYA+kM0ulmywQ2fBxv4
	XyYwoSyGQRl11N6aZKlmBkL3bYsK5yeVUkTvM=
Received: by 10.223.105.138 with SMTP id t10mr3669372fao.91.1289748496091;
	Sun, 14 Nov 2010 07:28:16 -0800 (PST)
Received: from debian.bg45.phnet (gprs45.swisscom-mobile.ch [193.247.250.45])
	by mx.google.com with ESMTPS id y19sm594303fau.17.2010.11.14.07.28.10
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 14 Nov 2010 07:28:12 -0800 (PST)
Message-ID: <4CE00003.8040601@gmail.com>
Date: Sun, 14 Nov 2010 16:28:03 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.15) Gecko/20101030 Icedove/3.0.10
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTik-3zjJ+V7hg5JYqdwZ9X+gFLnkAwQfbu-viH11@mail.gmail.com>
In-Reply-To: <AANLkTik-3zjJ+V7hg5JYqdwZ9X+gFLnkAwQfbu-viH11@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig761558E5ED7BE934FF08986D"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Documentation update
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
X-List-Received-Date: Sun, 14 Nov 2010 15:28:25 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig761558E5ED7BE934FF08986D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09/29/2010 08:29 AM, Aurimas Vinckevicius wrote:
> GRUB_SAVEDEFAULT and grub-reboot with GRUB_DEFAULT=3Dsaved do not work
> if grubenv file resides on an LVM partition or a RAID device, since
> those cannot be written to. This patch adds a note regarding this
> issue into the manual.
>
> This is my first patch submission, so please let me know if I messed
> something up. Thanks!
>
This fails to correctly describe either reason or the limitations of
save_env. I wrote a similar paragraph myself and committed it
> Aurimas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig761558E5ED7BE934FF08986D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkzgAAQACgkQNak7dOguQgmurwEAvvEjUiWGQTKNRqXXAW8BVdZ/
Pv0JVuDNx7OvPkFtRT0A/3HGzvHTnH3lFJQ1ogQoVlBxjeNqC7NtzhQXzdtEVanP
=F7Sw
-----END PGP SIGNATURE-----

--------------enig761558E5ED7BE934FF08986D--

